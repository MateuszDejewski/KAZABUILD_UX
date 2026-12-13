import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/quiz_provider.dart';
import '../../models/auth_provider.dart';
import '../../widgets/navigation_bar.dart';
import '../../utils/error_utils.dart';
import '../../l10n/app_localization.dart';
import 'quiz_result_page.dart';
import 'package:go_router/go_router.dart';
import '../../utils/quiz_localization_helper.dart';

/// Quiz page that displays questions and answers from the backend.
/// Integrates with quiz_provider for state management.
class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({super.key});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _gridScrollController = ScrollController();
  bool _hasStartedQuiz = false;
  bool _generationStarted = false;
  Future<void>? _generationFuture;
  String? _generationError;

  @override
  void dispose() {
    _gridScrollController.dispose();
    super.dispose();
  }

  /// Reads all currently selected answer IDs for [questionId] directly from [quizState].
  Set<String> _selectedIdsForQuestion(
    QuizAnswers quizState,
    String questionId,
  ) {
    final prefix = '${questionId}_';
    return quizState.selections.entries
        .where(
          (entry) => entry.key == questionId || entry.key.startsWith(prefix),
        )
        .map((entry) => entry.value.answerId)
        .toSet();
  }

  /// Starts the questionnaire from step 0 with a clean selection state.
  void _beginQuiz() {
    ref.read(quizProvider.notifier).resetQuiz();
    ref.read(quizStepProvider.notifier).state = 0;
    setState(() {
      _hasStartedQuiz = true;
      _generationStarted = false;
      _generationFuture = null;
      _generationError = null;
    });
  }

  void _resetGridScroll() {
    if (_gridScrollController.hasClients) {
      _gridScrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    final authState = ref.watch(authProvider);
    final user = authState.valueOrNull;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0B0A14),
      drawer: isMobile ? const CustomDrawer() : null,
      body: Column(
        children: [
          CustomNavigationBar(scaffoldKey: _scaffoldKey),
          Expanded(
            child: !_hasStartedQuiz
                ? _QuizIntroView(
                    isMobile: isMobile,
                    isSignedIn: user != null,
                    isAuthLoading: authState.isLoading,
                    onStart: _beginQuiz,
                    onSignIn: () => context.go('/login'),
                  )
                : _buildQuestionsFlow(context, l10n, isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionsFlow(
    BuildContext context,
    AppLocalizations l10n,
    bool isMobile,
  ) {
    final questionsAsync = ref.watch(quizQuestionsProvider);

    return questionsAsync.when(
      data: (questions) {
        if (questions.isEmpty) {
          return Center(
            child: Text(
              l10n.quizNoQuestions,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }

        final currentStep = ref.watch(quizStepProvider);

        // Filter out follow-up questions for now, show only main questions
        final mainQuestions = questions
            .where((q) => q.parentAnswerId == null)
            .toList();

        if (currentStep >= mainQuestions.length) {
          if (_generationError != null) {
            return _GenerationError(
              message: _generationError!,
              onRetry: () => _retryGeneration(context),
              onRetake: _retakeQuiz,
            );
          }
          _startGeneration(context);
          return const _GenerationLoading();
        }

        final currentQuestion = mainQuestions[currentStep];
        final quizState = ref.watch(quizProvider);
        final selectedIds = _selectedIdsForQuestion(
          quizState,
          currentQuestion.id,
        );

        return _buildQuizContent(
          context,
          l10n,
          currentQuestion,
          selectedIds,
          mainQuestions.length,
          currentStep,
          isMobile,
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(color: Color(0xFF6B46FF)),
      ),
      error: (error, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, color: Colors.red, size: 48),
              const SizedBox(height: 16),
              Text(
                l10n.quizErrorLoading,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                getUserFriendlyError(error),
                style: const TextStyle(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(quizQuestionsProvider),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuizContent(
    BuildContext context,
    AppLocalizations l10n,
    QuizQuestion question,
    Set<String> selectedIds,
    int totalSteps,
    int currentStep,
    bool isMobile,
  ) {
    final isDesktop = MediaQuery.of(context).size.width > 768;
    final questionMeta = QuizLocalizationHelper.localizeQuestion(
      l10n,
      question.text,
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20.0 : 48.0,
          vertical: isMobile ? 20.0 : 28.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepIndicator(totalSteps, currentStep),
            const SizedBox(height: 28),
            Text(
              questionMeta.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 24 : 34,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              questionMeta.helperText,
              style: const TextStyle(
                color: Color(0xFFA09EB5),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isDesktop ? 920 : double.infinity,
                  ),
                  child: _buildAnswersGrid(
                    l10n: l10n,
                    question: question,
                    questionMeta: questionMeta,
                    selectedIds: selectedIds,
                    isMobile: isMobile,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildBottomNavigation(
              context: context,
              l10n: l10n,
              questionMeta: questionMeta,
              selectedIds: selectedIds,
              totalSteps: totalSteps,
              currentStep: currentStep,
            ),
          ],
        ),
      ),
    );
  }

  /// Retry generation with the existing answers without forcing the user
  /// to retake the entire quiz. We clear the local error state first so
  /// the page can transition to the loading view.
  void _retryGeneration(BuildContext context) {
    setState(() {
      _generationError = null;
      _generationStarted = false;
      _generationFuture = null;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _startGeneration(context);
    });
  }

  /// Fully reset the quiz so the user can change their answers.
  void _retakeQuiz() {
    ref.read(quizProvider.notifier).resetQuiz();
    ref.read(quizStepProvider.notifier).state = 0;
    setState(() {
      _generationStarted = false;
      _generationFuture = null;
      _generationError = null;
    });
    _resetGridScroll();
  }

  Future<void> _startGeneration(BuildContext context) async {
    if (_generationStarted) return;
    _generationStarted = true;

    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      final user = ref.read(authProvider).valueOrNull;
      if (user != null) {
        final quizState = ref.read(quizProvider);
        final selections = quizState.selections.values.toList();

        final quizService = ref.read(quizServiceProvider);

        // Rebuild lookups (if questions are loaded) so we can clean stale server answers
        final questionsAsync = ref.read(quizQuestionsProvider);
        final questions = questionsAsync.valueOrNull ?? [];
        final questionLookup = {for (final q in questions) q.id: q};
        final answerLookup = <String, QuizAnswerOption>{};
        for (final q in questions) {
          for (final opt in q.options) {
            answerLookup[opt.id] = opt;
          }
        }

        // Delete all previously saved answers for this user (generated builds will use fresh answers)
        if (questions.isNotEmpty) {
          try {
            final existingSelections = await quizService.fetchUserSelections(
              userId: user.uid,
              questionLookup: questionLookup,
              answerLookup: answerLookup,
            );
            await Future.wait(
              existingSelections
                  .map((s) => s.userAnswerId)
                  .where((id) => (id ?? '').isNotEmpty)
                  .map((id) => quizService.deleteUserAnswer(id!)),
            );
          } catch (_) {
            // best-effort cleanup; continue even if it fails
          }
        }

        // Persist current selections (always submit all to ensure latest answers are used)
        await Future.wait(
          selections.map((s) async {
            try {
              await quizService.submitAnswer(
                userId: user.uid,
                answerId: s.answerId,
              );
            } on DioException catch (e) {
              // Ignore duplicates already recorded server-side
              if (e.response?.statusCode != 409) rethrow;
            }
          }),
        );

        // Always trigger a fresh generation for a new batch of 3 builds
        _generationFuture = quizService.generateBuilds();
        await _generationFuture;
        _generationFuture = null;

        // Delete older GENERATED builds, keep the latest 3
        await quizService.pruneGeneratedBuilds(userId: user.uid, keepLatest: 3);

        // Ensure recommended builds provider refreshes with the new generation
        ref.invalidate(quizRecommendedBuildsProvider(user.uid));
      }

      if (mounted) {
        setState(() {
          _generationError = null;
        });
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const QuizResultsPage()),
        );
      }
    } catch (e) {
      _generationStarted = false;
      _generationFuture = null;
      final errMsg = e.toString().toLowerCase().contains('no components found')
          ? l10n.quizNoMatchingComponents
          : l10n.quizGenerationFailed;
      if (mounted) {
        setState(() {
          _generationError = errMsg;
        });
        messenger.showSnackBar(SnackBar(content: Text(errMsg)));
      }
    }
  }

  Widget _buildStepIndicator(int totalSteps, int currentStep) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final isActive = index == currentStep;
        final isCompleted = index < currentStep;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: isActive ? 32 : 12,
          height: 12,
          decoration: BoxDecoration(
            color: isActive || isCompleted
                ? const Color(0xFF6B46FF)
                : const Color(0xFF2A2838),
            borderRadius: BorderRadius.circular(6),
          ),
        );
      }),
    );
  }

  Widget _buildAnswersGrid({
    required AppLocalizations l10n,
    required QuizQuestion question,
    required QuizQuestionMeta questionMeta,
    required Set<String> selectedIds,
    required bool isMobile,
  }) {
    final crossAxisCount = isMobile ? 1 : 2;
    final mainAxisExtent = isMobile ? 104.0 : 114.0;

    return Scrollbar(
      controller: _gridScrollController,
      thumbVisibility: true,
      radius: const Radius.circular(8),
      child: GridView.builder(
        controller: _gridScrollController,
        shrinkWrap: false,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(right: 10, bottom: 16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: mainAxisExtent,
        ),
        itemCount: question.options.length,
        itemBuilder: (context, index) {
          final option = question.options[index];
          final isSelected = selectedIds.contains(option.id);
          final answerMeta = QuizLocalizationHelper.localizeAnswer(
            l10n,
            option.text,
          );

          return _buildAnswerButton(
            answerMeta: answerMeta,
            isSelected: isSelected,
            isSingleSelect: questionMeta.isSingleSelect,
            onTap: () {
              final selectionKey = '${question.id}_${option.id}';
              final selection = QuizAnswerSelection(
                questionId: selectionKey,
                questionText: question.text,
                answerId: option.id,
                answerText: option.text,
              );

              if (questionMeta.isSingleSelect) {
                ref
                    .read(quizProvider.notifier)
                    .replaceQuestionSelection(question.id, selection);
              } else if (isSelected) {
                ref.read(quizProvider.notifier).removeSelection(selectionKey);
              } else {
                ref.read(quizProvider.notifier).setSelection(selection);
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildAnswerButton({
    required QuizAnswerMeta answerMeta,
    required bool isSelected,
    required bool isSingleSelect,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF6B46FF).withValues(alpha: 0.16)
                : const Color(0xFF141222),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF6B46FF)
                  : const Color(0xFF2A2838),
              width: isSelected ? 2 : 1.3,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF6B46FF).withValues(alpha: 0.24)
                      : const Color(0xFF1F1C30),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  answerMeta.icon,
                  color: isSelected ? Colors.white : const Color(0xFFA09EB5),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      answerMeta.title,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFFE6E4F0),
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (answerMeta.subtitle != null &&
                        answerMeta.subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        answerMeta.subtitle!,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.8)
                              : const Color(0xFF9694AA),
                          fontSize: 13,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                isSingleSelect
                    ? (isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off)
                    : (isSelected
                          ? Icons.check_box
                          : Icons.check_box_outline_blank),
                color: isSelected
                    ? const Color(0xFF885CFF)
                    : const Color(0xFF56536B),
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation({
    required BuildContext context,
    required AppLocalizations l10n,
    required QuizQuestionMeta questionMeta,
    required Set<String> selectedIds,
    required int totalSteps,
    required int currentStep,
  }) {
    final isLast = currentStep + 1 >= totalSteps;
    final nextLabel = isLast
        ? l10n.quizGenerateBuilds
        : (!questionMeta.isRequired && selectedIds.isEmpty)
        ? l10n.quizSkip
        : l10n.next;

    return Column(
      children: [
        Text(
          l10n.quizStepOf(currentStep + 1, totalSteps),
          style: const TextStyle(
            color: Color(0xFF8E8C9E),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Back button - returns to intro screen from step 0
            TextButton.icon(
              onPressed: () {
                if (currentStep > 0) {
                  ref.read(quizStepProvider.notifier).state = currentStep - 1;
                  _resetGridScroll();
                } else {
                  setState(() => _hasStartedQuiz = false);
                }
              },
              icon: const Icon(Icons.arrow_back, size: 18),
              label: Text(l10n.quizBack),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(width: 24),
            // Next / Skip / Generate button
            ElevatedButton.icon(
              onPressed: () async {
                if (questionMeta.isRequired && selectedIds.isEmpty) {
                  await showDialog<void>(
                    context: context,
                    builder: (_) => AlertDialog(
                      backgroundColor: const Color(0xFF1A1926),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      title: Text(
                        l10n.quizSelectionRequiredTitle,
                        style: const TextStyle(color: Colors.white),
                      ),
                      content: Text(
                        l10n.quizSelectionRequiredMessage,
                        style: const TextStyle(color: Color(0xFFB0B0B0)),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.quizOk),
                        ),
                      ],
                    ),
                  );
                  return;
                }

                final step = ref.read(quizStepProvider);
                final nextStep = step + 1;
                ref.read(quizStepProvider.notifier).state = nextStep;
                _resetGridScroll();

                if (nextStep >= totalSteps) {
                  _startGeneration(context);
                }
              },
              icon: Icon(
                isLast ? Icons.auto_awesome : Icons.arrow_forward,
                size: 18,
              ),
              label: Text(nextLabel),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6B46FF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuizIntroView extends StatelessWidget {
  const _QuizIntroView({
    required this.isMobile,
    required this.isSignedIn,
    required this.isAuthLoading,
    required this.onStart,
    required this.onSignIn,
  });

  final bool isMobile;
  final bool isSignedIn;
  final bool isAuthLoading;
  final VoidCallback onStart;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 32,
            vertical: isMobile ? 24 : 36,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6B46FF).withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF6B46FF).withValues(alpha: 0.45),
                      ),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_outlined,
                      color: Color(0xFFA98AFF),
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.quizIntroTitle,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 26 : 36,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.quizIntroSubtitle,
                  style: const TextStyle(
                    color: Color(0xFFB5B3C6),
                    fontSize: 16,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                _buildStepTile(
                  icon: Icons.computer_outlined,
                  title: l10n.quizIntroStep1Title,
                  description: l10n.quizIntroStep1Desc,
                ),
                const SizedBox(height: 12),
                _buildStepTile(
                  icon: Icons.tune_outlined,
                  title: l10n.quizIntroStep2Title,
                  description: l10n.quizIntroStep2Desc,
                ),
                const SizedBox(height: 12),
                _buildStepTile(
                  icon: Icons.view_column_outlined,
                  title: l10n.quizIntroStep3Title,
                  description: l10n.quizIntroStep3Desc,
                ),
                const SizedBox(height: 20),
                // Guidance box for users building a PC for someone else
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D1833),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF70FFBF).withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.people_outline,
                        color: Color(0xFF70FFBF),
                        size: 24,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.quizIntroForSomeoneElseTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.quizIntroForSomeoneElseDesc,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.82),
                                fontSize: 14,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                if (isAuthLoading)
                  const Center(
                    child: CircularProgressIndicator(color: Color(0xFF6B46FF)),
                  )
                else if (!isSignedIn)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF181426),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF6B46FF).withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.lock_outline,
                          color: Color(0xFFA98AFF),
                          size: 28,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.quizIntroSignInTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.quizIntroSignInDesc,
                          style: const TextStyle(
                            color: Color(0xFFB0AEC2),
                            fontSize: 14,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: onSignIn,
                          icon: const Icon(Icons.login, size: 18),
                          label: Text(l10n.signIn),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6B46FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: onStart,
                      icon: const Icon(Icons.play_arrow_rounded, size: 22),
                      label: Text(
                        l10n.quizIntroStartButton,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6B46FF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepTile({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF141222),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2838)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF885CFF), size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFFA09EB5),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GenerationLoading extends StatelessWidget {
  const _GenerationLoading();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Color(0xFF6B46FF)),
            const SizedBox(height: 16),
            Text(
              l10n.quizGeneratingTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.quizGeneratingSubtitle,
              style: const TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _GenerationError extends StatelessWidget {
  const _GenerationError({
    required this.message,
    required this.onRetry,
    this.onRetake,
  });

  final String message;
  final VoidCallback onRetry;
  final VoidCallback? onRetake;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.orange, size: 48),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B46FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.quizTryAgain),
                ),
                if (onRetake != null)
                  OutlinedButton(
                    onPressed: onRetake,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF6B46FF)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(l10n.quizRetake),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
