/// This file defines the FAQ (Frequently Asked Questions) page.
///
/// It displays a comprehensive list of questions and answers relevant to
/// the KazaBuild platform, helping users understand how to use the service.
library;

import 'package:flutter/material.dart';
import 'package:frontend/core/constants/app_color.dart';
import 'package:frontend/l10n/app_localization.dart';
import 'package:frontend/widgets/navigation_bar.dart' show CustomDrawer, CustomNavigationBar;
import 'package:frontend/l10n/l10n.dart';

/// A simple data class to hold the data for a single FAQ item.
class FaqItem {
  /// The question text.
  final String question;

  /// The answer text.
  final String answer;

  /// Creates an instance of an FAQ item.
  const FaqItem({required this.question, required this.answer});
}

/// A page that displays frequently asked questions about KazaBuild.
class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // FAQ items relevant to KazaBuild platform
    final List<FaqItem> faqs = _getFaqItems(context);

    return Scaffold(
      drawer: const CustomDrawer(showProfileArea: true),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.scaffoldBackgroundColor,
              theme.colorScheme.surface.withValues(alpha: 0.3),
            ],
          ),
        ),
        child: Column(
          children: [
            const CustomNavigationBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Section
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                Icons.help_outline,
                                size: 32,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!.frequentlyAskedQuestions,
                                    style: theme.textTheme.headlineLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    AppLocalizations.of(context)!.findAnswersToCommonQuestions,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        // FAQ Items List
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: faqs.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final faq = faqs[index];
                            return _FaqItem(
                              question: faq.question,
                              answer: faq.answer,
                              index: index,
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                        // Contact Section
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: theme.colorScheme.primary.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.contact_support,
                                size: 32,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      context.l10n.stillHaveQuestions,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      context.l10n.ifYouCouldntFindTheAnswerYoureLookingFor,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Returns FAQ items relevant to KazaBuild platform.
  List<FaqItem> _getFaqItems(BuildContext context) {
    return [
      FaqItem(
        question: context.l10n.whatIsKazaBuild,
        answer: context.l10n.kazabuildIsAComprehensivePcBuildingPlatformThatHelps,
      ),
      FaqItem(
        question: context.l10n.howDoICreateABuild,
        answer: context.l10n.toCreateABuildNavigateToTheBuildNow,
      ),
      FaqItem(
        question: context.l10n.howDoesComponentCompatibilityCheckingWork,
        answer: context.l10n.kazabuildAutomaticallyChecksCompatibilityBetweenComponentsAsYouAdd,
      ),
      FaqItem(
        question: context.l10n.arePricesUpToDate,
        answer: context.l10n.weStriveToKeepOurComponentDatabaseAsCurrent,
      ),
      FaqItem(
        question: context.l10n.canIShareMyBuilds,
        answer: context.l10n.yesOnceYouCreateABuildYouCanPublish,
      ),
      FaqItem(
        question: context.l10n.isKazaBuildFreeToUse,
        answer: context.l10n.yesKazaBuildIsCompletelyFreeToUseYouCan,
      ),
      FaqItem(
        question: context.l10n.howDoIFindSimilarBuildsToMine,
        answer: context.l10n.youCanBrowseTheExploreBuildsSectionToSee,
      ),
      FaqItem(
        question: context.l10n.canISaveMultipleBuilds,
        answer: context.l10n.absolutelyYouCanCreateAndSaveAsManyBuilds,
      ),
      FaqItem(
        question: context.l10n.whatIfINeedHelpChoosingComponents,
        answer: context.l10n.kazabuildOffersSeveralResourcesToHelpYouUseOur,
      ),
      FaqItem(
        question: context.l10n.howDoIUpdateOrDeleteABuild,
        answer: context.l10n.youCanManageYourBuildsFromYourProfilePage,
      ),
    ];
  }
}

/// A widget that represents a single, expandable FAQ item.
class _FaqItem extends StatelessWidget {
  final String question;
  final String answer;
  final int index;

  const _FaqItem({
    required this.question,
    required this.answer,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? AppColorsDark.backgroundTertiary
            : AppColorsLight.backgroundTertiary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.black.withValues(alpha: 0.1),
        ),
      ),
      child: Theme(
        data: theme.copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          title: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColorsDark.buttonBlue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: AppColorsDark.buttonBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColorsDark.textWhite
                        : AppColorsLight.textBlack,
                  ),
                ),
              ),
            ],
          ),
          iconColor: AppColorsDark.buttonBlue,
          collapsedIconColor: AppColorsDark.buttonBlue,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
              child: Text(
                answer,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppColorsDark.textWhite.withValues(alpha: 0.8)
                      : AppColorsLight.textBlack.withValues(alpha: 0.8),
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

