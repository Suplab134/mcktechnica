import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kAboutImage = 'assets/images/Modern Office at Sunset.webp';
const _kMobileAboutImage = 'assets/images/Sunset Reflections at Modern Headquarters.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// About MCKTECHNICA section.
///
/// Full-width building image as background. A left-to-right dark-navy
/// gradient overlay makes the left text area readable while the building
/// photograph shows through naturally on the right half — no white panel.
///
/// Mobile: image banner on top, dark content panel below.
// ─────────────────────────────────────────────────────────────────────────────
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w        = constraints.maxWidth;
        final isMobile = w < AppTheme.mobileBreakpoint;
        final isTablet = w >= AppTheme.mobileBreakpoint &&
            w < AppTheme.tabletBreakpoint;

        return isMobile
            ? _MobileAbout(screenW: w)
            : _DesktopAbout(screenW: w, isTablet: isTablet);
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop / Tablet
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopAbout extends StatelessWidget {
  const _DesktopAbout({required this.screenW, required this.isTablet});
  final double screenW;
  final bool   isTablet;

  @override
  Widget build(BuildContext context) {
    final minH  = (screenW * 0.40).clamp(460.0, 560.0);
    final textW = isTablet ? screenW * 0.62 : 660.0;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minH),
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            // ── 1. Building image — full background ─────────────────────
            Positioned.fill(
              child: Image.asset(
                _kAboutImage,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppTheme.navyDark),
              ),
            ),

            // ── 2. Dark gradient overlay — opaque left, clear right ──────
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end:   Alignment.centerRight,
                    stops: [0.0, 0.44, 0.70, 1.0],
                    colors: [
                      Color(0xF5060F1E),
                      Color(0xD8060F1E),
                      Color(0x660A1628),
                      Color(0x150A1628),
                    ],
                  ),
                ),
              ),
            ),

            // ── 3. Text content left-aligned ────────────────────────────
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 32 : 40,
                  vertical: 64,
                ),
                child: SizedBox(
                  width: textW,
                  child: const _AboutTextBlock(onDark: true, isMobile: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile — portrait headquarters photograph with top-scrimmed copy above building
// ─────────────────────────────────────────────────────────────────────────────
class _MobileAbout extends StatelessWidget {
  const _MobileAbout({required this.screenW});
  final double screenW;

  @override
  Widget build(BuildContext context) {
    final mobileMinH = (screenW * 1.44).clamp(520.0, 620.0).toDouble();

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: mobileMinH),
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            Positioned.fill(
              child: Image.asset(
                _kMobileAboutImage,
                fit: BoxFit.cover,
                alignment: const Alignment(0.0, 0.15),
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppTheme.navyDark),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.48, 0.72, 1.0],
                    colors: [
                      Color(0xC8060F1E),
                      Color(0x9E060F1E),
                      Color(0x28060F1E),
                      Color(0x00060F1E),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                30,
                18,
                (mobileMinH * 0.40).clamp(205.0, 250.0),
              ),
              child: const _AboutTextBlock(onDark: true, isMobile: true),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Text block — approved content, text colours adapt to dark background
// ─────────────────────────────────────────────────────────────────────────────
class _AboutTextBlock extends StatelessWidget {
  const _AboutTextBlock({required this.onDark, required this.isMobile});
  final bool onDark;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final headingColor = onDark ? AppTheme.white           : const Color(0xFF0A1628);
    final bodyColor    = onDark ? const Color(0xFFC4D2E4)  : const Color(0xFF4A5568);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Eyebrow
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24, height: 3,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'ABOUT MCKTECHNICA',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: isMobile ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),

        SizedBox(height: isMobile ? 14 : 18),

        Text(
          'A Technology-Led Enterprise\nBuilding for Tomorrow',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 25 : 42,
            fontWeight: FontWeight.w800,
            color: headingColor,
            height: 1.18,
            letterSpacing: -0.3,
          ),
        ),

        SizedBox(height: isMobile ? 12 : 18),

        Text(
          'MCKTECHNICA PRIVATE LIMITED is an India-based technology-led enterprise '
          'focused on developing digital products and technology-enabled businesses. '
          'The company brings together software development, product planning and '
          'business development to explore practical digital opportunities across '
          'industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18.5,
            fontWeight: FontWeight.w400,
            color: bodyColor,
            height: 1.65,
          ),
        ),

        SizedBox(height: isMobile ? 22 : 30),

        _DiscoverButton(compact: isMobile),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Discover CTA — pill-shaped outlined orange button, solid fill on hover
// ─────────────────────────────────────────────────────────────────────────────
class _DiscoverButton extends StatefulWidget {
  const _DiscoverButton({this.compact = false});
  final bool compact;

  @override
  State<_DiscoverButton> createState() => _DiscoverButtonState();
}

class _DiscoverButtonState extends State<_DiscoverButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () {
          context.go('/about');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 28,
            vertical: widget.compact ? 10 : 14,
          ),
          decoration: BoxDecoration(
            color: _hov
                ? AppTheme.orange
                : (widget.compact
                    ? const Color(0x73060F1E)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.orange, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Discover MCKTECHNICA',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 13 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: _hov ? AppTheme.white : AppTheme.orange,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: _hov ? AppTheme.white : AppTheme.orange,
                size: widget.compact ? 14 : 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
