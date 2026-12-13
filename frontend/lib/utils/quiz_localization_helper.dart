/// Helper utilities for mapping stable backend quiz keys and build summary
/// metadata to localized UI strings, icons, and deterministic display ordering.
library;

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:frontend/l10n/app_localization.dart';

/// Localized display metadata and selection rules for a quiz question.
@immutable
class QuizQuestionMeta {
  const QuizQuestionMeta({
    required this.title,
    required this.helperText,
    required this.isSingleSelect,
    required this.isRequired,
  });

  final String title;
  final String helperText;
  final bool isSingleSelect;
  final bool isRequired;
}

/// Localized display metadata for a quiz answer option.
@immutable
class QuizAnswerMeta {
  const QuizAnswerMeta({
    required this.title,
    this.subtitle,
    required this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
}

/// Localized display metadata for one of the 3 generated build tiers.
@immutable
class QuizTierMeta {
  const QuizTierMeta({
    required this.badgeLabel,
    required this.title,
    required this.summary,
    required this.accentColor,
    required this.icon,
  });

  final String badgeLabel;
  final String title;
  final String summary;
  final Color accentColor;
  final IconData icon;
}

/// Structured summary parsed from the JSON stored in a generated build's description.
@immutable
class GeneratedBuildSummary {
  const GeneratedBuildSummary({
    required this.version,
    required this.tier,
    required this.pricePln,
    required this.usages,
    this.workload,
    required this.priorities,
    required this.highlights,
  });

  final int version;
  final String tier;
  final double pricePln;
  final List<String> usages;
  final String? workload;
  final List<String> priorities;
  final List<String> highlights;

  /// Attempts to parse a JSON summary from [rawDescription].
  /// Returns `null` if the description is empty or plain legacy text.
  static GeneratedBuildSummary? tryParse(String? rawDescription) {
    if (rawDescription == null) return null;
    final trimmed = rawDescription.trim();
    if (!trimmed.startsWith('{') || !trimmed.endsWith('}')) return null;

    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is! Map<String, dynamic>) return null;

      final version = (decoded['v'] as num?)?.toInt();
      final tier = decoded['tier']?.toString();
      if (version == null || tier == null || tier.isEmpty) return null;

      final priceRaw = decoded['pricePln'];
      final pricePln = priceRaw is num
          ? priceRaw.toDouble()
          : double.tryParse(priceRaw?.toString() ?? '') ?? 0.0;

      List<String> parseStringList(dynamic value) {
        if (value is! List) return const [];
        return value
            .map((e) => e?.toString().trim() ?? '')
            .where((s) => s.isNotEmpty)
            .toList();
      }

      return GeneratedBuildSummary(
        version: version,
        tier: tier.trim().toLowerCase(),
        pricePln: pricePln,
        usages: parseStringList(decoded['usages']),
        workload: decoded['workload']?.toString(),
        priorities: parseStringList(decoded['priorities']),
        highlights: parseStringList(decoded['highlights']),
      );
    } catch (_) {
      return null;
    }
  }
}

/// Maps stable backend quiz keys to localized text, icons, and display order.
class QuizLocalizationHelper {
  static const List<String> questionOrder = [
    'quiz_q_01_usage',
    'quiz_q_02_workload',
    'quiz_q_03_priority',
    'quiz_q_04_budget',
  ];

  static const Map<String, List<String>> answerOrderByQuestion = {
    'quiz_q_01_usage': [
      'usage_everyday',
      'usage_gaming',
      'usage_creative',
      'usage_3d_engineering',
      'usage_coding_ai',
      'usage_streaming_audio',
    ],
    'quiz_q_02_workload': [
      'workload_light',
      'workload_moderate',
      'workload_heavy',
      'workload_pro',
    ],
    'quiz_q_03_priority': [
      'priority_graphics',
      'priority_multitasking',
      'priority_quiet',
      'priority_reliability',
      'priority_looks',
    ],
    'quiz_q_04_budget': [
      'budget_01_entry',
      'budget_02_balanced',
      'budget_03_mid_high',
      'budget_04_performance',
      'budget_05_enthusiast',
    ],
  };

  static const List<String> tierOrder = ['budget', 'balanced', 'performance'];

  /// Returns a sort index for a question key, placing unknown keys at the end.
  static int questionSortIndex(String rawKey) {
    final index = questionOrder.indexOf(rawKey.trim().toLowerCase());
    return index == -1 ? 999 : index;
  }

  /// Returns a sort index for an answer key within its parent question.
  static int answerSortIndex(String questionKey, String answerKey) {
    final order = answerOrderByQuestion[questionKey.trim().toLowerCase()];
    if (order == null) return 999;
    final index = order.indexOf(answerKey.trim().toLowerCase());
    return index == -1 ? 999 : index;
  }

  /// Returns a sort index for build tiers (budget -> balanced -> performance).
  static int tierSortIndex(String? tierKey) {
    if (tierKey == null) return 999;
    final index = tierOrder.indexOf(tierKey.trim().toLowerCase());
    return index == -1 ? 999 : index;
  }

  /// Checks whether a question or answer string is one of the known core keys.
  static bool isCoreKey(String rawKey) {
    final key = rawKey.trim().toLowerCase();
    if (questionOrder.contains(key)) return true;
    return answerOrderByQuestion.values.any((list) => list.contains(key));
  }

  /// Formats a PLN amount with spaces as thousands separators (e.g. `3 250 zł`).
  static String formatPln(num amount) {
    final rounded = amount.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < rounded.length; i++) {
      final remaining = rounded.length - i;
      buffer.write(rounded[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write(' ');
      }
    }
    return '${buffer.toString()} zł';
  }

  /// Resolves localized title, helper text, and rules for a question key.
  static QuizQuestionMeta localizeQuestion(
    AppLocalizations l10n,
    String rawKey,
  ) {
    final key = rawKey.trim().toLowerCase();
    switch (key) {
      case 'quiz_q_01_usage':
        return QuizQuestionMeta(
          title: l10n.quizQ01Usage,
          helperText: l10n.quizSelectMultipleHint,
          isSingleSelect: false,
          isRequired: true,
        );
      case 'quiz_q_02_workload':
        return QuizQuestionMeta(
          title: l10n.quizQ02Workload,
          helperText: l10n.quizSelectOneHint,
          isSingleSelect: true,
          isRequired: true,
        );
      case 'quiz_q_03_priority':
        return QuizQuestionMeta(
          title: l10n.quizQ03Priority,
          helperText: l10n.quizOptionalHint,
          isSingleSelect: false,
          isRequired: false,
        );
      case 'quiz_q_04_budget':
        return QuizQuestionMeta(
          title: l10n.quizQ04Budget,
          helperText: l10n.quizSelectOneHint,
          isSingleSelect: true,
          isRequired: true,
        );
      default:
        // Fallback for custom admin-added questions
        return QuizQuestionMeta(
          title: rawKey,
          helperText: l10n.quizSelectMultipleHint,
          isSingleSelect: false,
          isRequired: true,
        );
    }
  }

  /// Resolves localized title, subtitle, and icon for an answer key.
  static QuizAnswerMeta localizeAnswer(AppLocalizations l10n, String rawKey) {
    final key = rawKey.trim().toLowerCase();
    switch (key) {
      // Usage options
      case 'usage_everyday':
        return QuizAnswerMeta(
          title: l10n.quizAUsageEverydayTitle,
          subtitle: l10n.quizAUsageEverydayDesc,
          icon: Icons.home_outlined,
        );
      case 'usage_gaming':
        return QuizAnswerMeta(
          title: l10n.quizAUsageGamingTitle,
          subtitle: l10n.quizAUsageGamingDesc,
          icon: Icons.sports_esports_outlined,
        );
      case 'usage_creative':
        return QuizAnswerMeta(
          title: l10n.quizAUsageCreativeTitle,
          subtitle: l10n.quizAUsageCreativeDesc,
          icon: Icons.brush_outlined,
        );
      case 'usage_3d_engineering':
        return QuizAnswerMeta(
          title: l10n.quizAUsage3dTitle,
          subtitle: l10n.quizAUsage3dDesc,
          icon: Icons.view_in_ar_outlined,
        );
      case 'usage_coding_ai':
        return QuizAnswerMeta(
          title: l10n.quizAUsageCodingAiTitle,
          subtitle: l10n.quizAUsageCodingAiDesc,
          icon: Icons.code_outlined,
        );
      case 'usage_streaming_audio':
        return QuizAnswerMeta(
          title: l10n.quizAUsageStreamingTitle,
          subtitle: l10n.quizAUsageStreamingDesc,
          icon: Icons.mic_none_outlined,
        );

      // Workload options
      case 'workload_light':
        return QuizAnswerMeta(
          title: l10n.quizAWorkloadLightTitle,
          subtitle: l10n.quizAWorkloadLightDesc,
          icon: Icons.wb_sunny_outlined,
        );
      case 'workload_moderate':
        return QuizAnswerMeta(
          title: l10n.quizAWorkloadModerateTitle,
          subtitle: l10n.quizAWorkloadModerateDesc,
          icon: Icons.layers_outlined,
        );
      case 'workload_heavy':
        return QuizAnswerMeta(
          title: l10n.quizAWorkloadHeavyTitle,
          subtitle: l10n.quizAWorkloadHeavyDesc,
          icon: Icons.speed_outlined,
        );
      case 'workload_pro':
        return QuizAnswerMeta(
          title: l10n.quizAWorkloadProTitle,
          subtitle: l10n.quizAWorkloadProDesc,
          icon: Icons.precision_manufacturing_outlined,
        );

      // Priority options
      case 'priority_graphics':
        return QuizAnswerMeta(
          title: l10n.quizAPriorityGraphicsTitle,
          subtitle: l10n.quizAPriorityGraphicsDesc,
          icon: Icons.auto_awesome_outlined,
        );
      case 'priority_multitasking':
        return QuizAnswerMeta(
          title: l10n.quizAPriorityMultitaskingTitle,
          subtitle: l10n.quizAPriorityMultitaskingDesc,
          icon: Icons.memory_outlined,
        );
      case 'priority_quiet':
        return QuizAnswerMeta(
          title: l10n.quizAPriorityQuietTitle,
          subtitle: l10n.quizAPriorityQuietDesc,
          icon: Icons.volume_off_outlined,
        );
      case 'priority_reliability':
        return QuizAnswerMeta(
          title: l10n.quizAPriorityReliabilityTitle,
          subtitle: l10n.quizAPriorityReliabilityDesc,
          icon: Icons.verified_user_outlined,
        );
      case 'priority_looks':
        return QuizAnswerMeta(
          title: l10n.quizAPriorityLooksTitle,
          subtitle: l10n.quizAPriorityLooksDesc,
          icon: Icons.palette_outlined,
        );

      // Budget options (PLN)
      case 'budget_01_entry':
        return QuizAnswerMeta(
          title: l10n.quizABudgetEntryTitle,
          subtitle: l10n.quizABudgetEntryDesc,
          icon: Icons.savings_outlined,
        );
      case 'budget_02_balanced':
        return QuizAnswerMeta(
          title: l10n.quizABudgetBalancedTitle,
          subtitle: l10n.quizABudgetBalancedDesc,
          icon: Icons.balance_outlined,
        );
      case 'budget_03_mid_high':
        return QuizAnswerMeta(
          title: l10n.quizABudgetMidHighTitle,
          subtitle: l10n.quizABudgetMidHighDesc,
          icon: Icons.trending_up_outlined,
        );
      case 'budget_04_performance':
        return QuizAnswerMeta(
          title: l10n.quizABudgetPerformanceTitle,
          subtitle: l10n.quizABudgetPerformanceDesc,
          icon: Icons.bolt_outlined,
        );
      case 'budget_05_enthusiast':
        return QuizAnswerMeta(
          title: l10n.quizABudgetEnthusiastTitle,
          subtitle: l10n.quizABudgetEnthusiastDesc,
          icon: Icons.rocket_launch_outlined,
        );

      default:
        // Fallback for custom admin-added answers
        return QuizAnswerMeta(
          title: rawKey,
          subtitle: null,
          icon: Icons.check_circle_outline,
        );
    }
  }

  /// Resolves localized badge, title, summary, and accent color for a build tier.
  static QuizTierMeta localizeTier(AppLocalizations l10n, String? rawTier) {
    final key = rawTier?.trim().toLowerCase() ?? '';
    switch (key) {
      case 'budget':
        return QuizTierMeta(
          badgeLabel: l10n.quizTierBudgetBadge,
          title: l10n.quizTierBudgetTitle,
          summary: l10n.quizTierBudgetSummary,
          accentColor: const Color(0xFF38D996),
          icon: Icons.savings_outlined,
        );
      case 'performance':
        return QuizTierMeta(
          badgeLabel: l10n.quizTierPerformanceBadge,
          title: l10n.quizTierPerformanceTitle,
          summary: l10n.quizTierPerformanceSummary,
          accentColor: const Color(0xFFFF8B5E),
          icon: Icons.rocket_launch_outlined,
        );
      case 'balanced':
      default:
        return QuizTierMeta(
          badgeLabel: l10n.quizTierBalancedBadge,
          title: l10n.quizTierBalancedTitle,
          summary: l10n.quizTierBalancedSummary,
          accentColor: const Color(0xFF885CFF),
          icon: Icons.star_outline,
        );
    }
  }

  /// Resolves a plain-language explanation sentence for a rule-based highlight key.
  static String localizeHighlight(AppLocalizations l10n, String rawKey) {
    switch (rawKey.trim().toLowerCase()) {
      case 'lowest_cost_option':
        return l10n.quizHighlightLowestCostOption;
      case 'strongest_graphics':
        return l10n.quizHighlightStrongestGraphics;
      case 'strongest_processor':
        return l10n.quizHighlightStrongestProcessor;
      case 'best_display_option':
        return l10n.quizHighlightBestDisplayOption;
      case 'high_vram_gpu':
        return l10n.quizHighlightHighVramGpu;
      case 'capable_gpu':
        return l10n.quizHighlightCapableGpu;
      case 'multi_core_cpu':
        return l10n.quizHighlightMultiCoreCpu;
      case 'large_ram':
        return l10n.quizHighlightLargeRam;
      case 'solid_ram':
        return l10n.quizHighlightSolidRam;
      case 'nvme_storage':
        return l10n.quizHighlightNvmeStorage;
      case 'fast_ssd':
        return l10n.quizHighlightFastSsd;
      case 'large_storage':
        return l10n.quizHighlightLargeStorage;
      case 'ddr5_platform':
        return l10n.quizHighlightDdr5Platform;
      case 'wifi_ready':
        return l10n.quizHighlightWifiReady;
      case 'upgrade_headroom':
        return l10n.quizHighlightUpgradeHeadroom;
      case 'liquid_cooling':
        return l10n.quizHighlightLiquidCooling;
      case 'quiet_cooling':
        return l10n.quizHighlightQuietCooling;
      case 'high_efficiency_psu':
        return l10n.quizHighlightHighEfficiencyPsu;
      case 'wide_ips_oled_display':
        return l10n.quizHighlightWideIpsOledDisplay;
      case 'high_res_monitor':
        return l10n.quizHighlightHighResMonitor;
      case 'high_refresh_monitor':
        return l10n.quizHighlightHighRefreshMonitor;
      case 'rgb_aesthetics':
        return l10n.quizHighlightRgbAesthetics;
      default:
        return rawKey;
    }
  }
}
