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
          return Container(
            width: double.infinity,
            color: AppTheme.primaryDark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Fit 3:1 panoramic skyline cleanly in a 16:9 top visual frame
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        _kHeroBg,
                        fit: BoxFit.cover,
                        alignment: Alignment.centerRight,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: AppTheme.primaryDark),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [0.0, 0.6, 1.0],
                            colors: [
                              Color(0x1808111F),
                              Color(0x6608111F),
                              Color(0xFF08111F),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
                  child: _HeroTextBlock(
                    isMobile: true,
                    isTablet: false,
                  ),
                ),
              ],
            ),
          );
        }

        final double sectionHeight = isTablet
            ? 540
            : (w * 0.45).clamp(580, 740).toDouble();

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
                alignment: Alignment.centerRight,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppTheme.primaryDark),
              ),

              // ── 2. Gradient overlay ─────────────────────────────────────
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.42, 0.72, 1.0],
                    colors: [
                      Color(0xF2060F1E),
                      Color(0xCC060F1E),
                      Color(0x550A1628),
                      Color(0x200A1628),
                    ],
                  ),
                ),
              ),

              // ── 3. Text + CTA aligned to maxContentWidth ───────────────
              Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 32 : 48,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isTablet ? 580 : 700,
                        ),
                        child: _HeroTextBlock(
                          isMobile: false,
                          isTablet: isTablet,
                        ),
                      ),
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
            Flexible(
              child: Text(
                'A TECHNOLOGY-LED CORPORATE ENTERPRISE',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 11.5 : 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.orange,
                  letterSpacing: 1.8,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: isMobile ? 14 : 20),

        // ── Headline ────────────────────────────────────────────────────
        _HeroHeadline(isMobile: isMobile, isTablet: isTablet),

        SizedBox(height: isMobile ? 14 : 22),

        // ── Description ─────────────────────────────────────────────────
        Text(
          'A technology-led enterprise developing digital products, '
          'building technology-driven businesses and creating '
          'opportunities across industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14.5 : (isTablet ? 17 : 19.5),
            fontWeight: FontWeight.w400,
            color: const Color(0xFFCAD7E8),
            height: 1.6,
          ),
        ),

        SizedBox(height: isMobile ? 24 : 34),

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
    final double fs = isMobile ? 29 : (isTablet ? 44 : 56);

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
// CTA row: solid orange + outlined white (compact pills on mobile too)
// ─────────────────────────────────────────────────────────────────────────────
class _HeroCTA extends StatelessWidget {
  const _HeroCTA({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: isMobile ? 10 : 14,
      runSpacing: 10,
      children: [
        _SolidOrangeButton(
          label: 'Explore Our Portfolio',
          compact: isMobile,
          onTap: () => context.go('/portfolio'),
        ),
        _OutlinedWhiteButton(
          label: 'Investment Opportunities',
          compact: isMobile,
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
    this.compact = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool compact;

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
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 28,
            vertical: widget.compact ? 10 : 15,
          ),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 13 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: widget.compact ? 14 : 17),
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
    this.compact = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool compact;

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
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 28,
            vertical: widget.compact ? 9.5 : 14,
          ),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 13 : 15.5,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: widget.compact ? 14 : 17),
            ],
          ),
        ),
      ),
    );
  }
}
