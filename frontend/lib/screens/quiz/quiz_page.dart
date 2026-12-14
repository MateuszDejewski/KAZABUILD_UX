import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/quiz_provider.dart';
import '../../models/auth_provider.dart';
import '../../widgets/navigation_bar.dart';
import '../../utils/error_utils.dart';
import '../../l10n/app_localization.dart';
import '../../utils/quiz_localization_helper.dart';
import 'quiz_result_page.dart';

const _bg = Color(0xFF0B0A14);
const _surface = Color(0xFF141222);
const _surfaceHi = Color(0xFF1F1C30);
const _border = Color(0xFF2A2838);
const _accent = Color(0xFF6B46FF);
const _accentSoft = Color(0xFFA98AFF);
const _muted = Color(0xFFA09EB5);
const _ok = Color(0xFF70FFBF);

/// Alternative quiz UI: "workspace" layout.
///
/// - Desktop: left sidebar listing every question (jump anywhere, see which
///   are answered) + large icon tiles + a sticky dock with live summary.
/// - Mobile: slim progress header, 2-column tiles, same dock.
/// - Keyboard: 1-9 toggle answers, Enter/→ next, ← back.
///
/// Uses the quiz providers for state and generation.
class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({super.key});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scroll = ScrollController();
  bool _started = false;
  bool _generationStarted = false;
  String? _generationError;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- helpers

  Set<String> _selectedIds(QuizAnswers state, String questionId) {
    final prefix = '${questionId}_';
    return state.selections.entries
        .where((e) => e.key == questionId || e.key.startsWith(prefix))
        .map((e) => e.value.answerId)
        .toSet();
  }

  void _goTo(int step) {
    ref.read(quizStepProvider.notifier).state = step;
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _begin() {
    ref.read(quizProvider.notifier).resetQuiz();
    ref.read(quizStepProvider.notifier).state = 0;
    setState(() {
      _started = true;
      _generationStarted = false;
      _generationError = null;
    });
  }

  void _toggle(
    QuizQuestion q,
    QuizAnswerOption option,
    bool single,
    bool selected,
  ) {
    final key = '${q.id}_${option.id}';
    final notifier = ref.read(quizProvider.notifier);
    final selection = QuizAnswerSelection(
      questionId: key,
      questionText: q.text,
      answerId: option.id,
      answerText: option.text,
    );
    if (single) {
      notifier.replaceQuestionSelection(q.id, selection);
    } else if (selected) {
      notifier.removeSelection(key);
    } else {
      notifier.setSelection(selection);
    }
  }

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final authState = ref.watch(authProvider);
    final user = authState.valueOrNull;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _bg,
      drawer: isMobile ? const CustomDrawer() : null,
      body: Column(
        children: [
          CustomNavigationBar(scaffoldKey: _scaffoldKey),
          Expanded(
            child: !_started
                ? _Intro(
                    isSignedIn: user != null,
                    isLoading: authState.isLoading,
                    onStart: _begin,
                    onSignIn: () => context.go('/login'),
                  )
                : _flow(context),
          ),
        ],
      ),
    );
  }

  Widget _flow(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(quizQuestionsProvider);

    return async.when(
      loading: () =>
          const Center(child: CircularProgressIndicator(color: _accent)),
      error: (e, _) => _Message(
        icon: Icons.error_outline,
        color: Colors.redAccent,
        title: l10n.quizErrorLoading,
        body: getUserFriendlyError(e),
        actions: [
          ElevatedButton(
            onPressed: () => ref.refresh(quizQuestionsProvider),
            child: Text(l10n.retry),
          ),
        ],
      ),
      data: (all) {
        final questions = all.where((q) => q.parentAnswerId == null).toList();
        if (questions.isEmpty) {
          return _Message(
            icon: Icons.help_outline,
            color: _muted,
            title: l10n.quizNoQuestions,
          );
        }

        final step = ref.watch(quizStepProvider);
        if (step >= questions.length) {
          if (_generationError != null) {
            return _Message(
              icon: Icons.error_outline,
              color: Colors.orange,
              title: _generationError!,
              actions: [
                ElevatedButton(
                  onPressed: _retry,
                  child: Text(l10n.quizTryAgain),
                ),
                OutlinedButton(
                  onPressed: _retake,
                  child: Text(l10n.quizRetake),
                ),
              ],
            );
          }
          _generate(context);
          return _Message(
            icon: Icons.auto_awesome,
            color: _accentSoft,
            title: l10n.quizGeneratingTitle,
            body: l10n.quizGeneratingSubtitle,
            spinner: true,
          );
        }

        final state = ref.watch(quizProvider);
        return _workspace(context, l10n, questions, state, step);
      },
    );
  }

  Widget _workspace(
    BuildContext context,
    AppLocalizations l10n,
    List<QuizQuestion> questions,
    QuizAnswers state,
    int step,
  ) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final showSidebar = width >= 900;
    final q = questions[step];
    final meta = QuizLocalizationHelper.localizeQuestion(l10n, q.text);
    final selected = _selectedIds(state, q.id);
    final isLast = step + 1 >= questions.length;
    final canAdvance = !meta.isRequired || selected.isNotEmpty;

    void next() {
      if (!canAdvance) return;
      _goTo(step + 1);
      if (isLast) _generate(context);
    }

    void back() {
      if (step > 0) {
        _goTo(step - 1);
      } else {
        setState(() => _started = false);
      }
    }

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): next,
        const SingleActivator(LogicalKeyboardKey.enter): next,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): back,
        for (var i = 0; i < 9; i++)
          SingleActivator(LogicalKeyboardKey(0x00000000031 + i)): () {
            if (i < q.options.length) {
              final o = q.options[i];
              _toggle(q, o, meta.isSingleSelect, selected.contains(o.id));
            }
          },
      },
      child: Focus(
        autofocus: true,
        child: Row(
          children: [
            if (showSidebar)
              _Sidebar(
                questions: questions,
                state: state,
                current: step,
                answered: (qq) => _selectedIds(state, qq.id).isNotEmpty,
                onTap: _goTo,
              ),
            Expanded(
              child: Column(
                children: [
                  if (!showSidebar)
                    _TopProgress(step: step, total: questions.length),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scroll,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 40,
                        vertical: isMobile ? 20 : 32,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 900),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.quizStepOf(step + 1, questions.length),
                                style: const TextStyle(
                                  color: _accentSoft,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                meta.title,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isMobile ? 24 : 32,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                meta.helperText,
                                style: const TextStyle(
                                  color: _muted,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 24),
                              _tiles(l10n, q, meta, selected, isMobile),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  _Dock(
                    l10n: l10n,
                    question: q,
                    meta: meta,
                    selected: selected,
                    isLast: isLast,
                    canAdvance: canAdvance,
                    isMobile: isMobile,
                    onBack: back,
                    onNext: next,
                    onClear: () {
                      for (final o in q.options) {
                        if (selected.contains(o.id)) {
                          ref
                              .read(quizProvider.notifier)
                              .removeSelection('${q.id}_${o.id}');
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tiles(
    AppLocalizations l10n,
    QuizQuestion q,
    QuizQuestionMeta meta,
    Set<String> selected,
    bool isMobile,
  ) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 720 ? 3 : 2;
        const gap = 14.0;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < q.options.length; i++)
              SizedBox(
                width: w,
                child: _Tile(
                  index: i,
                  meta: QuizLocalizationHelper.localizeAnswer(
                    l10n,
                    q.options[i].text,
                  ),
                  selected: selected.contains(q.options[i].id),
                  single: meta.isSingleSelect,
                  compact: isMobile,
                  onTap: () => _toggle(
                    q,
                    q.options[i],
                    meta.isSingleSelect,
                    selected.contains(q.options[i].id),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // ------------------------------------------------------------- generation

  void _retry() {
    setState(() {
      _generationError = null;
      _generationStarted = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _generate(context);
    });
  }

  void _retake() {
    ref.read(quizProvider.notifier).resetQuiz();
    ref.read(quizStepProvider.notifier).state = 0;
    setState(() {
      _generationStarted = false;
      _generationError = null;
    });
  }

  Future<void> _generate(BuildContext context) async {
    if (_generationStarted) return;
    _generationStarted = true;

    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      final user = ref.read(authProvider).valueOrNull;
      if (user != null) {
        final selections = ref.read(quizProvider).selections.values.toList();
        final service = ref.read(quizServiceProvider);

        final questions = ref.read(quizQuestionsProvider).valueOrNull ?? [];
        final questionLookup = {for (final q in questions) q.id: q};
        final answerLookup = <String, QuizAnswerOption>{
          for (final q in questions)
            for (final o in q.options) o.id: o,
        };

        if (questions.isNotEmpty) {
          try {
            final existing = await service.fetchUserSelections(
              userId: user.uid,
              questionLookup: questionLookup,
              answerLookup: answerLookup,
            );
            await Future.wait(
              existing
                  .map((s) => s.userAnswerId)
                  .where((id) => (id ?? '').isNotEmpty)
                  .map((id) => service.deleteUserAnswer(id!)),
            );
          } catch (_) {
            // best-effort cleanup
          }
        }

        await Future.wait(
          selections.map((s) async {
            try {
              await service.submitAnswer(userId: user.uid, answerId: s.answerId);
            } on DioException catch (e) {
              if (e.response?.statusCode != 409) rethrow;
            }
          }),
        );

        await service.generateBuilds();
        await service.pruneGeneratedBuilds(userId: user.uid, keepLatest: 3);
        ref.invalidate(quizRecommendedBuildsProvider(user.uid));
      }

      if (mounted) {
        setState(() => _generationError = null);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const QuizResultsPage()),
        );
      }
    } catch (e) {
      _generationStarted = false;
      final msg = e.toString().toLowerCase().contains('no components found')
          ? l10n.quizNoMatchingComponents
          : l10n.quizGenerationFailed;
      if (mounted) {
        setState(() => _generationError = msg);
        messenger.showSnackBar(SnackBar(content: Text(msg)));
      }
    }
  }
}

// ============================================================ sub-widgets

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.questions,
    required this.state,
    required this.current,
    required this.answered,
    required this.onTap,
  });

  final List<QuizQuestion> questions;
  final QuizAnswers state;
  final int current;
  final bool Function(QuizQuestion) answered;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final done = questions.where(answered).length;

    return Container(
      width: 280,
      decoration: const BoxDecoration(
        color: _surface,
        border: Border(right: BorderSide(color: _border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.quizIntroTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: done / questions.length,
                    minHeight: 6,
                    backgroundColor: _border,
                    color: _ok,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$done / ${questions.length}',
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: questions.length,
              itemBuilder: (_, i) {
                final meta = QuizLocalizationHelper.localizeQuestion(
                  l10n,
                  questions[i].text,
                );
                final isCurrent = i == current;
                final isDone = answered(questions[i]);
                return InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => onTap(i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? _accent.withValues(alpha: 0.18)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isDone
                              ? Icons.check_circle
                              : (isCurrent
                                    ? Icons.radio_button_checked
                                    : Icons.circle_outlined),
                          size: 20,
                          color: isDone
                              ? _ok
                              : (isCurrent ? _accentSoft : _border),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            meta.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: isCurrent ? Colors.white : _muted,
                              fontSize: 13.5,
                              fontWeight: isCurrent
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '1–9 select  ·  ← → / Enter navigate',
              style: TextStyle(color: Color(0xFF56536B), fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopProgress extends StatelessWidget {
  const _TopProgress({required this.step, required this.total});
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: (step + 1) / total),
      duration: const Duration(milliseconds: 300),
      builder: (_, v, __) => LinearProgressIndicator(
        value: v,
        minHeight: 4,
        backgroundColor: _border,
        color: _accent,
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.index,
    required this.meta,
    required this.selected,
    required this.single,
    required this.compact,
    required this.onTap,
  });

  final int index;
  final QuizAnswerMeta meta;
  final bool selected;
  final bool single;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasSub = (meta.subtitle ?? '').isNotEmpty;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: BoxConstraints(minHeight: compact ? 140 : 160),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: selected ? _accent.withValues(alpha: 0.18) : _surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? _accent : _border,
              width: selected ? 2 : 1.2,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: _accent.withValues(alpha: 0.25),
                      blurRadius: 18,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: selected
                          ? _accent.withValues(alpha: 0.35)
                          : _surfaceHi,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      meta.icon,
                      size: 24,
                      color: selected ? Colors.white : _muted,
                    ),
                  ),
                  const Spacer(),
                  if (selected)
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: single ? _ok : _accentSoft,
                        shape: single ? BoxShape.circle : BoxShape.rectangle,
                        borderRadius: single ? null : BorderRadius.circular(5),
                      ),
                      child: const Icon(Icons.check, size: 14, color: _bg),
                    )
                  else if (index < 9)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: _border),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: _muted, fontSize: 11),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                meta.title,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFFE6E4F0),
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (hasSub) ...[
                const SizedBox(height: 4),
                Text(
                  meta.subtitle!,
                  style: TextStyle(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.8)
                        : const Color(0xFF9694AA),
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Sticky bottom bar: live summary chips on the left, navigation on the right.
class _Dock extends StatelessWidget {
  const _Dock({
    required this.l10n,
    required this.question,
    required this.meta,
    required this.selected,
    required this.isLast,
    required this.canAdvance,
    required this.isMobile,
    required this.onBack,
    required this.onNext,
    required this.onClear,
  });

  final AppLocalizations l10n;
  final QuizQuestion question;
  final QuizQuestionMeta meta;
  final Set<String> selected;
  final bool isLast;
  final bool canAdvance;
  final bool isMobile;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final chosen = question.options
        .where((o) => selected.contains(o.id))
        .map((o) => QuizLocalizationHelper.localizeAnswer(l10n, o.text).title)
        .toList();

    final label = isLast
        ? l10n.quizGenerateBuilds
        : (!meta.isRequired && selected.isEmpty)
        ? l10n.quizSkip
        : l10n.next;

    final summary = chosen.isEmpty
        ? Text(
            meta.isRequired ? l10n.quizSelectionRequiredMessage : '—',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: meta.isRequired ? Colors.orangeAccent : _muted,
              fontSize: 12.5,
            ),
          )
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in chosen)
                  Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: _accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _accent.withValues(alpha: 0.6)),
                    ),
                    child: Text(
                      c,
                      style: const TextStyle(color: Colors.white, fontSize: 12.5),
                    ),
                  ),
                if (!meta.isSingleSelect || chosen.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear',
                    visualDensity: VisualDensity.compact,
                    onPressed: onClear,
                    icon: const Icon(Icons.close, size: 16, color: _muted),
                  ),
              ],
            ),
          );

    final buttons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton.icon(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back, size: 18),
          label: isMobile ? const SizedBox.shrink() : Text(l10n.quizBack),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          onPressed: canAdvance ? onNext : null,
          icon: Icon(isLast ? Icons.auto_awesome : Icons.arrow_forward, size: 18),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: Colors.white,
            disabledBackgroundColor: _surfaceHi,
            disabledForegroundColor: const Color(0xFF56536B),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 32, vertical: 12),
      decoration: const BoxDecoration(
        color: _surface,
        border: Border(top: BorderSide(color: _border)),
      ),
      child: SafeArea(
        top: false,
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 34, child: Align(alignment: Alignment.centerLeft, child: summary)),
                  const SizedBox(height: 6),
                  Align(alignment: Alignment.centerRight, child: buttons),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 38,
                      child: Align(alignment: Alignment.centerLeft, child: summary),
                    ),
                  ),
                  const SizedBox(width: 16),
                  buttons,
                ],
              ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({
    required this.isSignedIn,
    required this.isLoading,
    required this.onStart,
    required this.onSignIn,
  });

  final bool isSignedIn;
  final bool isLoading;
  final VoidCallback onStart;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final steps = [
      (Icons.computer_outlined, l10n.quizIntroStep1Title, l10n.quizIntroStep1Desc),
      (Icons.tune_outlined, l10n.quizIntroStep2Title, l10n.quizIntroStep2Desc),
      (Icons.view_column_outlined, l10n.quizIntroStep3Title, l10n.quizIntroStep3Desc),
    ];

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            children: [
              Text(
                l10n.quizIntroTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.quizIntroSubtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: _muted, fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                alignment: WrapAlignment.center,
                children: [
                  for (var i = 0; i < steps.length; i++)
                    Container(
                      width: 290,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(steps[i].$1, color: _accentSoft),
                              const Spacer(),
                              Text(
                                '0${i + 1}',
                                style: const TextStyle(
                                  color: _border,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            steps[i].$2,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            steps[i].$3,
                            style: const TextStyle(
                              color: _muted,
                              fontSize: 13.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1833),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _ok.withValues(alpha: 0.45)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.people_outline, color: _ok),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.quizIntroForSomeoneElseTitle,
                            style: const TextStyle(
                              color: Colors.white,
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
              if (isLoading)
                const CircularProgressIndicator(color: _accent)
              else if (!isSignedIn)
                Column(
                  children: [
                    Text(
                      l10n.quizIntroSignInTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.quizIntroSignInDesc,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _muted, fontSize: 14),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      onPressed: onSignIn,
                      icon: const Icon(Icons.login, size: 18),
                      label: Text(l10n.signIn),
                      style: _primary,
                    ),
                  ],
                )
              else
                ElevatedButton.icon(
                  onPressed: onStart,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l10n.quizIntroStartButton),
                  style: _primary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  static final _primary = ElevatedButton.styleFrom(
    backgroundColor: _accent,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.color,
    required this.title,
    this.body,
    this.actions = const [],
    this.spinner = false,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String? body;
  final List<Widget> actions;
  final bool spinner;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (spinner)
              const SizedBox(
                width: 44,
                height: 44,
                child: CircularProgressIndicator(color: _accent),
              )
            else
              Icon(icon, color: color, size: 48),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (body != null) ...[
              const SizedBox(height: 8),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: _muted, fontSize: 14),
              ),
            ],
            if (actions.isNotEmpty) ...[
              const SizedBox(height: 16),
              Wrap(spacing: 12, runSpacing: 8, children: actions),
            ],
          ],
        ),
      ),
    );
  }
}
