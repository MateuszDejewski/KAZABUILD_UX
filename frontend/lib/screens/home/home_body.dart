/// This file defines the main body content for the application's homepage.
///
/// It serves as the primary landing view, featuring a prominent interactive 3D model
/// of a PC to engage users. Below the model, it provides clear call-to-action
/// buttons that guide users to the main features of the app: taking the quiz
/// to get recommendations, starting a new PC build from scratch or opening the
/// user manual.
library;

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localization.dart';
import '../../utils/user_manual.dart';

/// The main content widget for the homepage.
class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  late final Flutter3DController _controller;
  bool _isRotating = false;

  void _onModelLoadedListener() {
    if (!mounted) return;
    if (_controller.onModelLoaded.value == true && !_isRotating) {
      debugPrint('3D model loaded, starting slow rotation...');
      _controller.startRotation(rotationSpeed: 30);
      _isRotating = true;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = Flutter3DController();
    _controller.onModelLoaded.addListener(_onModelLoadedListener);
  }

  @override
  void dispose() {
    _controller.onModelLoaded.removeListener(_onModelLoadedListener);
    _controller.stopRotation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 1080;
                final heroText = _HeroTextBlock(
                  onQuizTap: () => context.go('/quiz'),
                  onBuildTap: () => context.go('/build-now'),
                  onLearnMoreTap: () => openUserManual(context),
                );
                final heroVisual = _HeroVisual(
                  controller: _controller,
                  isRotating: _isRotating,
                );

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: heroText),
                      const SizedBox(width: 64),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: heroVisual,
                        ),
                      ),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [heroText, const SizedBox(height: 48), heroVisual],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// A private, reusable action card widget for the homepage's primary entry
/// points (the guided PC build quiz and the manual PC builder).
class _HeroActionCard extends StatefulWidget {
  final IconData icon;
  final String badge;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onTap;
  final bool isPrimary;

  const _HeroActionCard({
    required this.icon,
    required this.badge,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  State<_HeroActionCard> createState() => _HeroActionCardState();
}

class _HeroActionCardState extends State<_HeroActionCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(18);
    final accentColor = widget.isPrimary
        ? const Color(0xFF885CFF)
        : const Color(0xFF70FFBF);

    final borderColor = widget.isPrimary
        ? (_isHovered
              ? const Color(0xFFA98AFF)
              : const Color(0xFF885CFF).withValues(alpha: 0.75))
        : (_isHovered
              ? Colors.white.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.14));

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: widget.isPrimary
                ? LinearGradient(
                    colors: [
                      const Color(
                        0xFF712BFF,
                      ).withValues(alpha: _isHovered ? 0.34 : 0.24),
                      const Color(
                        0xFF4A7DFF,
                      ).withValues(alpha: _isHovered ? 0.24 : 0.14),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: widget.isPrimary
                ? null
                : (_isHovered
                      ? const Color(0xFF211A33)
                      : const Color(0xFF191326)),
            borderRadius: borderRadius,
            border: Border.all(
              color: borderColor,
              width: widget.isPrimary ? 1.6 : 1.2,
            ),
            boxShadow: widget.isPrimary
                ? [
                    BoxShadow(
                      color: const Color(
                        0xFF7F4CFF,
                      ).withValues(alpha: _isHovered ? 0.35 : 0.2),
                      blurRadius: _isHovered ? 28 : 20,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(widget.icon, color: accentColor, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: accentColor.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            widget.badge,
                            style: TextStyle(
                              color: accentColor,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Quantico',
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Quantico',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: 14,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      widget.actionLabel,
                      style: TextStyle(
                        color: widget.isPrimary
                            ? Colors.white
                            : const Color(0xFF70FFBF),
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Quantico',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: widget.isPrimary
                        ? Colors.white
                        : const Color(0xFF70FFBF),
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

/// Opens the user manual. Shown as a full-width button below the action cards.
class _LearnMoreButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LearnMoreButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF191326),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
        side: BorderSide(
          color: Colors.white.withValues(alpha: 0.14),
          width: 1.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.menu_book_outlined,
            size: 22,
            color: Color(0xFF7CC9FF),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                fontFamily: 'Quantico',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroTextBlock extends StatelessWidget {
  final VoidCallback onQuizTap;
  final VoidCallback onBuildTap;
  final VoidCallback onLearnMoreTap;

  const _HeroTextBlock({
    required this.onQuizTap,
    required this.onBuildTap,
    required this.onLearnMoreTap,
  });

  Widget _buildFeatureDescription(
    BuildContext context,
    AppLocalizations l10n,
    TextStyle baseStyle,
  ) {
    final description = l10n.heroDescription;
    final features = [
      (l10n.buildGenerations, const Color(0xFF70FFBF)),
      (l10n.compatibility, const Color(0xFFA8FF5F)),
      (l10n.priceConversion, const Color(0xFFFF8B5E)),
      (l10n.communityBuilds, const Color(0xFFFF66C4)),
      (l10n.forumDiscussions, const Color(0xFF7CC9FF)),
    ];

    final spans = <TextSpan>[];
    String remaining = description;

    for (final (feature, color) in features) {
      final index = remaining.indexOf(feature);
      if (index != -1) {
        if (index > 0) {
          spans.add(TextSpan(text: remaining.substring(0, index)));
        }
        spans.add(
          TextSpan(
            text: feature,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontFamily: 'Quantico',
            ),
          ),
        );
        remaining = remaining.substring(index + feature.length);
      }
    }

    if (remaining.isNotEmpty) {
      spans.add(TextSpan(text: remaining));
    }

    return RichText(
      text: TextSpan(style: baseStyle, children: spans),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final bodyStyle =
        theme.textTheme.titleMedium?.copyWith(
          color: Colors.white70,
          height: 1.5,
          fontSize: 18,
          fontFamily: 'Quantico',
        ) ??
        const TextStyle(
          color: Colors.white70,
          fontSize: 18,
          height: 1.5,
          fontFamily: 'Quantico',
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SeamlessAnimatedGradientText(
          text: l10n.heroTitle,
          colors: const [
            Color(0xFFA8FF5F),
            Color(0xFF9CFF63),
            Color(0xFF6BFF8F),
            Color(0xFF3BA848),
            Color(0xFF2D8A3E),
          ],
          animationDuration: const Duration(seconds: 10),
          textStyle:
              Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.1,
                fontFamily: 'Quantico',
              ) ??
              const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                height: 1.1,
                fontFamily: 'Quantico',
              ),
        ),
        const SizedBox(height: 24),
        _buildFeatureDescription(context, l10n, bodyStyle),
        const SizedBox(height: 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final quizCard = _HeroActionCard(
              icon: Icons.auto_awesome_outlined,
              badge: l10n.homeQuizCardBadge,
              title: l10n.homeQuizCardTitle,
              description: l10n.homeQuizCardDescription,
              actionLabel: l10n.homeQuizCardAction,
              onTap: onQuizTap,
              isPrimary: true,
            );
            final builderCard = _HeroActionCard(
              icon: Icons.build_outlined,
              badge: l10n.homeBuilderCardBadge,
              title: l10n.homeBuilderCardTitle,
              description: l10n.homeBuilderCardDescription,
              actionLabel: l10n.homeBuilderCardAction,
              onTap: onBuildTap,
              isPrimary: false,
            );

            final learnMoreButton = _LearnMoreButton(
              label: l10n.learnMore,
              onTap: onLearnMoreTap,
            );

            if (constraints.maxWidth >= 560) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: quizCard),
                        const SizedBox(width: 16),
                        Expanded(child: builderCard),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  learnMoreButton,
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                quizCard,
                const SizedBox(height: 16),
                builderCard,
                const SizedBox(height: 16),
                learnMoreButton,
              ],
            );
          },
        ),
      ],
    );
  }
}

class _HeroVisual extends StatelessWidget {
  final Flutter3DController controller;
  final bool isRotating;

  const _HeroVisual({required this.controller, required this.isRotating});

  Widget _build3DModel(BuildContext context) {
    return Flutter3DViewer(
      src: 'assets/assets/3d_models/pc.glb',
      controller: controller,
      enableTouch: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.width > 1080 ? 560.0 : 420.0;

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/hero_effect.png',
                  width: height + 1000,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: IgnorePointer(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _build3DModel(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A custom animated gradient text widget that ensures seamless looping
/// by using a repeating gradient pattern that wraps around continuously.
class _SeamlessAnimatedGradientText extends StatefulWidget {
  final String text;
  final List<Color> colors;
  final Duration animationDuration;
  final TextStyle? textStyle;

  const _SeamlessAnimatedGradientText({
    required this.text,
    required this.colors,
    required this.animationDuration,
    this.textStyle,
  });

  @override
  State<_SeamlessAnimatedGradientText> createState() =>
      _SeamlessAnimatedGradientTextState();
}

class _SeamlessAnimatedGradientTextState
    extends State<_SeamlessAnimatedGradientText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late List<Color> _extendedColors;
  late List<double> _stops;

  @override
  void initState() {
    super.initState();
    _extendedColors = [...widget.colors, ...widget.colors];
    _stops = List.generate(
      _extendedColors.length,
      (index) => index / (_extendedColors.length - 1),
    );
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth > 2000
            ? 2000.0
            : constraints.maxWidth;
        final rect = Rect.fromLTWH(0, 0, width, 100);

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final scrollProgress = _controller.value;
              final shader = LinearGradient(
                begin: Alignment(-1.0 - scrollProgress * 2, 0),
                end: Alignment(1.0 - scrollProgress * 2, 0),
                colors: _extendedColors,
                stops: _stops,
                tileMode: TileMode.clamp,
              ).createShader(rect);

              return Text(
                widget.text,
                style: (widget.textStyle ?? const TextStyle()).copyWith(
                  color: null,
                  foreground: Paint()..shader = shader,
                  height: 1.2,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
