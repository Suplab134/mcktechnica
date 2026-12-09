import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Confirmed assets ─────────────────────────────────────────────────────────
const _kOfficeBg       = 'assets/images/Modern Office at Sunset.webp';
const _kMobileOfficeBg = 'assets/images/Sunset Reflections at Modern Headquarters.png';
const _kBlueWaveBg       = 'assets/images/Futuristic Amber Lightwave Horizon.webp';
const _kMobileBlueWaveBg = 'assets/images/Luminous Blue and Orange Wave Ribbons.png';
const _kLogoCityBg    = 'assets/images/Futuristic Metallic Logo Cityscape.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// About Us full page — assembled inside a [CustomScrollView] matching the
/// same structure as [HomePage] (pinned header + SliverToBoxAdapter sections).
// ─────────────────────────────────────────────────────────────────────────────
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.navyDark,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(child: const AppHeader(activePage: 'about')),
          ),
          const SliverToBoxAdapter(child: _AboutHero()),
          const SliverToBoxAdapter(child: _WhoWeAre()),
          const SliverToBoxAdapter(child: _AtAGlance()),
          const SliverToBoxAdapter(child: _BusinessStrategy()),
          const SliverToBoxAdapter(child: _FocusAreas()),
          const SliverToBoxAdapter(child: _TechnologyInterests()),
          const SliverToBoxAdapter(child: _GeographicStrategy()),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;
  @override double get minExtent => AppTheme.headerHeight;
  @override double get maxExtent => AppTheme.headerHeight;
  @override Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;
  @override bool shouldRebuild(covariant _HeaderDelegate old) => old.child != child;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 1  HERO
// ─────────────────────────────────────────────────────────────────────────────
class _AboutHero extends StatelessWidget {
  const _AboutHero();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w        = constraints.maxWidth;
        final isMobile = w < AppTheme.mobileBreakpoint;
        final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;
        if (isMobile) {
          final mobileMinH = (w * 1.25).clamp(420.0, 520.0).toDouble();
          return ConstrainedBox(
            constraints: BoxConstraints(minHeight: mobileMinH),
            child: SizedBox(
              width: double.infinity,
              child: Stack(
                fit: StackFit.loose,
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      _kMobileOfficeBg,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0.0, 0.25),
                      errorBuilder: (ctx, err, stack) =>
                          Container(color: AppTheme.navyDark),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.0, 0.46, 0.70, 1.0],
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
                      20,
                      32,
                      20,
                      (mobileMinH * 0.48).clamp(200.0, 250.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                              width: 24,
                              height: 3,
                              decoration: BoxDecoration(
                                  color: AppTheme.orange,
                                  borderRadius: BorderRadius.circular(2))),
                          const SizedBox(width: 10),
                          const Text('ABOUT US',
                              style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.orange,
                                  letterSpacing: 2.0)),
                        ]),
                        const SizedBox(height: 12),
                        const Text(
                          'About Us',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.white,
                            height: 1.1,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'A technology-led enterprise developing digital products, '
                          'building technology-driven businesses and creating opportunities across industries.',
                          style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFFD6E2F0),
                              height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final height = (w * 0.30).clamp(320.0, 440.0);

        return SizedBox(
          width: double.infinity,
          height: height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                _kOfficeBg,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (ctx, err, stack) => Container(color: AppTheme.navyDark),
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.42, 0.72, 1.0],
                    colors: [
                      Color(0xEB060F1E),
                      Color(0xBD060F1E),
                      Color(0x45060F1E),
                      Color(0x00060F1E),
                    ],
                  ),
                ),
              ),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(width: 28, height: 3, decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(2))),
                          const SizedBox(width: 10),
                          const Text('ABOUT US', style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 14.5, fontWeight: FontWeight.w700, color: AppTheme.orange, letterSpacing: 2.0)),
                        ]),
                        const SizedBox(height: 14),
                        Text(
                          'About Us',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: isTablet ? 46 : 56,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.white,
                            height: 1.1,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'A technology-led enterprise developing digital products, '
                          'building technology-driven businesses and creating opportunities across industries.',
                          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 19.5, fontWeight: FontWeight.w400, color: Color(0xFFC4D2E4), height: 1.6),
                        ),
                      ],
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
// § 2  WHO WE ARE
// White background: left text panel | right slant-clipped image
// ─────────────────────────────────────────────────────────────────────────────
class _WhoWeAre extends StatelessWidget {
  const _WhoWeAre();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

      return Container(
        color: AppTheme.white,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : (isTablet ? 24 : 48),
          vertical:   isMobile ? 28 : 40,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: isMobile || isTablet
                ? _WhoWeAreStacked()
                : const _WhoWeAreDesktop(),
          ),
        ),
      );
    });
  }
}

// ── Desktop — white card with slant-clipped image ─────────────────────────────
class _WhoWeAreDesktop extends StatelessWidget {
  const _WhoWeAreDesktop();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 32,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Left: white text panel ─────────────────────────────────
              Expanded(
                flex: 50,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(40, 40, 24, 40),
                  child: const _WhoWeAreText(),
                ),
              ),

              // ── Right: slant-clipped image ─────────────────────────────
              Expanded(
                flex: 50,
                child: ClipPath(
                  clipper: _LeftSlantClipper(slant: 48),
                  child: Image.asset(
                    _kLogoCityBg,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (ctx, err, stack) =>
                        Container(color: AppTheme.navyDark),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Clipper: slants the left edge of the image inward ─────────────────────────
class _LeftSlantClipper extends CustomClipper<Path> {
  const _LeftSlantClipper({required this.slant});
  final double slant; // how many px the top-left is indented

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(slant, 0)        // top-left — indented by slant amount
      ..lineTo(size.width, 0)   // top-right
      ..lineTo(size.width, size.height) // bottom-right
      ..lineTo(0, size.height)  // bottom-left — flush
      ..close();
  }

  @override
  bool shouldReclip(covariant _LeftSlantClipper old) => old.slant != slant;
}

// ── Mobile/Tablet — stacked ───────────────────────────────────────────────────
class _WhoWeAreStacked extends StatelessWidget {
  const _WhoWeAreStacked();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Text panel
          Container(
            color: AppTheme.white,
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
            child: const _WhoWeAreText(),
          ),
          // Image below
          SizedBox(
            height: 200,
            child: Image.asset(
              _kLogoCityBg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: AppTheme.navyDark),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Text content ──────────────────────────────────────────────────────────────
class _WhoWeAreText extends StatelessWidget {
  const _WhoWeAreText();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 24, height: 3,
            decoration: BoxDecoration(
              color: AppTheme.orange,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'COMPANY OVERVIEW',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 11.5 : 14.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.orange,
              letterSpacing: 2.0,
            ),
          ),
        ]),
        const SizedBox(height: 14),
        Text(
          'Who We Are',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 28 : 40,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.15,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'MCKTECHNICA is a technology-led enterprise focused on engineering digital '
          'products, developing technology-driven businesses and creating opportunities '
          'across industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 17.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4A5568),
            height: 1.65,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'We combine technology development, business building and strategic execution '
          'to create scalable, real-world solutions that deliver long-term value for '
          'our customers, partners, investors and the broader ecosystem.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 17.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4A5568),
            height: 1.65,
          ),
        ),
        const SizedBox(height: 26),
        _OrangeFilledButton(
          label: 'Our Business Strategy',
          onTap: () => context.go('/business-strategy'),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  AT A GLANCE
// ─────────────────────────────────────────────────────────────────────────────
class _AtAGlance extends StatelessWidget {
  const _AtAGlance();

  static const _items = [
    _GlanceItem(icon: Icons.corporate_fare_outlined,   value: 'Technology-Led',  label: 'Corporate Enterprise'),
    _GlanceItem(icon: Icons.layers_outlined,           value: 'Multiple',        label: 'Digital Products\n& Initiatives'),
    _GlanceItem(icon: Icons.diversity_3_outlined,      value: 'Diverse',         label: 'Business\nInterests'),
    _GlanceItem(icon: Icons.groups_outlined,           value: '11+',             label: 'In-House Team\n(Full-Time)'),
    _GlanceItem(icon: Icons.flag_outlined,             value: 'India First',     label: 'With Long-Term\nGlobal Ambition'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      color: AppTheme.navyDark,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Label row with bottom line ──────────────────────────
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 0),
                  child: Row(
                    children: [
                      _EyebrowDark('MCKTECHNICA AT A GLANCE'),
                    ],
                  ),
                ),
                Container(height: 1, color: const Color(0xFF1A2A40), margin: const EdgeInsets.only(top: 10)),

                // ── Stats strip ─────────────────────────────────────────
                isMobile
                    ? _MobileGlanceStrip(items: _items)
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: () {
                          final children = <Widget>[];
                          for (int i = 0; i < _items.length; i++) {
                            if (i > 0) children.add(Container(width: 1, height: 56, color: const Color(0xFF1E3050)));
                            children.add(Expanded(child: _GlanceCell(item: _items[i])));
                          }
                          return children;
                        }(),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileGlanceStrip extends StatelessWidget {
  const _MobileGlanceStrip({required this.items});
  final List<_GlanceItem> items;

  bool _isNumeric(String v) =>
      v.isNotEmpty && v.codeUnitAt(0) >= 48 && v.codeUnitAt(0) <= 57;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      if (i > 0) {
        children.add(
          Container(
            width: 1,
            height: 48,
            color: const Color(0xFF1E3050),
          ),
        );
      }
      final item = items[i];
      final numeric = _isNumeric(item.value);
      children.add(
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(item.icon, color: AppTheme.orange, size: 21),
                const SizedBox(height: 5),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.value,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: numeric ? 13.5 : 10.5,
                      fontWeight: FontWeight.w800,
                      color: numeric ? AppTheme.white : AppTheme.orange,
                      height: 1.15,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 8.4,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9DB0C8),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}

class _GlanceCell extends StatelessWidget {
  const _GlanceCell({required this.item});
  final _GlanceItem item;

  @override
  Widget build(BuildContext context) {
    final isNumeric = item.value.isNotEmpty && item.value.codeUnitAt(0) >= 48 && item.value.codeUnitAt(0) <= 57;
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(item.icon, color: AppTheme.orange, size: 42),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.value,
                  style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isNumeric ? 28 : 22, fontWeight: FontWeight.w800, color: isNumeric ? AppTheme.white : AppTheme.orange, height: 1.1),
                ),
                const SizedBox(height: 3),
                Text(item.label, style: const TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 14.5, fontWeight: FontWeight.w400, color: Color(0xFF8898B2), height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlanceItem {
  const _GlanceItem({required this.icon, required this.value, required this.label});
  final IconData icon;
  final String   value;
  final String   label;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 4  BUSINESS STRATEGY
// ─────────────────────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────────────────────
// § 4  BUSINESS STRATEGY
// ─────────────────────────────────────────────────────────────────────────────
class _BusinessStrategy extends StatelessWidget {
  const _BusinessStrategy();

  static const _steps = [
    _Step(icon: Icons.lightbulb_outline,     title: 'Identify',      desc: 'opportunities and solve real needs.'),
    _Step(icon: Icons.layers_outlined,       title: 'Build',         desc: 'scalable digital products and platforms.'),
    _Step(icon: Icons.trending_up_outlined,  title: 'Develop',       desc: 'sustainable businesses and ecosystems.'),
    _Step(icon: Icons.gps_fixed_outlined,    title: 'Create Impact', desc: 'delivering value for users, partners and industries.'),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

      return Container(
        color: AppTheme.white,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
          vertical:   isMobile ? 40 : 48,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: isMobile
                ? _StrategyMobile(steps: _steps)
                : _StrategyDesktop(steps: _steps, isTablet: isTablet),
          ),
        ),
      );
    });
  }
}

// ── Desktop / Tablet ──────────────────────────────────────────────────────────
class _StrategyDesktop extends StatelessWidget {
  const _StrategyDesktop({required this.steps, required this.isTablet});
  final List<_Step> steps;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Left text column ──────────────────────────────────────────────
        SizedBox(
          width: isTablet ? 250 : 340,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              _Eyebrow('OUR APPROACH'),
              SizedBox(height: 14),
              Text(
                'From Technology to\nReal-World Impact',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0A1628),
                  height: 1.2,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'We identify opportunities, build technology platforms, develop businesses '
                'and support their growth through technology, marketing and strategic execution.',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A5568),
                  height: 1.65,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 32),

        // ── Step cards row ────────────────────────────────────────────────
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: () {
              final widgets = <Widget>[];
              for (int i = 0; i < steps.length; i++) {
                widgets.add(Expanded(child: _StepCard(step: steps[i])));
                if (i < steps.length - 1) {
                  widgets.add(const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(Icons.chevron_right_rounded,
                        color: Color(0xFF4A6080), size: 22),
                  ));
                }
              }
              return widgets;
            }(),
          ),
        ),
      ],
    );
  }
}

// ── Mobile ────────────────────────────────────────────────────────────────────
class _StrategyMobile extends StatelessWidget {
  const _StrategyMobile({required this.steps});
  final List<_Step> steps;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (int i = 0; i < steps.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _StepCard(step: steps[i])),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < steps.length
                    ? _StepCard(step: steps[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < steps.length) {
        rows.add(const SizedBox(height: 12));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('OUR APPROACH'),
        const SizedBox(height: 14),
        const Text(
          'From Technology to\nReal-World Impact',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF0A1628), height: 1.2),
        ),
        const SizedBox(height: 14),
        const Text(
          'We identify opportunities, build technology platforms, develop businesses and support their growth.',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 13.5, fontWeight: FontWeight.w400, color: Color(0xFF4A5568), height: 1.65),
        ),
        const SizedBox(height: 24),
        ...rows,
      ],
    );
  }
}

// ── Step card ─────────────────────────────────────────────────────────────────
class _StepCard extends StatelessWidget {
  const _StepCard({required this.step});
  final _Step step;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 18, vertical: isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon centred in a subtle circle
          Container(
            width: isMobile ? 44 : 56, height: isMobile ? 44 : 56,
            decoration: BoxDecoration(
              color: AppTheme.orange.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(step.icon, color: AppTheme.orange, size: isMobile ? 22 : 28),
          ),
          SizedBox(height: isMobile ? 10 : 14),
          Text(
            step.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 14.5 : 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0A1628),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            step.desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 12 : 14.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF4A5568),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _Step {
  const _Step({required this.icon, required this.title, required this.desc});
  final IconData icon;
  final String   title;
  final String   desc;
}

// ─────────────────────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────────────────────
// § 6  FOCUS AREAS
// Amber image bg (low opacity) | left heading | right 3 cards in a row
// ─────────────────────────────────────────────────────────────────────────────
class _FocusAreas extends StatelessWidget {
  const _FocusAreas();

  static const _areas = [
    _Area(icon: Icons.code_outlined,       title: 'Technology Products',     desc: 'Developing proprietary digital platforms and solutions.'),
    _Area(icon: Icons.storefront_outlined, title: 'Business Development',    desc: 'Building and growing technology-enabled businesses across industries.'),
    _Area(icon: Icons.handshake_outlined,  title: 'Strategic Opportunities', desc: 'Collaborating with investors, partners and enterprises to create long-term value.'),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;
      final minH     = isMobile ? 0.0 : (w * 0.26).clamp(260.0, 360.0);

      return ConstrainedBox(
        constraints: BoxConstraints(minHeight: minH),
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            fit: StackFit.loose,
          children: [
            // ── 1. Blue wave background image — low opacity ─────────────
            Positioned.fill(
              child: Image.asset(
                isMobile ? _kMobileBlueWaveBg : _kBlueWaveBg,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF060D1A)),
              ),
            ),
            // ── 2. Subtle dark overlay ───────────────────────────────────
            Positioned.fill(
              child: Container(color: const Color(0x55060D1A)),
            ),
            // ── 3. Content ───────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
                vertical:   isMobile ? 40 : 32,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                  child: isMobile
                      ? _FocusMobile(areas: _areas)
                      : _FocusDesktop(areas: _areas, isTablet: isTablet),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  });
}
}

// ── Desktop — left heading | right 3 cards in a Row ──────────────────────────
class _FocusDesktop extends StatelessWidget {
  const _FocusDesktop({required this.areas, required this.isTablet});
  final List<_Area> areas;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left heading column — fixed width
        SizedBox(
          width: isTablet ? 230 : 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              _Eyebrow('OUR FOCUS AREAS'),
              SizedBox(height: 14),
              Text(
                'A Diversified\nBusiness &\nTechnology\nEcosystem',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.white,
                  height: 1.18,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 32),

        // Right — 3 cards in a single Row
        Expanded(
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: areas.asMap().entries.map((e) {
                final isLast = e.key == areas.length - 1;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: isLast ? 0 : 16),
                    child: _AreaCard(area: e.value),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Mobile — 2-column grid ────────────────────────────────────────────────────
class _FocusMobile extends StatelessWidget {
  const _FocusMobile({required this.areas});
  final List<_Area> areas;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Eyebrow('OUR FOCUS AREAS'),
        const SizedBox(height: 14),
        const Text(
          'A Diversified Business &\nTechnology Ecosystem',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.white, height: 1.2),
        ),
        const SizedBox(height: 22),
        if (areas.length >= 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _AreaCard(area: areas[0])),
                const SizedBox(width: 12),
                Expanded(child: _AreaCard(area: areas[1])),
              ],
            ),
          ),
        if (areas.length > 2) ...[
          const SizedBox(height: 12),
          ...areas.skip(2).map(
                (a) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _AreaCard(area: a),
                ),
              ),
        ],
      ],
    );
  }
}

// ── Area card — dark navy, icon top-left, bold title, grey desc ───────────────
class _AreaCard extends StatelessWidget {
  const _AreaCard({required this.area});
  final _Area area;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1E35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E3050), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(area.icon, color: AppTheme.orange, size: 42),
          const SizedBox(height: 12),
          Text(
            area.title,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 14 : 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            area.desc,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 12.5 : 15,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8898B2),
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _Area {
  const _Area({required this.icon, required this.title, required this.desc});
  final IconData icon;
  final String   title;
  final String   desc;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 7  TECHNOLOGY INTERESTS
// White bg | left text | right 5 image cards with rounded corners + label
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyInterests extends StatelessWidget {
  const _TechnologyInterests();

  static const _techs = [
    _TechInterest(image: 'assets/images/Futuristic AI Microchip on Circuit Board.webp',  name: 'Artificial\nIntelligence'),
    _TechInterest(image: 'assets/images/Glowing Blockchain Network Cubes.webp',           name: 'Blockchain'),
    _TechInterest(image: 'assets/images/Futuristic Quantum Computer Chamber.webp',        name: 'Quantum\nComputing'),
    _TechInterest(image: 'assets/images/Neon Cybersecurity Shield and Lock.webp',         name: 'Cybersecurity'),
    _TechInterest(image: 'assets/images/Neon Contactless FinTech Smartphone.webp',        name: 'Financial\nTechnology'),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

      return Container(
        color: AppTheme.white,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
          vertical:   isMobile ? 40 : 48,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: isMobile
                ? _TechInterestsMobile(techs: _techs)
                : _TechInterestsDesktop(techs: _techs, isTablet: isTablet),
          ),
        ),
      );
    });
  }
}

// ── Desktop ───────────────────────────────────────────────────────────────────
class _TechInterestsDesktop extends StatelessWidget {
  const _TechInterestsDesktop({required this.techs, required this.isTablet});
  final List<_TechInterest> techs;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left text column
        SizedBox(
          width: isTablet ? 250 : 330,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              _EyebrowDark('TECHNOLOGY INTERESTS'),
              SizedBox(height: 14),
              Text(
                'Exploring\nNext-Generation\nTechnologies',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0A1628),
                  height: 1.18,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'We are focused on key technology domains that can drive innovation, create new business opportunities and enable long-term growth.',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A5568),
                  height: 1.65,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 32),

        // Right — 5 image cards
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: techs.asMap().entries.map((e) {
              final isLast = e.key == techs.length - 1;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: isLast ? 0 : 12),
                  child: _TechImageCard(tech: e.value),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Mobile ────────────────────────────────────────────────────────────────────
class _TechInterestsMobile extends StatelessWidget {
  const _TechInterestsMobile({required this.techs});
  final List<_TechInterest> techs;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _EyebrowDark('TECHNOLOGY INTERESTS'),
        const SizedBox(height: 14),
        const Text(
          'Exploring Next-Generation Technologies',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0A1628), height: 1.2),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardW = (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 14,
              children: techs.asMap().entries.map((e) {
                final isLastOdd =
                    techs.length.isOdd && e.key == techs.length - 1;
                return SizedBox(
                  width: isLastOdd ? constraints.maxWidth : cardW,
                  child: _TechImageCard(tech: e.value),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

// ── Image card: rounded image + label below ───────────────────────────────────
class _TechImageCard extends StatelessWidget {
  const _TechImageCard({required this.tech});
  final _TechInterest tech;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Rounded image with strict fixed height and BoxFit.cover
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 130,
            width: double.infinity,
            color: const Color(0xFF0D1E35),
            child: Image.asset(
              tech.image,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) => const Center(
                child: Icon(Icons.computer_outlined, color: AppTheme.orange, size: 36),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Fixed-height label container ensures 1-line and 2-line labels align equally
        SizedBox(
          height: 46,
          child: Center(
            child: Text(
              tech.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 13 : 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF0A1628),
                height: 1.25,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TechInterest {
  const _TechInterest({required this.image, required this.name});
  final String image;
  final String name;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 8  GEOGRAPHIC STRATEGY
// Left: skyline image panel | Centre: text | Right: India map visual
// ─────────────────────────────────────────────────────────────────────────────
class _GeographicStrategy extends StatelessWidget {
  const _GeographicStrategy();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;
      if (isMobile) {
        final mobileMinH = (w * 1.38).clamp(480.0, 580.0).toDouble();
        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: mobileMinH),
          child: SizedBox(
            width: double.infinity,
            child: Stack(
              fit: StackFit.loose,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    "assets/images/Neon India Over a Futuristic Skyline.png",
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    errorBuilder: (ctx, err, stack) =>
                        Container(color: const Color(0xFF060D1A)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.42, 0.72, 1.0],
                        colors: [
                          Color(0x28060D1A),
                          Color(0x99060D1A),
                          Color(0xD8060D1A),
                          Color(0xEE060D1A),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    (mobileMinH * 0.42).clamp(185.0, 235.0),
                    20,
                    36,
                  ),
                  child: const _GeoText(),
                ),
              ],
            ),
          ),
        );
      }

      final minH = (w * 0.28).clamp(320.0, 420.0);

      return ConstrainedBox(
        constraints: BoxConstraints(minHeight: minH),
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            fit: StackFit.loose,
            children: [
              // ── Full-bleed background: India skyline ──────────────────
              Positioned.fill(
                child: Image.asset(
                  "assets/images/India Futuristic Skyline at Sunset.webp",
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  errorBuilder: (ctx, err, stack) =>
                      Container(color: const Color(0xFF060D1A)),
                ),
              ),

              // ── Gradient overlay — right side darker for text ─────────
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      stops: [0.0, 0.35, 0.65, 1.0],
                      colors: [
                        Color(0x44060D1A), // left — image visible
                        Color(0xBB060D1A), // mid-left
                        Color(0xDD060D1A), // mid-right — text readable
                        Color(0xEE060D1A), // right — darkest
                      ],
                    ),
                  ),
                ),
              ),

              // ── Content ───────────────────────────────────────────────
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 32 : 56,
                      vertical: 52,
                    ),
                    child: _GeoDesktop(isTablet: isTablet),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _GeoDesktop extends StatelessWidget {
  const _GeoDesktop({required this.isTablet});
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left spacer — lets the city skyline breathe
        const Expanded(flex: 35, child: SizedBox()),

        // Centre text — 65 %
        Expanded(
          flex: 65,
          child: const _GeoText(),
        ),
      ],
    );
  }
}

class _GeoText extends StatelessWidget {
  const _GeoText();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('OUR GEOGRAPHIC STRATEGY'),
        const SizedBox(height: 14),
        Text(
          'India First',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 30 : 44, fontWeight: FontWeight.w800, color: AppTheme.white, height: 1.1, letterSpacing: -0.4),
        ),
        const SizedBox(height: 16),
        Text(
          'Our immediate focus is to develop and establish businesses within India, '
          'expand across Indian markets and build a strong, diversified portfolio.',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 14.5 : 18, fontWeight: FontWeight.w400, color: const Color(0xFFB0BEC8), height: 1.65),
        ),
        const SizedBox(height: 10),
        Text(
          'We will explore international expansion when it is commercially and operationally appropriate.',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 14.5 : 18, fontWeight: FontWeight.w400, color: const Color(0xFFB0BEC8), height: 1.65),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared helpers
// ─────────────────────────────────────────────────────────────────────────────

/// Orange bar + uppercase label (for dark backgrounds)
class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 24, height: 3, decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text(text, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 11.5 : 14.5, fontWeight: FontWeight.w700, color: AppTheme.orange, letterSpacing: 2.0)),
      ],
    );
  }
}

/// Orange bar + uppercase label (for light/white backgrounds)
class _EyebrowDark extends StatelessWidget {
  const _EyebrowDark(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 24, height: 3, decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text(text, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 11.5 : 14.5, fontWeight: FontWeight.w700, color: AppTheme.orange, letterSpacing: 2.0)),
      ],
    );
  }
}

/// Solid orange filled pill button
class _OrangeFilledButton extends StatefulWidget {
  const _OrangeFilledButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  State<_OrangeFilledButton> createState() => _OrangeFilledButtonState();
}

class _OrangeFilledButtonState extends State<_OrangeFilledButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: null,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [BoxShadow(color: AppTheme.orange.withValues(alpha: 0.4), blurRadius: 18, offset: const Offset(0, 6))]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(widget.label, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5, fontWeight: FontWeight.w700, color: AppTheme.white, letterSpacing: 0.3)),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, color: AppTheme.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
