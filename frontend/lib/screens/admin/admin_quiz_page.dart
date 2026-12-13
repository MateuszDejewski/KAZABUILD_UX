library;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_color.dart';
import '../../models/admin_provider.dart';
import '../../l10n/app_localization.dart';
import '../../utils/quiz_localization_helper.dart';

import 'package:frontend/l10n/l10n.dart';
import 'package:frontend/utils/error_utils.dart';

class AdminQuizPage extends ConsumerStatefulWidget {
  const AdminQuizPage({super.key});

  @override
  ConsumerState<AdminQuizPage> createState() => _AdminQuizPageState();
}

class _AdminQuizPageState extends ConsumerState<AdminQuizPage> {
  bool _isProcessing = false;
  bool _hasInitialized = false;
  List<AdminQuizQuestion> _questions = [];
  List<AdminQuizAnswer> _answers = [];
  final Map<String, TextEditingController> _answerControllers = {};
  final Map<String, String?> _answerErrors = {};

  Widget _buildKeyNoticeBanner(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF211A38)
            : Theme.of(context).colorScheme.primaryContainer
                  .withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.adminQuizKeyNotice,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final asyncData = ref.watch(adminQuizDataProvider);

    return Scaffold(
      backgroundColor: isDark
          ? AppColorsDark.backgroundPrimary
          : AppColorsLight.backgroundPrimary,
      body: asyncData.when(
        data: (data) {
          if (!_hasInitialized) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              _syncLocalData(data);
            });
          }

          final questions = _hasInitialized ? _questions : data.questions;
          final answers = _hasInitialized ? _answers : data.answers;
          final answersByQuestion = _groupAnswers(answers);
          return Stack(
            children: [
              Column(
                children: [
                  _buildHeader(isDark, answers, isMobile),
                  SizedBox(height: isMobile ? 12 : 16),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 24,
                    ),
                    child: _buildKeyNoticeBanner(context, isDark),
                  ),
                  SizedBox(height: isMobile ? 12 : 16),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 24,
                      ),
                      child: _buildQuestionList(
                        questions,
                        answersByQuestion,
                        isDark,
                        isMobile,
                      ),
                    ),
                  ),
                  SizedBox(height: isMobile ? 16 : 24),
                ],
              ),
              if (_isProcessing)
                Container(
                  color: Colors.black.withValues(alpha: 0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 16),
              Text(
                context.l10n.failedToLoadQuizData(getUserFriendlyError(error)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(adminQuizDataProvider),
                child: Text(context.l10n.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in _answerControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildHeader(
    bool isDark,
    List<AdminQuizAnswer> allAnswers,
    bool isMobile,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: isDark
            ? AppColorsDark.backgroundSecondary
            : AppColorsLight.backgroundTertiary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.quizManagement,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColorsDark.textWhite
                        : AppColorsLight.textBlack,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isProcessing
                        ? null
                        : () => _showQuestionDialog(allAnswers: allAnswers),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(context.l10n.addQuestion),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? AppColorsDark.buttonGreen
                          : AppColorsLight.buttonGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.quizManagement,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColorsDark.textWhite
                        : AppColorsLight.textBlack,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _isProcessing
                      ? null
                      : () => _showQuestionDialog(allAnswers: allAnswers),
                  icon: const Icon(Icons.add),
                  label: Text(context.l10n.addQuestion),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? AppColorsDark.buttonGreen
                        : AppColorsLight.buttonGreen,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildQuestionList(
    List<AdminQuizQuestion> questions,
    Map<String, List<AdminQuizAnswer>> answersByQuestion,
    bool isDark,
    bool isMobile,
  ) {
    if (questions.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: isDark
              ? AppColorsDark.backgroundSecondary
              : AppColorsLight.backgroundTertiary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(child: Text(context.l10n.noQuizQuestionsFound)),
      );
    }

    final allAnswers = answersByQuestion.values.expand((list) => list).toList();

    return ListView.separated(
      itemCount: questions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final question = questions[index];
        final answers = answersByQuestion[question.id] ?? const [];
        return _buildQuestionCard(
          question: question,
          answers: answers,
          allAnswers: allAnswers,
          isDark: isDark,
          isMobile: isMobile,
        );
      },
    );
  }

  Widget _buildQuestionCard({
    required AdminQuizQuestion question,
    required List<AdminQuizAnswer> answers,
    required List<AdminQuizAnswer> allAnswers,
    required bool isDark,
    required bool isMobile,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final questionMeta = QuizLocalizationHelper.localizeQuestion(
      l10n,
      question.question,
    );
    final isCoreQuestion = QuizLocalizationHelper.isCoreKey(question.question);
    final controller = _answerControllers.putIfAbsent(
      question.id,
      () => TextEditingController(),
    );

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        questionMeta.title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      if (isCoreQuestion) ...[
                        const SizedBox(height: 4),
                        Text(
                          l10n.adminQuizKeyLabel(question.question),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Chip(
                            label: Text(
                              context.l10n.answerCount(answers.length),
                            ),
                          ),
                          if (question.parentAnswerId != null)
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Chip(
                                avatar: const Icon(
                                  Icons.subdirectory_arrow_right,
                                  size: 16,
                                ),
                                label: Text(context.l10n.followUpQuestion),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Wrap(
                  children: [
                    IconButton(
                      tooltip: context.l10n.editQuestion,
                      icon: const Icon(Icons.edit),
                      onPressed: _isProcessing
                          ? null
                          : () => _showQuestionDialog(
                              existing: question,
                              allAnswers: allAnswers,
                            ),
                    ),
                    IconButton(
                      tooltip: context.l10n.deleteQuestion,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: _isProcessing
                          ? null
                          : () => _confirmDeleteQuestion(question),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildAnswerList(question: question, answers: answers),
            const SizedBox(height: 16),
            _buildInlineAnswerForm(
              question: question,
              controller: controller,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Map<String, List<AdminQuizAnswer>> _groupAnswers(
    List<AdminQuizAnswer> answers,
  ) {
    final map = <String, List<AdminQuizAnswer>>{};
    for (final answer in answers) {
      map.putIfAbsent(answer.questionId, () => []).add(answer);
    }
    return map;
  }

  Future<void> _showQuestionDialog({
    AdminQuizQuestion? existing,
    required List<AdminQuizAnswer> allAnswers,
  }) async {
    final result = await showDialog<_QuestionFormResult>(
      context: context,
      builder: (context) {
        final controller = TextEditingController(
          text: existing?.question ?? '',
        );
        String? selectedParent = existing?.parentAnswerId;
        String? error;

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                existing == null
                    ? context.l10n.addQuestion
                    : context.l10n.editQuestion2,
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: context.l10n.question,
                      errorText: error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String?>(
                    value: selectedParent,
                    decoration: InputDecoration(
                      labelText: context.l10n.followUpAnswerOptional,
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(context.l10n.noParentPrimaryQuestion),
                      ),
                      ...allAnswers.map(
                        (answer) => DropdownMenuItem<String?>(
                          value: answer.id,
                          child: Text(answer.answer),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => selectedParent = value);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    if (controller.text.trim().isEmpty) {
                      setState(
                        () => error = context.l10n.questionTextIsRequired,
                      );
                      return;
                    }
                    Navigator.of(context).pop(
                      _QuestionFormResult(
                        question: controller.text.trim(),
                        parentAnswerId: selectedParent,
                      ),
                    );
                  },
                  child: Text(context.l10n.save),
                ),
              ],
            );
          },
        );
      },
    );

    if (result == null) return;

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      if (existing == null) {
        await adminService.createQuizQuestion(
          question: result.question,
          parentAnswerId: result.parentAnswerId,
        );
        _showSnack(currentL10n.questionCreated);
      } else {
        await adminService.updateQuizQuestion(
          existing.id,
          question: result.question,
          parentAnswerId: result.parentAnswerId,
        );
        _showSnack(currentL10n.questionUpdated);
      }
      await _loadData();
    } catch (e) {
      _showSnack(currentL10n.operationFailed(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  Future<void> _showAnswerDialog({
    required AdminQuizQuestion question,
    AdminQuizAnswer? existing,
  }) async {
    final result = await showDialog<_AnswerFormResult>(
      context: context,
      builder: (context) {
        final controller = TextEditingController(text: existing?.answer ?? '');
        String? error;

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                existing == null
                    ? context.l10n.addAnswer
                    : context.l10n.editAnswer,
              ),
              content: TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: context.l10n.answer,
                  errorText: error,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    final trimmed = controller.text.trim();
                    if (trimmed.isEmpty) {
                      setState(() => error = context.l10n.answerCannotBeEmpty);
                      return;
                    }
                    Navigator.of(context)
                        .pop(_AnswerFormResult(answer: trimmed));
                  },
                  child: Text(context.l10n.save),
                ),
              ],
            );
          },
        );
      },
    );

    if (result == null) return;

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      if (existing == null) {
        await adminService.createQuizAnswer(
          questionId: question.id,
          answer: result.answer,
        );
        _showSnack(currentL10n.answerCreated);
      } else {
        final target = await _ensureAnswerWithId(existing);
        if (target == null) {
          _showSnack(currentL10n.couldNotEditAnswerPleaseRefreshAndTryAgain);
          return;
        }
        await adminService.updateQuizAnswer(target.id, answer: result.answer);
        _showSnack(currentL10n.answerUpdated);
      }
      await _loadData();
    } on DioException catch (error) {
      _showSnack(_extractServerMessage(error));
    } catch (e) {
      _showSnack(currentL10n.operationFailed(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  Future<void> _confirmDeleteQuestion(AdminQuizQuestion question) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.deleteQuestion),
        content: Text(
          context.l10n.deletingThisQuestionWillAlsoRemoveItsAnswersContinue,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      await adminService.deleteQuizQuestion(question.id);
      _showSnack(currentL10n.questionDeleted);
      await _loadData();
    } catch (e) {
      _showSnack(currentL10n.failedToDeleteQuestion(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  Future<void> _confirmDeleteAnswer(AdminQuizAnswer answer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.deleteAnswer),
        content: Text(context.l10n.areYouSureYouWantToDeleteThisAnswer),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final target = await _ensureAnswerWithId(answer);
    if (target == null) {
      _showSnack(currentL10n.couldNotFindThisAnswerPleaseRefreshAndTry);
      return;
    }

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      await adminService.deleteQuizAnswer(target.id);
      _showSnack(currentL10n.answerDeleted);
      await _loadData();
    } catch (e) {
      _showSnack(currentL10n.failedToDeleteAnswer(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  void _setProcessing(bool value) {
    if (!mounted) return;
    setState(() {
      _isProcessing = value;
    });
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _syncLocalData(AdminQuizData data) {
    setState(() {
      _questions = data.questions;
      _answers = data.answers;
      _hasInitialized = true;
    });
    _cleanupAnswerControllers(data.questions);
  }

  Future<void> _loadData() async {
    try {
      final data = await ref.refresh(adminQuizDataProvider.future);
      if (!mounted) return;
      setState(() {
        _questions = data.questions;
        _answers = data.answers;
        _hasInitialized = true;
      });
      _cleanupAnswerControllers(data.questions);
    } catch (e) {
      _showSnack(context.l10n.failedToRefreshQuizData(getUserFriendlyError(e)));
    }
  }

  void _cleanupAnswerControllers(List<AdminQuizQuestion> questions) {
    final ids = questions.map((q) => q.id).toSet();
    final removed = _answerControllers.keys
        .where((key) => !ids.contains(key))
        .toList(growable: false);
    for (final key in removed) {
      _answerControllers.remove(key)?.dispose();
      _answerErrors.remove(key);
    }
  }

  /// Ensures we have an answer instance with a real backend ID.
  /// Newly created answers can briefly lack an ID in local state,
  /// which prevents edit/delete calls in the same session.
  Future<AdminQuizAnswer?> _ensureAnswerWithId(AdminQuizAnswer answer) async {
    if (answer.id.isNotEmpty) return answer;

    // Try to match an answer with the same question + text that has an ID
    final localMatch = _matchAnswerWithId(answer, _answers);
    if (localMatch != null) return localMatch;

    // Refresh data to fetch the persisted IDs
    try {
      await _loadData();
    } catch (_) {
      // _loadData already surfaces its own error message
    }

    return _matchAnswerWithId(answer, _answers);
  }

  AdminQuizAnswer? _matchAnswerWithId(
    AdminQuizAnswer target,
    List<AdminQuizAnswer> source,
  ) {
    for (final candidate in source) {
      final sameQuestion = candidate.questionId == target.questionId;
      final sameAnswer = candidate.answer.trim() == target.answer.trim();
      if (sameQuestion && sameAnswer && candidate.id.isNotEmpty) {
        return candidate;
      }
    }
    return null;
  }

  Widget _buildAnswerList({
    required AdminQuizQuestion question,
    required List<AdminQuizAnswer> answers,
  }) {
    if (answers.isEmpty) {
      return Text(
        context.l10n.noAnswersDefinedForThisQuestionYet,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: Theme.of(context).colorScheme.outline),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: answers.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final l10n = AppLocalizations.of(context)!;
        final answer = answers[index];
        final answerMeta = QuizLocalizationHelper.localizeAnswer(
          l10n,
          answer.answer,
        );
        final isCoreAnswer = QuizLocalizationHelper.isCoreKey(answer.answer);
        final createdText = context.l10n.created2(
          answer.createdAt?.toLocal().toString().split(".").first ?? "--",
        );

        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(answerMeta.title),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (answerMeta.subtitle != null &&
                  answerMeta.subtitle!.isNotEmpty)
                Text(
                  answerMeta.subtitle!,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              Text(
                isCoreAnswer
                    ? '${l10n.adminQuizKeyLabel(answer.answer)} • $createdText'
                    : createdText,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: Theme.of(context).colorScheme.outline),
              ),
            ],
          ),
          trailing: Wrap(
            children: [
              IconButton(
                tooltip: context.l10n.editAnswer2,
                icon: const Icon(Icons.edit),
                onPressed: _isProcessing
                    ? null
                    : () => _showAnswerDialog(
                        question: question,
                        existing: answer,
                      ),
              ),
              IconButton(
                tooltip: context.l10n.deleteAnswer,
                icon: const Icon(Icons.delete_outline),
                onPressed: _isProcessing
                    ? null
                    : () => _confirmDeleteAnswer(answer),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInlineAnswerForm({
    required AdminQuizQuestion question,
    required TextEditingController controller,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.quickAddAnswers,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLength: 128,
                decoration: InputDecoration(
                  counterText: '',
                  hintText: context.l10n.enterAnswer,
                  errorText: _answerErrors[question.id],
                  filled: true,
                  fillColor: isDark
                      ? AppColorsDark.backgroundTertiary
                      : AppColorsLight.backgroundSecondary,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: _isProcessing
                  ? null
                  : () => _submitInlineAnswer(question, controller),
              icon: const Icon(Icons.send),
              label: Text(context.l10n.add),
            ),
          ],
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _isProcessing
                ? null
                : () => _showBulkAddDialog(question),
            icon: const Icon(Icons.playlist_add),
            label: Text(context.l10n.bulkAddAnswers),
          ),
        ),
      ],
    );
  }

  Future<void> _submitInlineAnswer(
    AdminQuizQuestion question,
    TextEditingController controller,
  ) async {
    final value = controller.text.trim();
    if (value.isEmpty) {
      setState(() {
        _answerErrors[question.id] = context.l10n.answerCannotBeEmpty2;
      });
      return;
    }

    setState(() {
      _answerErrors[question.id] = null;
    });

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      await adminService.createQuizAnswer(
        questionId: question.id,
        answer: value,
      );
      controller.clear();
      _showSnack(currentL10n.answerAdded);
      await _loadData();
    } on DioException catch (error) {
      _showSnack(_extractServerMessage(error));
    } catch (e) {
      _showSnack(currentL10n.failedToAddAnswer(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  Future<void> _showBulkAddDialog(AdminQuizQuestion question) async {
    final controller = TextEditingController();
    String? errorText;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(context.l10n.bulkAddAnswers),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(context.l10n.enterOneAnswerPerLine),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: context
                          .l10n
                          .exampleGamingOnUltraStreamingSetupVideoEditingWorkhorse,
                      errorText: errorText,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton.icon(
                  onPressed: () {
                    final entries = controller.text
                        .split('\n')
                        .map((line) => line.trim())
                        .where((line) => line.isNotEmpty)
                        .toList();

                    if (entries.isEmpty) {
                      setState(
                        () => errorText =
                            context.l10n.pleaseEnterAtLeastOneAnswer,
                      );
                      return;
                    }
                    Navigator.of(context).pop(true);
                  },
                  icon: const Icon(Icons.playlist_add_check),
                  label: Text(context.l10n.addAll),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed != true) return;

    final entries = controller.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final adminService = ref.read(adminServiceProvider);
    _setProcessing(true);
    try {
      for (final answer in entries) {
        await adminService.createQuizAnswer(
          questionId: question.id,
          answer: answer,
        );
      }
      _showSnack(currentL10n.answersAdded(entries.length));
      await _loadData();
    } on DioException catch (error) {
      _showSnack(_extractServerMessage(error));
    } catch (e) {
      _showSnack(currentL10n.failedToAddAnswers(getUserFriendlyError(e)));
    } finally {
      _setProcessing(false);
    }
  }

  String _extractServerMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map<String, dynamic>) {
      if (data['message'] is String) {
        return data['message'] as String;
      }
      if (data['errors'] is Map<String, dynamic>) {
        final errors = data['errors'] as Map<String, dynamic>;
        if (errors.isNotEmpty) {
          final value = errors.values.first;
          if (value is List && value.isNotEmpty) {
            return value.first.toString();
          }
          return value.toString();
        }
      }
    }
    return error.message ?? context.l10n.unknownServerError;
  }
}

class _QuestionFormResult {
  final String question;
  final String? parentAnswerId;

  _QuestionFormResult({required this.question, this.parentAnswerId});
}

class _AnswerFormResult {
  final String answer;

  _AnswerFormResult({required this.answer});
}
