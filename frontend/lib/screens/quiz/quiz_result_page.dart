/// Quiz results page showing curated recommended builds.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/models/component_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/constants/app_color.dart';
import 'package:frontend/models/auth_provider.dart';
import 'package:frontend/models/build_provider.dart';
import 'package:frontend/models/component_models.dart';
import 'package:frontend/models/explore_build_model.dart' as build_model;
import 'package:frontend/models/quiz_provider.dart';
import 'package:frontend/screens/builder/build_now_page.dart'
    show buildProvider;
import 'package:frontend/widgets/navigation_bar.dart';
import 'package:frontend/l10n/app_localization.dart';
import 'package:frontend/l10n/l10n.dart';
import 'package:frontend/screens/quiz/quiz_page.dart';
import 'package:frontend/utils/error_utils.dart';
import 'package:frontend/utils/quiz_localization_helper.dart';

class QuizResultsPage extends ConsumerWidget {
  const QuizResultsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final authState = ref.watch(authProvider);
    final user = authState.valueOrNull;

    if (user == null) {
      return Scaffold(
        backgroundColor: const Color(0xFF0F0915),
        body: Column(
          children: [
            const CustomNavigationBar(),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.lock_outline,
                        size: 48,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.quizResultsSignInPrompt,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () => context.go('/login'),
                        icon: const Icon(Icons.login, size: 18),
                        label: Text(l10n.signIn),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6B46FF),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final buildsAsync = ref.watch(quizRecommendedBuildsProvider(user.uid));

    return Scaffold(
      backgroundColor: const Color(0xFF0F0915),
      body: Column(
        children: [
          const CustomNavigationBar(),
          Expanded(
            child: buildsAsync.when(
              data: (builds) =>
                  _ResultsBody(ref: ref, builds: builds, theme: theme),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => _ResultsError(
                error: error,
                onRetry: () =>
                    ref.refresh(quizRecommendedBuildsProvider(user.uid)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultsBody extends StatelessWidget {
  const _ResultsBody({
    required this.builds,
    required this.theme,
    required this.ref,
  });

  final List<build_model.Build> builds;
  final ThemeData theme;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final displayedBuilds = builds.take(3).toList();
    final isEmpty = displayedBuilds.isEmpty;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              Text(
                l10n.quizResultsTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.quizResultsSubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: isEmpty
                    ? _EmptyRecommendations(theme: theme)
                    : _BuildGrid(builds: displayedBuilds, ref: ref),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 14,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      ref.read(quizProvider.notifier).resetQuiz();
                      ref.read(quizStepProvider.notifier).state = 0;
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const QuizPage()),
                      );
                    },
                    icon: const Icon(Icons.replay_rounded, size: 18),
                    label: Text(
                      l10n.quizRetake,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(
                        color: AppColorsDark.buttonPurple.withValues(
                          alpha: 0.75,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => context.go('/build-now'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorsDark.buttonGreen,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      l10n.quizResultsBuildOwnButton,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BuildGrid extends StatelessWidget {
  const _BuildGrid({required this.builds, required this.ref});

  final List<build_model.Build> builds;
  final WidgetRef ref;

  Future<void> _openBuildInBuilder(
    BuildContext context,
    build_model.Build build,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    bool dialogShown = false;
    void showLoading() {
      dialogShown = true;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
    }

    try {
      showLoading();
      final detailed = await ref.read(buildDetailProvider(build.id).future);
      final components = detailed.components;

      if (components.isEmpty) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(currentL10n.unableToLoadComponentsForThisBuild),
          ),
        );
        return;
      }

      final componentService = ref.read(componentServiceProvider);
      await ref
          .read(buildProvider.notifier)
          .loadComponentsFromBuildWithPrices(components, componentService);

      if (context.mounted) {
        context.go('/build-now');
      }
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            currentL10n.failedToOpenBuild(getUserFriendlyError(e)),
          ),
        ),
      );
    } finally {
      if (dialogShown && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width > 1200
            ? 3
            : width > 900
            ? 2
            : 1;
        const spacing = 24.0;
        final cardWidth = (width - spacing * (columns - 1)) / columns;

        return SingleChildScrollView(
          child: Wrap(
            spacing: spacing,
            runSpacing: spacing,
            alignment: WrapAlignment.start,
            children: builds.map((build) {
              final effectiveWidth = cardWidth.clamp(280.0, 520.0);
              return SizedBox(
                width: effectiveWidth,
                child: FutureBuilder<build_model.Build>(
                  future: ref.read(buildDetailProvider(build.id).future),
                  builder: (context, snapshot) {
                    final detailed = snapshot.data ?? build;
                    final loading =
                        snapshot.connectionState == ConnectionState.waiting &&
                        !snapshot.hasData;
                    return _BuildCard(
                      buildData: detailed,
                      onViewDetails: () =>
                          _openBuildInBuilder(context, detailed),
                      isLoading: loading,
                    );
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _EmptyRecommendations extends StatelessWidget {
  const _EmptyRecommendations({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.search_off, size: 64, color: theme.colorScheme.primary),
        const SizedBox(height: 16),
        Text(
          l10n.quizResultsEmptyTitle,
          style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.quizResultsEmptySubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _BuildCard extends StatelessWidget {
  const _BuildCard({
    required this.buildData,
    required this.onViewDetails,
    required this.isLoading,
  });

  final build_model.Build buildData;
  final Future<void> Function() onViewDetails;
  final bool isLoading;

  String _componentTypeLabel(ComponentType type, AppLocalizations l10n) {
    switch (type) {
      case ComponentType.cpu:
        return l10n.cpu;
      case ComponentType.gpu:
        return l10n.gpu;
      case ComponentType.motherboard:
        return l10n.motherboard;
      case ComponentType.ram:
        return l10n.memoryRam;
      case ComponentType.storage:
        return l10n.storage;
      case ComponentType.psu:
        return l10n.powerSupply;
      case ComponentType.cooler:
        return l10n.cooler;
      case ComponentType.caseFan:
        return l10n.caseFan;
      case ComponentType.pcCase:
        return l10n.pcCase;
      case ComponentType.monitor:
        return l10n.monitor;
    }
  }

  Widget _componentsListSection(AppLocalizations l10n) {
    final components = buildData.components;

    final textStyle = TextStyle(
      color: Colors.white.withValues(alpha: 0.85),
      fontSize: 12.5,
      fontWeight: FontWeight.w500,
      height: 1.35,
    );

    if (isLoading) {
      return Text(
        l10n.quizResultsLoadingComponents,
        style: textStyle.copyWith(color: Colors.white.withValues(alpha: 0.7)),
      );
    }

    if (components.isEmpty) {
      return Text(
        l10n.quizResultsComponentsUnavailable,
        style: textStyle.copyWith(color: Colors.white.withValues(alpha: 0.7)),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: components
          .map(
            (component) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.radio_button_checked,
                    size: 13,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${_componentTypeLabel(component.type, l10n)}: ${component.name}',
                      style: textStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildWhyItFitsSection({
    required AppLocalizations l10n,
    required GeneratedBuildSummary summary,
    required Color accentColor,
  }) {
    final usageTitles = summary.usages
        .map((key) => QuizLocalizationHelper.localizeAnswer(l10n, key).title)
        .toList();
    final highlightTexts = summary.highlights
        .take(4)
        .map((key) => QuizLocalizationHelper.localizeHighlight(l10n, key))
        .toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF120D1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quizResultsWhyFitsTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (usageTitles.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              l10n.quizResultsBestForLabel(usageTitles.join(', ')),
              style: TextStyle(
                color: accentColor,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
          ],
          if (highlightTexts.isNotEmpty) ...[
            const SizedBox(height: 10),
            ...highlightTexts.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.check_circle_outline,
                        size: 15,
                        color: accentColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.84),
                          fontSize: 12.5,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const cardColor = Color(0xFF181225);

    final summary = GeneratedBuildSummary.tryParse(buildData.description);
    final tierMeta = summary != null
        ? QuizLocalizationHelper.localizeTier(l10n, summary.tier)
        : null;
    final accentColor = tierMeta?.accentColor ?? const Color(0xFF885CFF);
    final hasImage =
        buildData.imageUrl != null && buildData.imageUrl!.isNotEmpty;

    final cardTitle = tierMeta?.title ?? buildData.name;
    final cardDescription =
        tierMeta?.summary ??
        (buildData.description?.isNotEmpty == true
            ? buildData.description!
            : l10n.quizResultsDefaultSummary);

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: tierMeta != null
              ? accentColor.withValues(alpha: 0.4)
              : Colors.white.withValues(alpha: 0.08),
          width: tierMeta != null ? 1.4 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasImage) ...[
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    buildData.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            if (tierMeta != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(tierMeta.icon, size: 15, color: accentColor),
                    const SizedBox(width: 6),
                    Text(
                      tierMeta.badgeLabel,
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(
              cardTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              cardDescription,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.72),
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            if (summary != null && summary.pricePln > 0) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.quizResultsEstimatedPrice,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          QuizLocalizationHelper.formatPln(summary.pricePln),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.quizResultsPriceDisclaimer,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 11.5,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (summary != null) ...[
              const SizedBox(height: 14),
              _buildWhyItFitsSection(
                l10n: l10n,
                summary: summary,
                accentColor: accentColor,
              ),
            ],
            const SizedBox(height: 12),
            Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF120D1E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 2,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                  iconColor: Colors.white70,
                  collapsedIconColor: Colors.white70,
                  title: Text(
                    l10n.quizResultsShowAllComponents(
                      buildData.components.length,
                    ),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  children: [_componentsListSection(l10n)],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : onViewDetails,
                icon: isLoading
                    ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.tune_rounded, size: 18),
                label: Text(
                  l10n.quizResultsCustomizeButton,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorsDark.buttonPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Spec row widget removed; component list now serves as primary details.

class _ResultsError extends StatelessWidget {
  const _ResultsError({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 56),
          const SizedBox(height: 16),
          Text(
            '${l10n.quizResultsLoadError}\n${getUserFriendlyError(error)}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
