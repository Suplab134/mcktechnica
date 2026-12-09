import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Asset Constants ─────────────────────────────────────────────────────────
const _kHeroBg = 'assets/images/Rotated MCKTECHNICA Chip Over Asia.png';
const _kMobileHeroBg = 'assets/images/Neon Microchip Powering a Connected Earth.png';
const _kAiChipBg = 'assets/images/Futuristic AI Microchip on Circuit Board.webp';
const _kBlockchainBg = 'assets/images/Glowing Blockchain Network Cubes.webp';
const _kQuantumBg = 'assets/images/Futuristic Quantum Computer Chamber.webp';
const _kCyberBg = 'assets/images/Neon Cybersecurity Shield and Lock.webp';
const _kFintechBg = 'assets/images/Neon Contactless FinTech Smartphone.webp';
const _kRdWorkspaceBg = 'assets/images/Refined Holographic Brain Lab Scene.png';
const _kLightwaveBg = 'assets/images/Futuristic Amber Lightwave Horizon.webp';
const _kMobileLightwaveBg = 'assets/images/Luminous Blue and Orange Wave Ribbons.png';
const _kRoadmapBg = 'assets/images/Neon Corporate Growth Pathway.webp';
const _kMobileRoadmapBg = 'assets/images/Neon Innovation Pathway to Success.png';
const _kImpactBg = 'assets/images/India Futuristic Skyline at Sunset.webp';
const _kMobileImpactBg = 'assets/images/Neon India Over a Futuristic Skyline.png';

// ─────────────────────────────────────────────────────────────────────────────
/// Technology & Innovation Page for MCKTECHNICA.
///
/// Matches the 7-band corporate design mockup:
///   § 1 Hero Banner ("Technology & Innovation" + dual CTA buttons)
///   § 2 Our Technology Vision (White 2-column vision statement + 4 pillars)
///   § 3 Core Technology Pillars (5 dark visual cards in a row)
///   § 4 Research & Development Focus (White 3-column R&D + image + Innovation Areas)
///   § 5 A Connected Innovation Ecosystem (Dark wave strip + 7 capabilities)
///   § 6 Our Technology Roadmap (Pathway background + 3 phased horizon banners)
///   § 7 The Impact We Create ("Sustainable & Inclusive Future" + Partner With Us)
///   § 8 AppFooter
// ─────────────────────────────────────────────────────────────────────────────
class TechnologyPage extends StatefulWidget {
  const TechnologyPage({super.key});

  @override
  State<TechnologyPage> createState() => _TechnologyPageState();
}

class _TechnologyPageState extends State<TechnologyPage> {
  final _pillarsKey = GlobalKey();
  final _rdKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060F1E),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'technology'),
            ),
          ),

          // § 1 Hero Banner
          SliverToBoxAdapter(
            child: _TechnologyHero(
              onExploreTech: () => _scrollTo(_pillarsKey),
              onRdFocus: () => _scrollTo(_rdKey),
            ),
          ),

          // § 2 Our Technology Vision (White band)
          const SliverToBoxAdapter(
            child: _TechnologyVisionBand(),
          ),

          // § 3 Core Technology Pillars (Dark 5-card section)
          SliverToBoxAdapter(
            child: _CoreTechnologyPillarsSection(key: _pillarsKey),
          ),

          // § 4 Our R&D Focus (White 3-column band)
          SliverToBoxAdapter(
            child: _ResearchDevelopmentSection(key: _rdKey),
          ),

          // § 5 A Connected Innovation Ecosystem (Dark 7-icon strip)
          const SliverToBoxAdapter(
            child: _ConnectedEcosystemSection(),
          ),

          // § 6 Our Technology Roadmap (3 phased chevron-banner cards)
          const SliverToBoxAdapter(
            child: _TechnologyRoadmapSection(),
          ),

          // § 7 The Impact We Create ("Partner With Us")
          const SliverToBoxAdapter(
            child: _FutureImpactBannerSection(),
          ),

          // § 8 Footer
          const SliverToBoxAdapter(
            child: AppFooter(),
          ),
        ],
      ),
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;

  @override
  double get minExtent => AppTheme.headerHeight;

  @override
  double get maxExtent => AppTheme.headerHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) =>
      child;

  @override
  bool shouldRebuild(covariant _HeaderDelegate oldDelegate) =>
      oldDelegate.child != child;
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared Eyebrow + Pill Button Helpers
// ─────────────────────────────────────────────────────────────────────────────
class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24,
          height: 3,
          decoration: BoxDecoration(
            color: AppTheme.orange,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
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
    );
  }
}

class _PillButton extends StatefulWidget {
  const _PillButton({
    required this.label,
    required this.onTap,
    this.primary = true,
    this.compact = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
  final bool compact;
  final bool expand;

  @override
  State<_PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<_PillButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final compact = widget.compact || AppTheme.isMobile(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.expand ? 10 : (compact ? 18 : 28),
            vertical: compact ? 10.5 : 14.5,
          ),
          decoration: BoxDecoration(
            color: widget.primary
                ? (_hovered ? AppTheme.orangeLight : AppTheme.orange)
                : (_hovered
                    ? AppTheme.white.withValues(alpha: 0.08)
                    : const Color(0x990A1628)),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: widget.primary
                  ? Colors.transparent
                  : (_hovered ? AppTheme.white : const Color(0xFF4A617E)),
              width: 1.5,
            ),
            boxShadow: widget.primary
                ? [
                    BoxShadow(
                      color: AppTheme.orange
                          .withValues(alpha: _hovered ? 0.45 : 0.25),
                      blurRadius: _hovered ? 18 : 14,
                      offset: Offset(0, _hovered ? 6 : 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.expand
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: widget.expand ? 11.5 : (compact ? 13 : 15.5),
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    letterSpacing: widget.expand ? 0.1 : 0.3,
                  ),
                ),
              ),
              SizedBox(width: widget.expand ? 5 : 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: widget.expand ? 13 : (compact ? 14 : 17),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 1  HERO BANNER
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyHero extends StatelessWidget {
  const _TechnologyHero({
    required this.onExploreTech,
    required this.onRdFocus,
  });

  final VoidCallback onExploreTech;
  final VoidCallback onRdFocus;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    if (isMobile) {
      final screenW = MediaQuery.of(context).size.width;
      final mobileMinH = (screenW * 1.18).clamp(420.0, 500.0).toDouble();
      return SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            Positioned.fill(
              child: Image.asset(
                _kMobileHeroBg,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF071426)),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.55, 1.0],
                    colors: [
                      Color(0xBB071426),
                      Color(0x66071426),
                      Color(0x11071426),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              constraints: BoxConstraints(minHeight: mobileMinH),
              alignment: Alignment.topLeft,
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 32),
              child: _buildCopyColumn(isMobile: true),
            ),
          ],
        ),
      );
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 540),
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
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF071426)),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 32 : 40,
                  vertical: 72,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: _buildCopyColumn(isMobile: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCopyColumn({required bool isMobile}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('TECHNOLOGY & INNOVATION'),
        const SizedBox(height: 18),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 32 : 56,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -0.5,
            ),
            children: const [
              TextSpan(
                text: 'Technology &\n',
                style: TextStyle(color: AppTheme.white),
              ),
              TextSpan(
                text: 'Innovation',
                style: TextStyle(color: AppTheme.orange),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Exploring, developing and applying next-generation technologies '
          'to create scalable, secure and inclusive digital ecosystems for '
          'real-world impact.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14.5 : 19,
            color: const Color(0xFFC4D2E4),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 22),
        if (isMobile)
          Row(
            children: [
              Expanded(
                child: _PillButton(
                  label: 'Explore Technologies',
                  primary: true,
                  compact: true,
                  expand: true,
                  onTap: onExploreTech,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PillButton(
                  label: 'Our R&D Focus',
                  primary: false,
                  compact: true,
                  expand: true,
                  onTap: onRdFocus,
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: 14,
            runSpacing: 12,
            children: [
              _PillButton(
                label: 'Explore Our Technologies',
                primary: true,
                compact: false,
                onTap: onExploreTech,
              ),
              _PillButton(
                label: 'Our R&D Focus',
                primary: false,
                compact: false,
                onTap: onRdFocus,
              ),
            ],
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 2  OUR TECHNOLOGY VISION (White strip: vision copy left + 4 value pillars)
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyVisionBand extends StatelessWidget {
  const _TechnologyVisionBand();

  static const _pillars = [
    _VisionPillar(
      icon: Icons.rocket_launch_outlined,
      label: 'Build\nNext-Gen\nSolutions',
    ),
    _VisionPillar(
      icon: Icons.layers_outlined,
      label: 'Create\nScalable\nPlatforms',
    ),
    _VisionPillar(
      icon: Icons.groups_outlined,
      label: 'Drive\nIndustry\nTransformation',
    ),
    _VisionPillar(
      icon: Icons.eco_outlined,
      label: 'Deliver\nInclusive &\nSustainable Impact',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      width: double.infinity,
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 40),
        vertical: isMobile ? 44 : 56,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLeftCopy(isMobile: true),
                const SizedBox(height: 32),
                _buildMobilePillars(),
              ],
            )
          : isTablet
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLeftCopy(isMobile: false),
                    const SizedBox(height: 36),
                    _buildDesktopPillars(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 34, child: _buildLeftCopy(isMobile: false)),
                    const SizedBox(width: 40),
                    Expanded(flex: 66, child: _buildDesktopPillars()),
                  ],
                ),
    );
  }

  Widget _buildLeftCopy({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('OUR TECHNOLOGY VISION'),
        const SizedBox(height: 12),
        Text(
          'Engineering Innovation\nfor a Better Tomorrow',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 26 : 36,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.18,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'At MCKTECHNICA, we harness emerging technologies to solve real-world '
          'problems, create new business opportunities and build sustainable, '
          'future-ready digital ecosystems for India and beyond.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 17,
            color: const Color(0xFF475569),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopPillars() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: _pillars.asMap().entries.expand((e) {
          final widgets = <Widget>[];
          if (e.key > 0) {
            widgets.add(Container(
              width: 1,
              height: 92,
              color: const Color(0xFFE2E8F0),
            ));
          }
          widgets.add(
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(e.value.icon, color: AppTheme.orange, size: 42),
                    const SizedBox(height: 14),
                    Text(
                      e.value.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0A1628),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
          return widgets;
        }).toList(),
      ),
    );
  }

  Widget _buildMobilePillars() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _pillars.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (ctx, i) {
        final p = _pillars[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(p.icon, color: AppTheme.orange, size: 32),
              const SizedBox(height: 10),
              Text(
                p.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0A1628),
                  height: 1.25,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _VisionPillar {
  const _VisionPillar({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  CORE TECHNOLOGY PILLARS (Dark 5-card section)
// ─────────────────────────────────────────────────────────────────────────────
class _CoreTechnologyPillarsSection extends StatelessWidget {
  const _CoreTechnologyPillarsSection({super.key});

  static const _cards = [
    _PillarCardData(
      title: 'Artificial\nIntelligence (AI)',
      desc:
          'Intelligent solutions for business automation, customer experience and better decision-making.',
      imagePath: _kAiChipBg,
      icon: Icons.psychology_rounded,
    ),
    _PillarCardData(
      title: 'Blockchain',
      desc:
          'Secure, transparent and decentralised systems for payments, asset management and trusted data exchange.',
      imagePath: _kBlockchainBg,
      icon: Icons.hub_outlined,
    ),
    _PillarCardData(
      title: 'Quantum\nComputing',
      desc:
          'Research and exploration in quantum technologies for complex, high-impact use cases.',
      imagePath: _kQuantumBg,
      icon: Icons.blur_on_rounded,
    ),
    _PillarCardData(
      title: 'Cybersecurity',
      desc:
          'Robust security frameworks to protect data, users and business ecosystems across all platforms.',
      imagePath: _kCyberBg,
      icon: Icons.verified_user_outlined,
    ),
    _PillarCardData(
      title: 'Financial\nTechnology (FinTech)',
      desc:
          'Innovative digital financial solutions including payments, wallets, settlements and financial inclusion.',
      imagePath: _kFintechBg,
      icon: Icons.account_balance_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < 1100;

    return Container(
      width: double.infinity,
      color: const Color(0xFF071224),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 40),
        vertical: isMobile ? 48 : 68,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('OUR TECHNOLOGY FOCUS'),
          const SizedBox(height: 12),
          Text(
            'Core Technology Pillars',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 28 : 40,
              fontWeight: FontWeight.w800,
              color: AppTheme.white,
              letterSpacing: -0.3,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Key technology domains that power our products, platforms and business ecosystems.',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 14.5 : 18,
              color: const Color(0xFFB4C4DA),
              height: 1.55,
            ),
          ),
          const SizedBox(height: 36),

          if (isMobile)
            LayoutBuilder(
              builder: (ctx, constraints) {
                final cardW = (constraints.maxWidth - 12) / 2;
                final cardH = cardW < 180 ? 270.0 : 258.0;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: _cards
                      .map((c) => SizedBox(
                            width: cardW,
                            height: cardH,
                            child: _CorePillarCard(data: c, isMobile: true),
                          ))
                      .toList(),
                );
              },
            )
          else if (isTablet)
            LayoutBuilder(
              builder: (ctx, constraints) {
                final cardW = (constraints.maxWidth - 18) / 2;
                return Wrap(
                  spacing: 18,
                  runSpacing: 18,
                  children: _cards
                      .map((c) => SizedBox(
                            width: cardW,
                            child: _CorePillarCard(data: c, isMobile: false),
                          ))
                      .toList(),
                );
              },
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _cards.asMap().entries.map((e) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          right: e.key == _cards.length - 1 ? 0 : 16),
                      child: _CorePillarCard(data: e.value, isMobile: false),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

class _PillarCardData {
  const _PillarCardData({
    required this.title,
    required this.desc,
    required this.imagePath,
    required this.icon,
  });

  final String title;
  final String desc;
  final String imagePath;
  final IconData icon;
}

class _CorePillarCard extends StatefulWidget {
  const _CorePillarCard({
    required this.data,
    required this.isMobile,
  });

  final _PillarCardData data;
  final bool isMobile;

  @override
  State<_CorePillarCard> createState() => _CorePillarCardState();
}

class _CorePillarCardState extends State<_CorePillarCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: const Color(0xFF0C1C34),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hovered ? AppTheme.orange : const Color(0xFF1E3454),
            width: _hovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? AppTheme.orange.withValues(alpha: 0.18)
                  : const Color(0x28000000),
              blurRadius: _hovered ? 22 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.max,
          children: [
            // Visual header
            AspectRatio(
              aspectRatio: widget.isMobile ? 16 / 9 : 16 / 10,
              child: Image.asset(
                widget.data.imagePath,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) => Container(
                  color: const Color(0xFF102440),
                  child: Icon(widget.data.icon,
                      color: AppTheme.orange, size: 42),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(widget.isMobile ? 10 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: widget.isMobile ? 30 : 40,
                        height: widget.isMobile ? 30 : 40,
                        decoration: BoxDecoration(
                          color: AppTheme.orange.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          widget.data.icon,
                          color: AppTheme.orange,
                          size: widget.isMobile ? 17 : 22,
                        ),
                      ),
                      SizedBox(width: widget.isMobile ? 8 : 12),
                      Expanded(
                        child: Text(
                          widget.data.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: widget.isMobile ? 13.5 : 18,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.white,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: widget.isMobile ? 8 : 14),
                  Text(
                    widget.data.desc,
                    maxLines: widget.isMobile ? 4 : 6,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: widget.isMobile ? 11.5 : 15,
                      color: const Color(0xFFA8B9CF),
                      height: widget.isMobile ? 1.4 : 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 4  RESEARCH & DEVELOPMENT FOCUS (White 3-column section)
// ─────────────────────────────────────────────────────────────────────────────
class _ResearchDevelopmentSection extends StatelessWidget {
  const _ResearchDevelopmentSection({super.key});

  static const _innovationAreas = [
    'Product & Platform Development',
    'AI & Data Intelligence',
    'Blockchain & Digital Assets',
    'Quantum Research (Exploratory)',
    'Industry-Specific Tech Solutions',
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < 1050;

    return Container(
      width: double.infinity,
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 40),
        vertical: isMobile ? 48 : 64,
      ),
      child: isMobile || isTablet
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildLeftIntro(isMobile: isMobile),
                const SizedBox(height: 24),
                _buildWorkspacePhoto(),
                const SizedBox(height: 24),
                _buildInnovationAreasBox(isMobile: isMobile),
              ],
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 32, child: _buildLeftIntro(isMobile: false)),
                  const SizedBox(width: 28),
                  Expanded(flex: 38, child: _buildWorkspacePhoto()),
                  const SizedBox(width: 28),
                  Expanded(
                      flex: 30,
                      child: _buildInnovationAreasBox(isMobile: false)),
                ],
              ),
            ),
    );
  }

  Widget _buildLeftIntro({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('RESEARCH & DEVELOPMENT'),
        const SizedBox(height: 12),
        Text(
          'Our R&D Focus',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 28 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.15,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Investing in applied research, product innovation and emerging '
          'technologies to build practical, high-impact solutions for '
          'real-world needs.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 17.5,
            color: const Color(0xFF475569),
            height: 1.65,
          ),
        ),
      ],
    );
  }

  Widget _buildWorkspacePhoto() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Image.asset(
          _kRdWorkspaceBg,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (ctx, err, stack) => Container(
            color: const Color(0xFF0E223D),
            child: const Center(
              child: Icon(Icons.biotech_outlined,
                  color: AppTheme.orange, size: 56),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInnovationAreasBox({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 26),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Innovation Areas',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0A1628),
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          ..._innovationAreas.map(
            (area) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_box_rounded,
                    color: AppTheme.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      area,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 13.5 : 15.5,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  A CONNECTED INNOVATION ECOSYSTEM (7 horizontal icon columns)
// ─────────────────────────────────────────────────────────────────────────────
class _ConnectedEcosystemSection extends StatelessWidget {
  const _ConnectedEcosystemSection();

  static const _items = [
    _EcosystemNode(
      icon: Icons.handshake_outlined,
      label: 'Industry\nPartnerships',
    ),
    _EcosystemNode(
      icon: Icons.code_rounded,
      label: 'Open\nInnovation',
    ),
    _EcosystemNode(
      icon: Icons.groups_outlined,
      label: 'Talent\n& Research',
    ),
    _EcosystemNode(
      icon: Icons.settings_suggest_outlined,
      label: 'Innovation\nLabs',
    ),
    _EcosystemNode(
      icon: Icons.cloud_outlined,
      label: 'Cloud & Scalable\nInfrastructure',
    ),
    _EcosystemNode(
      icon: Icons.storage_outlined,
      label: 'Data &\nAnalytics',
    ),
    _EcosystemNode(
      icon: Icons.eco_outlined,
      label: 'Sustainability\nby Design',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < 1050;

    return Container(
      width: double.infinity,
      color: const Color(0xFF061122),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: isMobile ? 0.48 : 0.22,
              child: Image.asset(
                isMobile ? _kMobileLightwaveBg : _kLightwaveBg,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) => const SizedBox.shrink(),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              color: isMobile ? const Color(0x66061122) : const Color(0xAA061122),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 40),
              vertical: isMobile ? 48 : 64,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Eyebrow('OUR INNOVATION ECOSYSTEM'),
                const SizedBox(height: 12),
                Text(
                  'A Connected Innovation Ecosystem',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 26 : 38,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Bringing together technology, people, partners and industry to turn ideas into real-world solutions.',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 14 : 18,
                    color: const Color(0xFFB4C4DA),
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 40),
                Container(
                  height: 1,
                  color: const Color(0xFF1A2D48),
                ),
                const SizedBox(height: 28),
                if (isMobile)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
                    decoration: BoxDecoration(
                      color: const Color(0x55061122),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                      ),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _items.asMap().entries.map((e) {
                          return Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: e.key == 0
                                        ? Colors.transparent
                                        : Colors.white.withValues(alpha: 0.16),
                                    width: 1,
                                  ),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    e.value.icon,
                                    color: AppTheme.white,
                                    size: 16,
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    e.value.label.replaceAll('Cloud & Scalable\nInfrastructure', 'Cloud &\nInfra'),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFE2E8F0),
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  )
                else if (isTablet)
                  LayoutBuilder(
                    builder: (ctx, constraints) {
                      const cols = 4;
                      final cardW =
                          (constraints.maxWidth - ((cols - 1) * 14)) / cols;
                      return Wrap(
                        spacing: 14,
                        runSpacing: 16,
                        children: _items
                            .map((item) => SizedBox(
                                  width: cardW,
                                  child: Column(
                                    children: [
                                      Icon(item.icon,
                                          color: AppTheme.white, size: 34),
                                      const SizedBox(height: 12),
                                      Text(
                                        item.label,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFE2E8F0),
                                          height: 1.35,
                                        ),
                                      ),
                                    ],
                                  ),
                                ))
                            .toList(),
                      );
                    },
                  )
                else
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: _items.asMap().entries.expand((e) {
                        final widgets = <Widget>[];
                        if (e.key > 0) {
                          widgets.add(Container(
                            width: 1,
                            height: 80,
                            color: const Color(0xFF1E3352),
                          ));
                        }
                        widgets.add(
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(e.value.icon,
                                      color: AppTheme.white, size: 38),
                                  const SizedBox(height: 14),
                                  Text(
                                    e.value.label,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFE2E8F0),
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                        return widgets;
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EcosystemNode {
  const _EcosystemNode({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 6  OUR TECHNOLOGY ROADMAP (3 phased pointed flag banners + open bullet lists)
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyRoadmapSection extends StatelessWidget {
  const _TechnologyRoadmapSection();

  static const _phases = [
    _RoadmapPhase(
      title: 'Short Term',
      horizon: '(0 - 12 Months)',
      icon: Icons.track_changes_rounded,
      headerColors: [Color(0xFFE87A00), Color(0xFFB54D00)],
      points: [
        'Strengthen core platforms',
        'Integrate AI & automation',
        'Expand digital payment ecosystem',
      ],
    ),
    _RoadmapPhase(
      title: 'Medium Term',
      horizon: '(1 - 3 Years)',
      icon: Icons.bar_chart_rounded,
      headerColors: [Color(0xFF1967C9), Color(0xFF0E3E82)],
      points: [
        'Scale blockchain-based solutions',
        'Industry-specific AI applications',
        'Pilot quantum use cases (R&D)',
      ],
    ),
    _RoadmapPhase(
      title: 'Long Term',
      horizon: '(3 - 5+ Years)',
      icon: Icons.flag_rounded,
      headerColors: [Color(0xFF7B3FE4), Color(0xFF4F1FA8)],
      points: [
        'Own blockchain ecosystem',
        'Advanced AI & data intelligence',
        'Commercial quantum applications',
        'Next-gen digital business platforms',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < 1050;
    final stackPhases = screenW < 860;

    return Container(
      width: double.infinity,
      color: const Color(0xFF060F1E),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              isMobile ? _kMobileRoadmapBg : _kRoadmapBg,
              fit: BoxFit.cover,
              alignment: isMobile ? Alignment.center : Alignment.centerLeft,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF060F1E)),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: isMobile ? Alignment.topCenter : Alignment.centerLeft,
                  end: isMobile ? Alignment.bottomCenter : Alignment.centerRight,
                  stops: isMobile
                      ? const [0.0, 0.5, 1.0]
                      : const [0.0, 0.24, 0.48, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0xAA060F1E),
                          Color(0x88060F1E),
                          Color(0xB8060F1E),
                        ]
                      : const [
                          Color(0x33060F1E),
                          Color(0xCC060F1E),
                          Color(0xEB060F1E),
                          Color(0xF6060F1E),
                        ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 40),
              vertical: isMobile ? 48 : 68,
            ),
            child: isMobile || isTablet
                ? _buildRoadmapContent(
                    isMobile: isMobile,
                    stackPhases: stackPhases,
                  )
                : Row(
                    children: [
                      const Expanded(flex: 24, child: SizedBox()),
                      Expanded(
                        flex: 76,
                        child: _buildRoadmapContent(
                          isMobile: false,
                          stackPhases: stackPhases,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapContent({
    required bool isMobile,
    required bool stackPhases,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('THE ROAD AHEAD'),
        const SizedBox(height: 12),
        Text(
          'Our Technology Roadmap',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 28 : 40,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'A phased approach to build, scale and lead with emerging technologies.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18,
            color: const Color(0xFFB4C4DA),
            height: 1.55,
          ),
        ),
        const SizedBox(height: 32),
        if (stackPhases)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _phases.asMap().entries.map((e) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: e.key == _phases.length - 1 ? 0 : 24,
                ),
                child: _RoadmapPhaseColumn(phase: e.value, isMobile: isMobile),
              );
            }).toList(),
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _phases.asMap().entries.expand((e) {
              final widgets = <Widget>[
                Expanded(
                  child: _RoadmapPhaseColumn(phase: e.value, isMobile: false),
                ),
              ];
              if (e.key < _phases.length - 1) {
                widgets.add(
                  const Padding(
                    padding: EdgeInsets.only(top: 27, left: 6, right: 6),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: Color(0xFFB8C7DC),
                      size: 24,
                    ),
                  ),
                );
              }
              return widgets;
            }).toList(),
          ),
      ],
    );
  }
}

class _RoadmapPhase {
  const _RoadmapPhase({
    required this.title,
    required this.horizon,
    required this.icon,
    required this.headerColors,
    required this.points,
  });

  final String title;
  final String horizon;
  final IconData icon;
  final List<Color> headerColors;
  final List<String> points;
}

class _RoadmapPhaseColumn extends StatelessWidget {
  const _RoadmapPhaseColumn({
    required this.phase,
    required this.isMobile,
  });

  final _RoadmapPhase phase;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final arrowDepth = isMobile ? 16.0 : 20.0;
    final bannerMinHeight = isMobile ? 70.0 : 78.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          painter: _RoadmapFlagPainter(
            colors: phase.headerColors,
            radius: 10,
            arrowDepth: arrowDepth,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: bannerMinHeight),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                14,
                arrowDepth + 16,
                14,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          phase.title,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: isMobile ? 16 : 18.5,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.white,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          phase.horizon,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: isMobile ? 12.5 : 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.white.withValues(alpha: 0.92),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    phase.icon,
                    color: AppTheme.white,
                    size: isMobile ? 28 : 32,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.only(left: 4, right: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: phase.points
                .map(
                  (pt) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_rounded,
                            color: AppTheme.orange,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            pt,
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: isMobile ? 13.5 : 15,
                              color: const Color(0xFFDCE6F4),
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _RoadmapFlagPainter extends CustomPainter {
  const _RoadmapFlagPainter({
    required this.colors,
    required this.radius,
    required this.arrowDepth,
  });

  final List<Color> colors;
  final double radius;
  final double arrowDepth;

  @override
  void paint(Canvas canvas, Size size) {
    final r = radius.clamp(0.0, size.height / 2);
    final shoulderX = (size.width - arrowDepth).clamp(r, size.width);
    final midY = size.height / 2;

    final path = Path()
      ..moveTo(r, 0)
      ..lineTo(shoulderX, 0)
      ..lineTo(size.width, midY)
      ..lineTo(shoulderX, size.height)
      ..lineTo(r, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - r)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..close();

    final rect = Offset.zero & size;
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: colors,
      ).createShader(rect);

    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.45), 6, false);
    canvas.drawPath(path, fillPaint);

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = Colors.white.withValues(alpha: 0.16);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _RoadmapFlagPainter oldDelegate) =>
      oldDelegate.colors != colors ||
      oldDelegate.radius != radius ||
      oldDelegate.arrowDepth != arrowDepth;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 7  THE IMPACT WE CREATE ("Sustainable & Inclusive Future")
// ─────────────────────────────────────────────────────────────────────────────
class _FutureImpactBannerSection extends StatelessWidget {
  const _FutureImpactBannerSection();

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < 1050;

    if (isMobile) {
      final mobileMinH = (screenW * 0.95).clamp(320.0, 420.0).toDouble();
      return SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            Positioned.fill(
              child: Image.asset(
                _kMobileImpactBg,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF081428)),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.55, 1.0],
                    colors: [
                      Color(0xAA060F1E),
                      Color(0x88060F1E),
                      Color(0xCC060F1E),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              constraints: BoxConstraints(minHeight: mobileMinH),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 36),
              child: _buildCopy(context, isMobile: true),
            ),
          ],
        ),
      );
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 380),
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            Positioned.fill(
              child: Image.asset(
                _kImpactBg,
                fit: BoxFit.cover,
                alignment: Alignment.centerLeft,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF060F1E)),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.38, 0.60, 1.0],
                    colors: [
                      Color(0x18060F1E),
                      Color(0xAA060F1E),
                      Color(0xEE060F1E),
                      Color(0xFA060F1E),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 32 : 40,
                vertical: 64,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(flex: 52, child: SizedBox()),
                  Expanded(
                    flex: 48,
                    child: _buildCopy(context, isMobile: false),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCopy(BuildContext context, {required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('THE IMPACT WE CREATE'),
        const SizedBox(height: 12),
        Text(
          'Technology for a\nSustainable & Inclusive Future',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.18,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'We use innovation not just to build businesses, but to create '
          'meaningful, long-term value for people, industries and society.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18,
            color: const Color(0xFFC4D2E4),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 26),
        _PillButton(
          label: 'Partner With Us',
          primary: true,
          compact: isMobile,
          onTap: () => context.go('/investment-partnerships'),
        ),
      ],
    );
  }
}
