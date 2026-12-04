import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kAboutImage = 'assets/images/Modern Office at Sunset.webp';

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
            ? _MobileAbout()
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
    final sectionH = (screenW * 0.36).clamp(340.0, 480.0);
    final textW    = isTablet ? screenW * 0.60 : (screenW * 0.44).clamp(0.0, 520.0);

    return SizedBox(
      width:  double.infinity,
      height: sectionH,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── 1. Building image — full background ─────────────────────
          Image.asset(
            _kAboutImage,
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: AppTheme.navyDark),
          ),

          // ── 2. Dark gradient overlay — opaque left, clear right ──────
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end:   Alignment.centerRight,
                stops: [0.0, 0.40, 0.65, 1.0],
                colors: [
                  Color(0xF5060F1E), // near-solid dark navy on left
                  Color(0xD0060F1E), // dark mid-left
                  Color(0x660A1628), // semi-transparent mid-right
                  Color(0x150A1628), // near-clear right edge
                ],
              ),
            ),
          ),

          // ── 3. Text content ──────────────────────────────────────────
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 32 : 56,
              ),
              child: SizedBox(
                width: textW,
                child: const _AboutTextBlock(onDark: true),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile — same Stack approach as desktop: image fills section,
// dark overlay on top, text overlaid — no separate blocks below the image.
// ─────────────────────────────────────────────────────────────────────────────
class _MobileAbout extends StatelessWidget {
  const _MobileAbout();

  @override
  Widget build(BuildContext context) {
    // Minimum 500px tall to show image cleanly, expanding naturally if text wraps on narrow phones.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 500),
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            // ── 1. Full-section building image ───────────────────────────
            Positioned.fill(
              child: Image.asset(
                _kAboutImage,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppTheme.navyDark),
              ),
            ),

            // ── 2. Dark overlay ──────────────────────────────────────────
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end:   Alignment.bottomCenter,
                    stops: [0.0, 0.35, 1.0],
                    colors: [
                      Color(0x44060F1E),
                      Color(0xBB060F1E),
                      Color(0xF2060F1E),
                    ],
                  ),
                ),
              ),
            ),

            // ── 3. Text content ──────────────────────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 120, 20, 40),
              child: _AboutTextBlock(onDark: true),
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
  const _AboutTextBlock({required this.onDark});
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final headingColor = onDark ? AppTheme.white           : const Color(0xFF0A1628);
    final bodyColor    = onDark ? const Color(0xFFB8C8DC)  : const Color(0xFF4A5568);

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
            const Text(
              'ABOUT MCKTECHNICA',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        Text(
          'A Technology-Led Enterprise\nBuilding for Tomorrow',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: headingColor,
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          'MCKTECHNICA PRIVATE LIMITED is an India-based technology-led enterprise '
          'focused on developing digital products and technology-enabled businesses. '
          'The company brings together software development, product planning and '
          'business development to explore practical digital opportunities across '
          'industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: bodyColor,
            height: 1.65,
          ),
        ),

        const SizedBox(height: 28),

        const _DiscoverButton(),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Discover CTA — pill-shaped outlined orange button, solid fill on hover
// ─────────────────────────────────────────────────────────────────────────────
class _DiscoverButton extends StatefulWidget {
  const _DiscoverButton();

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
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orange : Colors.transparent,
            // Pill-shaped rounded corners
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
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: _hov ? AppTheme.white : AppTheme.orange,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: _hov ? AppTheme.white : AppTheme.orange,
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
