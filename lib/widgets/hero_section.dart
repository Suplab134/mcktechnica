import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kHeroBg = 'assets/images/Neon Ribbon Skyline at Night.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// Full-width hero banner.
///
/// Background: Neon Ribbon Skyline at Night.png fills the entire section with
/// BoxFit.cover.  A left-to-right gradient overlay keeps the left text
/// legible while the background remains visible on the right.
///
/// Layout:
///   Desktop / Tablet — left-aligned text column only (no extra widget on the
///   right — the background image provides the visual composition).
///   Mobile — same, stacked, with slightly more overlay.
///
/// Height is determined by [LayoutBuilder] so the section scales cleanly
/// from 1366 px all the way to ultrawide without fixed pixel values.
// ─────────────────────────────────────────────────────────────────────────────
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final isMobile  = w < AppTheme.mobileBreakpoint;
        final isTablet  = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

        if (isMobile) {
          return ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 480),
            child: SizedBox(
              width: double.infinity,
              child: Stack(
                fit: StackFit.loose,
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      _kHeroBg,
                      fit: BoxFit.cover,
                      alignment: Alignment.centerRight,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: AppTheme.primaryDark),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          stops: [0.0, 0.7, 1.0],
                          colors: [
                            Color(0xEE060F1E),
                            Color(0xCC060F1E),
                            Color(0x88060F1E),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 48,
                    ),
                    child: _HeroTextBlock(
                      isMobile: true,
                      isTablet: false,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final double sectionHeight = isTablet
            ? 520
            : (w * 0.42).clamp(540, 700).toDouble();

        return SizedBox(
          width: double.infinity,
          height: sectionHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ── 1. Full-cover background image ─────────────────────────
              Image.asset(
                _kHeroBg,
                fit: BoxFit.cover,
                // Right-aligned so the neon MCK ribbon composition sits in
                // the right half of the frame, leaving the left side clear
                // for the text overlay.
                alignment: Alignment.centerRight,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppTheme.primaryDark),
              ),

              // ── 2. Gradient overlay ─────────────────────────────────────
              // Heavily opaque on the left (behind text) fading to lighter
              // on the right so the background artwork is visible.
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.42, 0.72, 1.0],
                    colors: [
                      Color(0xF2060F1E), // very opaque — left text area
                      Color(0xCC060F1E), // mid-left
                      Color(0x550A1628), // mid-right — image showing
                      Color(0x200A1628), // near-transparent right edge
                    ],
                  ),
                ),
              ),

              // ── 3. Text + CTA content ───────────────────────────────────
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 32 : 56,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet
                          ? (w * 0.58).clamp(0, 560)
                          : (w * 0.44).clamp(0, 520),
                    ),
                    child: _HeroTextBlock(
                      isMobile: false,
                      isTablet: isTablet,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Text block: eyebrow → headline → description → CTA buttons
// ─────────────────────────────────────────────────────────────────────────────
class _HeroTextBlock extends StatelessWidget {
  const _HeroTextBlock({
    required this.isMobile,
    required this.isTablet,
  });

  final bool isMobile;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Eyebrow ─────────────────────────────────────────────────────
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 26,
              height: 2.5,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            const Flexible(
              child: Text(
                'A TECHNOLOGY-LED CORPORATE ENTERPRISE',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.orange,
                  letterSpacing: 1.8,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // ── Headline ────────────────────────────────────────────────────
        _HeroHeadline(isMobile: isMobile, isTablet: isTablet),

        const SizedBox(height: 20),

        // ── Description ─────────────────────────────────────────────────
        const Text(
          'A technology-led enterprise developing digital products, '
          'building technology-driven businesses and creating '
          'opportunities across industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14.5,
            fontWeight: FontWeight.w400,
            color: Color(0xFFB8C8DC),
            height: 1.65,
          ),
        ),

        const SizedBox(height: 32),

        // ── CTA buttons ─────────────────────────────────────────────────
        _HeroCTA(isMobile: isMobile),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Headline: white × 2 lines + orange italic "Digital Businesses."
// Font sizes scale across breakpoints via LayoutBuilder.
// ─────────────────────────────────────────────────────────────────────────────
class _HeroHeadline extends StatelessWidget {
  const _HeroHeadline({
    required this.isMobile,
    required this.isTablet,
  });

  final bool isMobile;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final double fs = isMobile ? 28 : (isTablet ? 36 : 44);

    final whiteStyle = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: fs,
      fontWeight: FontWeight.w800,
      color: AppTheme.white,
      height: 1.15,
      letterSpacing: -0.5,
    );

    final orangeStyle = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: fs,
      fontWeight: FontWeight.w800,
      color: AppTheme.orange,
      height: 1.2,
      letterSpacing: -0.5,
      fontStyle: FontStyle.italic,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Engineering the Next', style: whiteStyle),
        Text('Generation of', style: whiteStyle),
        Text('Digital Businesses.', style: orangeStyle),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CTA row: solid orange + outlined white
// ─────────────────────────────────────────────────────────────────────────────
class _HeroCTA extends StatelessWidget {
  const _HeroCTA({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 12,
      children: [
        _SolidOrangeButton(
          label: 'Explore Our Portfolio',
          fullWidth: isMobile,
          onTap: () => context.go('/portfolio'),
        ),
        _OutlinedWhiteButton(
          label: 'Investment Opportunities',
          fullWidth: isMobile,
          onTap: () => context.go('/investment-partnerships'),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Solid orange CTA button
// ─────────────────────────────────────────────────────────────────────────────
class _SolidOrangeButton extends StatefulWidget {
  const _SolidOrangeButton({
    required this.label,
    required this.onTap,
    this.fullWidth = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool fullWidth;

  @override
  State<_SolidOrangeButton> createState() => _SolidOrangeButtonState();
}

class _SolidOrangeButtonState extends State<_SolidOrangeButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.45),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize:
                widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.fullWidth
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: 15),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Outlined white CTA button
// ─────────────────────────────────────────────────────────────────────────────
class _OutlinedWhiteButton extends StatefulWidget {
  const _OutlinedWhiteButton({
    required this.label,
    required this.onTap,
    this.fullWidth = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool fullWidth;

  @override
  State<_OutlinedWhiteButton> createState() => _OutlinedWhiteButtonState();
}

class _OutlinedWhiteButtonState extends State<_OutlinedWhiteButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          decoration: BoxDecoration(
            color: _hov
                ? AppTheme.white.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _hov ? AppTheme.white : const Color(0xFF4A617E),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize:
                widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.fullWidth
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: 15),
            ],
          ),
        ),
      ),
    );
  }
}
