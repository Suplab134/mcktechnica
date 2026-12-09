import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kHeroBg = 'assets/images/Neon Ribbon Skyline at Night.webp';
const _kMobileHeroBg = 'assets/images/Futuristic Neon M Cityscape.webp';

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
          final mobileMinH = (w * 1.45).clamp(520.0, 630.0).toDouble();
          return ConstrainedBox(
            constraints: BoxConstraints(minHeight: mobileMinH),
            child: SizedBox(
              width: double.infinity,
              child: Stack(
                fit: StackFit.loose,
                children: [
                  // ── 1. Portrait mobile cityscape background ───────────
                  Positioned.fill(
                    child: Image.asset(
                      _kMobileHeroBg,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: AppTheme.primaryDark),
                    ),
                  ),

                  // ── 2. Light top scrim so sky copy pops & lower M stays bright ──
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.0, 0.42, 0.68, 1.0],
                          colors: [
                            Color(0x9E060F1E),
                            Color(0x70060F1E),
                            Color(0x18060F1E),
                            Color(0x00060F1E),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ── 3. Text & side-by-side CTA buttons above skyline ──
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      30,
                      18,
                      (mobileMinH * 0.44).clamp(220.0, 270.0),
                    ),
                    child: const _HeroTextBlock(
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

              // ── 2. Light gradient overlay for left-side text legibility ──
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.38, 0.68, 1.0],
                    colors: [
                      Color(0x9E060F1E),
                      Color(0x66060F1E),
                      Color(0x1C060F1E),
                      Color(0x00060F1E),
                    ],
                  ),
                ),
              ),

              // ── 3. Text + CTA left-aligned ────────────────────────────────
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 32 : 40,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet ? 580 : 720,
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
    if (isMobile) {
      return Row(
        children: [
          Expanded(
            child: _SolidOrangeButton(
              label: 'Explore Our Portfolio',
              compact: true,
              expand: true,
              onTap: () => context.go('/portfolio'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _OutlinedWhiteButton(
              label: 'Investment Opportunities',
              compact: true,
              expand: true,
              onTap: () => context.go('/investment-partnerships'),
            ),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 14,
      runSpacing: 10,
      children: [
        _SolidOrangeButton(
          label: 'Explore Our Portfolio',
          compact: false,
          onTap: () => context.go('/portfolio'),
        ),
        _OutlinedWhiteButton(
          label: 'Investment Opportunities',
          compact: false,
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
    this.expand = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool compact;
  final bool expand;

  @override
  State<_SolidOrangeButton> createState() => _SolidOrangeButtonState();
}

class _SolidOrangeButtonState extends State<_SolidOrangeButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final content = FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: widget.compact ? 12.5 : 15.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.white,
              letterSpacing: widget.compact ? 0.1 : 0.3,
            ),
          ),
          SizedBox(width: widget.compact ? 5 : 8),
          Icon(
            Icons.arrow_forward_rounded,
            color: AppTheme.white,
            size: widget.compact ? 13.5 : 17,
          ),
        ],
      ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.expand ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 10 : 28,
            vertical: widget.compact ? 11 : 14,
          ),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.transparent,
              width: 1.5,
            ),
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
          child: widget.expand ? Center(child: content) : content,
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
    this.expand = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool compact;
  final bool expand;

  @override
  State<_OutlinedWhiteButton> createState() => _OutlinedWhiteButtonState();
}

class _OutlinedWhiteButtonState extends State<_OutlinedWhiteButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final content = FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: widget.compact ? 12.5 : 15.5,
              fontWeight: FontWeight.w600,
              color: AppTheme.white,
              letterSpacing: widget.compact ? 0.1 : 0.3,
            ),
          ),
          SizedBox(width: widget.compact ? 5 : 8),
          Icon(
            Icons.arrow_forward_rounded,
            color: AppTheme.white,
            size: widget.compact ? 13.5 : 17,
          ),
        ],
      ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.expand ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 10 : 28,
            vertical: widget.compact ? 11 : 14,
          ),
          decoration: BoxDecoration(
            color: _hov
                ? AppTheme.white.withValues(alpha: 0.10)
                : (widget.compact
                    ? const Color(0x66060F1E)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _hov
                  ? AppTheme.white
                  : (widget.compact
                      ? const Color(0xFF7A91B0)
                      : const Color(0xFF4A617E)),
              width: 1.5,
            ),
          ),
          child: widget.expand ? Center(child: content) : content,
        ),
      ),
    );
  }
}
