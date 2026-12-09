import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Image assets ─────────────────────────────────────────────────────────────
const _kHeroBg       = 'assets/images/Modern Office at Sunset.webp';
const _kMobileHeroBg = 'assets/images/Sunset Reflections at Modern Headquarters.webp';
const _kClotreeLogo  = 'assets/images/Clotree.webp';
const _kClotreeStore = 'assets/images/Golden Hour Shopping Bags.webp';
const _kAssuredLogo  = 'assets/images/Assured.webp';
const _kAssuredReal  = 'assets/images/Sunlit Modern Residential Boulevard.webp';
const _kEcosystemBg       = 'assets/images/Futuristic Amber Lightwave Horizon.webp';
const _kMobileEcosystemBg = 'assets/images/Luminous Blue and Orange Wave Ribbons.webp';

// GlobalKey to scroll to showcase section
final _showcaseKey = GlobalKey();

// ─────────────────────────────────────────────────────────────────────────────
/// Associated Companies full dedicated page.
/// Matches the official design reference mockup:
///  1. Pinned navigation header
///  2. Hero with breadcrumb and glass corporate building facade
///  3. "Independent Businesses, Shared Vision" strategic overview
///  4. Split showcase cards (CLOTREE & ADISHESHA / Assured)
///  5. "Building Greater Value Together" ecosystem banner
///  6. "Explore Our Businesses" bottom action strip
///  7. Corporate footer
// ─────────────────────────────────────────────────────────────────────────────
class AssociatedCompaniesPage extends StatelessWidget {
  const AssociatedCompaniesPage({super.key});

  static void _scrollToShowcase() {
    final ctx = _showcaseKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'associated'),
            ),
          ),
          const SliverToBoxAdapter(child: _AssociatedHero()),
          const SliverToBoxAdapter(child: _AssociatedOverview()),
          SliverToBoxAdapter(
            child: _ShowcaseSection(key: _showcaseKey),
          ),
          const SliverToBoxAdapter(child: _EcosystemSection()),
          SliverToBoxAdapter(
            child: _ExploreBanner(onExploreTap: _scrollToShowcase),
          ),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

// ─── Pinned header delegate ──────────────────────────────────────────────────
class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;

  @override
  double get minExtent => AppTheme.headerHeight;

  @override
  double get maxExtent => AppTheme.headerHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;

  @override
  bool shouldRebuild(covariant _HeaderDelegate oldDelegate) => oldDelegate.child != child;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 1  HERO SECTION (Breadcrumb + Headline + Building Visual)
// ─────────────────────────────────────────────────────────────────────────────
class _AssociatedHero extends StatelessWidget {
  const _AssociatedHero();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final isMobile = w < AppTheme.mobileBreakpoint;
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
                      _kMobileHeroBg,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0.0, 0.25),
                      errorBuilder: (ctx, err, stack) =>
                          Container(color: const Color(0xFF060F1E)),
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
                        Row(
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
                            const Text(
                              'ASSOCIATED COMPANIES',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.orange,
                                letterSpacing: 1.8,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Associated Companies',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.white,
                            height: 1.15,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Strategic businesses within the MCKTECHNICA ecosystem, '
                          'each with a distinct market focus and brand identity.',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14.5,
                            color: Color(0xFFD6E2F0),
                            height: 1.6,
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

        final height = (w * 0.28).clamp(300.0, 400.0);

        return SizedBox(
          width: double.infinity,
          height: height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              Image.asset(
                _kHeroBg,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF060F1E)),
              ),

              // Light gradient overlay for left-side text legibility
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

              // Content aligned to maxContentWidth
              Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 48,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 640),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 28,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: AppTheme.orange,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  'ASSOCIATED COMPANIES',
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.orange,
                                    letterSpacing: 1.8,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            const Text(
                              'Associated\nCompanies',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 56,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.white,
                                height: 1.12,
                                letterSpacing: -0.5,
                              ),
                            ),

                            const SizedBox(height: 16),

                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 680),
                              child: const Text(
                                'Strategic businesses within the MCKTECHNICA ecosystem, '
                                'each with a distinct market focus and brand identity.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 19.5,
                                  color: Color(0xFFC4D2E4),
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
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
// § 2  OVERVIEW STRIP ("Independent Businesses, Shared Vision")
// ─────────────────────────────────────────────────────────────────────────────
class _AssociatedOverview extends StatelessWidget {
  const _AssociatedOverview();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.white,
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 40 : 64,
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      _OverviewHeader(),
                      SizedBox(height: 32),
                      _PillarsRow(isMobile: true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(flex: 44, child: _OverviewHeader()),
                      SizedBox(width: 48),
                      Expanded(flex: 56, child: _PillarsRow(isMobile: false)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _OverviewHeader extends StatelessWidget {
  const _OverviewHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Eyebrow
        Row(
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
            Text(
              'OUR ASSOCIATED BUSINESSES',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          'Independent Businesses,\nShared Vision',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 14),

        Text(
          'MCKTECHNICA works with select businesses that complement its long-term '
          'technology and enterprise strategy. These associated companies operate under '
          'their own brand identities and business leadership, while being part of a '
          'broader collaborative ecosystem.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 14 : 17.5,
            color: const Color(0xFF5A6880),
            height: 1.65,
          ),
        ),
      ],
    );
  }
}

class _PillarsRow extends StatelessWidget {
  const _PillarsRow({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    const pillars = [
      _PillarData(
        icon: Icons.layers_outlined,
        title: 'Diverse Industries',
        desc: 'Businesses across retail, real estate and emerging sectors.',
      ),
      _PillarData(
        icon: Icons.handshake_outlined,
        title: 'Strategic Alignment',
        desc: 'Complementary to MCKTECHNICA\'s long-term vision.',
      ),
      _PillarData(
        icon: Icons.trending_up_rounded,
        title: 'Mutual Growth',
        desc: 'Collaboration, technology and business synergies where relevant.',
      ),
    ];

    if (isMobile) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardW = (constraints.maxWidth - 12) / 2;
          return Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _PillarMobileBox(data: pillars[0])),
                    const SizedBox(width: 12),
                    Expanded(child: _PillarMobileBox(data: pillars[1])),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: SizedBox(
                  width: cardW,
                  child: _PillarMobileBox(data: pillars[2]),
                ),
              ),
            ],
          );
        },
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: pillars.asMap().entries.map((e) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: e.key < 2 ? 20 : 0),
            child: _PillarCard(data: e.value),
          ),
        );
      }).toList(),
    );
  }
}

class _PillarData {
  const _PillarData({
    required this.icon,
    required this.title,
    required this.desc,
  });
  final IconData icon;
  final String title;
  final String desc;
}

class _PillarMobileBox extends StatelessWidget {
  const _PillarMobileBox({required this.data});
  final _PillarData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(data.icon, color: AppTheme.orange, size: 26),
          const SizedBox(height: 10),
          Text(
            data.title,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0A1628),
              height: 1.25,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            data.desc,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 11.5,
              color: Color(0xFF5A6880),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.data});
  final _PillarData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(data.icon, color: AppTheme.orange, size: 36),
        const SizedBox(height: 14),
        Text(
          data.title,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 16 : 19,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0A1628),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          data.desc,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 13 : 15.5,
            color: const Color(0xFF5A6880),
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  SHOWCASE SECTION (The Two Large 3-Part Split Cards)
// ─────────────────────────────────────────────────────────────────────────────
class _ShowcaseSection extends StatelessWidget {
  const _ShowcaseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: const Color(0xFFF8F9FA),
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 14 : (isTablet ? 32 : 56),
              vertical: isMobile ? 28 : 56,
            ),
            child: isMobile
                ? IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _CompanySplitCard(
                            profileRoute: '/associated-companies/clotree',
                            logoAsset: _kClotreeLogo,
                            logoTitle: 'CLOTREE',
                            logoTagline: 'PREMIUM FASHION. TIMELESS YOU.',
                            badgeText: 'Lifestyle & Retail',
                            badgeColor: const Color(0xFFFFE8D6),
                            badgeTextColor: AppTheme.orange,
                            companyName: 'CLOTREE Private Limited',
                            companySub: null,
                            description:
                                'A digital commerce platform for modern lifestyles, offering '
                                'fashion, apparel and everyday lifestyle products.',
                            imageAsset: _kClotreeStore,
                            imageAlt: 'Luxury boutique store interior with clothing racks',
                            isMobileGrid: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _CompanySplitCard(
                            profileRoute: '/associated-companies/assured',
                            logoAsset: _kAssuredLogo,
                            logoTitle: 'ADISHESHA',
                            logoTagline: null,
                            badgeText: 'Real Estate',
                            badgeColor: const Color(0xFFFFE8D6),
                            badgeTextColor: AppTheme.orange,
                            companyName: 'ADI SESHA UNIFIED REAL ESTATE',
                            companySub: '(Trading as Assured)',
                            description:
                                'Developing residential, commercial and mixed-use property '
                                'solutions with quality and long-term value.',
                            imageAsset: _kAssuredReal,
                            imageAlt: 'Sunlit modern residential boulevard',
                            isMobileGrid: true,
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      // ── Card 1: CLOTREE ──────────────────────────────────────────
                      _CompanySplitCard(
                        profileRoute: '/associated-companies/clotree',
                        logoAsset: _kClotreeLogo,
                        logoTitle: 'CLOTREE',
                        logoTagline: 'PREMIUM FASHION. TIMELESS YOU.',
                        badgeText: 'Lifestyle & Retail',
                        badgeColor: const Color(0xFFFFE8D6),
                        badgeTextColor: AppTheme.orange,
                        companyName: 'CLOTREE Private Limited',
                        companySub: null,
                        description:
                            'A digital commerce platform for modern lifestyles, offering '
                            'fashion, apparel and everyday lifestyle products through a '
                            'seamless and customer-focused experience.',
                        imageAsset: _kClotreeStore,
                        imageAlt: 'Luxury boutique store interior with clothing racks',
                      ),

                      const SizedBox(height: 36),

                      // ── Card 2: ADI SESHA (Assured) ──────────────────────────────
                      _CompanySplitCard(
                        profileRoute: '/associated-companies/assured',
                        logoAsset: _kAssuredLogo,
                        logoTitle: 'ADISHESHA',
                        logoTagline: null,
                        badgeText: 'Real Estate',
                        badgeColor: const Color(0xFFFFE8D6),
                        badgeTextColor: AppTheme.orange,
                        companyName:
                            'ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED',
                        companySub: '(Trading as Assured)',
                        description:
                            'A real estate business focused on developing and delivering '
                            'property solutions, including residential, commercial and '
                            'mixed-use projects with a focus on quality, value and long-term growth.',
                        imageAsset: _kAssuredReal,
                        imageAlt: 'Sunlit modern residential boulevard',
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _CompanySplitCard extends StatefulWidget {
  const _CompanySplitCard({
    required this.profileRoute,
    required this.logoAsset,
    required this.logoTitle,
    this.logoTagline,
    required this.badgeText,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.companyName,
    this.companySub,
    required this.description,
    required this.imageAsset,
    required this.imageAlt,
    this.isMobileGrid = false,
  });

  final String profileRoute;
  final String logoAsset;
  final String logoTitle;
  final String? logoTagline;
  final String badgeText;
  final Color badgeColor;
  final Color badgeTextColor;
  final String companyName;
  final String? companySub;
  final String description;
  final String imageAsset;
  final String imageAlt;
  final bool isMobileGrid;

  @override
  State<_CompanySplitCard> createState() => _CompanySplitCardState();
}

class _CompanySplitCardState extends State<_CompanySplitCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= AppTheme.tabletBreakpoint;
    final isMobile = w < AppTheme.mobileBreakpoint;

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hov
                ? AppTheme.orange.withValues(alpha: 0.5)
                : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: _hov
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        clipBehavior: Clip.antiAlias,
        child: isDesktop
            ? IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ── 1. Left Logo Box (Fixed 240 px) ───────────────────
                    Container(
                      width: 240,
                      decoration: const BoxDecoration(
                        border: Border(
                          right: BorderSide(color: Color(0xFFEDF2F7), width: 1.5),
                        ),
                      ),
                      padding: const EdgeInsets.all(28),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 130,
                              height: 130,
                              child: Image.asset(
                                widget.logoAsset,
                                fit: BoxFit.contain,
                                errorBuilder: (ctx, err, stack) => Icon(
                                  Icons.business_rounded,
                                  size: 64,
                                  color: AppTheme.orange.withValues(alpha: 0.4),
                                ),
                              ),
                            ),
                            if (widget.logoTagline != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                widget.logoTagline!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                  color: Color(0xFF718096),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // ── 2. Middle Content Box (Flexible) ──────────────────
                    Expanded(
                      flex: 5,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 36, vertical: 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Badge pill
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: widget.badgeColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                widget.badgeText,
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: widget.badgeTextColor,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Company Name
                            Text(
                              widget.companyName,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0A1628),
                                height: 1.25,
                                letterSpacing: -0.2,
                              ),
                            ),

                            if (widget.companySub != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                widget.companySub!,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF4A5568),
                                ),
                              ),
                            ],

                            const SizedBox(height: 12),

                            // Description
                            Text(
                              widget.description,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 16.5,
                                color: Color(0xFF5A6880),
                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // CTA Button
                            _VisitButton(
                              label: 'Explore Profile',
                              primary: true,
                              onTap: () => context.go(widget.profileRoute),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── 3. Right Curved Showcase Image (Fixed ~360 px) ────
                    SizedBox(
                      width: 360,
                      child: ClipPath(
                        clipper: const _AngledImageClipper(),
                        child: Image.asset(
                          widget.imageAsset,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (ctx, err, stack) => Container(
                            color: const Color(0xFF1A2634),
                            child: const Center(
                              child: Icon(
                                Icons.image_outlined,
                                color: Color(0xFF4A5568),
                                size: 48,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : widget.isMobileGrid
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 98,
                        width: double.infinity,
                        child: Image.asset(
                          widget.imageAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, stack) =>
                              Container(color: const Color(0xFF1A2634)),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF8F9FA),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: const Color(0xFFE2E8F0),
                                        width: 1,
                                      ),
                                    ),
                                    child: Image.asset(
                                      widget.logoAsset,
                                      fit: BoxFit.contain,
                                      errorBuilder: (ctx, err, stack) => const Icon(
                                        Icons.business_rounded,
                                        color: AppTheme.orange,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: widget.badgeColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        widget.badgeText,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          color: widget.badgeTextColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                widget.companyName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0A1628),
                                  height: 1.25,
                                ),
                              ),
                              if (widget.companySub != null) ...[
                                const SizedBox(height: 2),
                                Text(
                                  widget.companySub!,
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF4A5568),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                widget.description,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 11.5,
                                  color: Color(0xFF5A6880),
                                  height: 1.4,
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(height: 12),
                              _VisitButton(
                                label: 'Explore Profile',
                                primary: true,
                                onTap: () => context.go(widget.profileRoute),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                // Tablet & Mobile: Stacked layout
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Image
                  SizedBox(
                    height: isMobile ? 180 : 240,
                    width: double.infinity,
                    child: Image.asset(
                      widget.imageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) =>
                          Container(color: const Color(0xFF1A2634)),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: const Color(0xFFE2E8F0), width: 1),
                              ),
                              child: Image.asset(
                                widget.logoAsset,
                                fit: BoxFit.contain,
                                errorBuilder: (ctx, err, stack) => const Icon(
                                    Icons.business_rounded,
                                    color: AppTheme.orange),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: widget.badgeColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      widget.badgeText,
                                      style: TextStyle(
                                        fontFamily: AppTheme.fontFamily,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: widget.badgeTextColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    widget.companyName,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0A1628),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        if (widget.companySub != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            widget.companySub!,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4A5568),
                            ),
                          ),
                        ],

                        const SizedBox(height: 12),

                        Text(
                          widget.description,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13,
                            color: Color(0xFF5A6880),
                            height: 1.55,
                          ),
                        ),

                        const SizedBox(height: 18),

                        _VisitButton(
                          label: 'Explore Profile',
                          primary: true,
                          onTap: () => context.go(widget.profileRoute),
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

class _VisitButton extends StatelessWidget {
  const _VisitButton({
    required this.label,
    required this.onTap,
    this.primary = true,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: primary ? AppTheme.orange : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(24),
            border: primary
                ? null
                : Border.all(color: const Color(0xFFCBD5E1), width: 1.2),
            boxShadow: primary
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.28),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: primary ? AppTheme.white : const Color(0xFF1E293B),
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                primary ? Icons.arrow_forward_rounded : Icons.north_east_rounded,
                color: primary ? AppTheme.white : const Color(0xFF64748B),
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Angled clipper for right showcase image ─────────────────────────────────
class _AngledImageClipper extends CustomClipper<Path> {
  const _AngledImageClipper();

  @override
  Path getClip(Size size) {
    final path = Path();
    // Inward subtle curve/angle matching reference
    path.moveTo(34, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.quadraticBezierTo(14, size.height * 0.5, 34, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 4  ECOSYSTEM SECTION ("Building Greater Value Together")
// ─────────────────────────────────────────────────────────────────────────────
class _EcosystemSection extends StatelessWidget {
  const _EcosystemSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          // Background wave
          Positioned.fill(
            child: Image.asset(
              isMobile ? _kMobileEcosystemBg : _kEcosystemBg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF060F1E)),
            ),
          ),

          // Deep dark gradient overlay keeping text readable
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: const [0.0, 0.45, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0x99060F1E),
                          Color(0x77060F1E),
                          Color(0x44060F1E),
                        ]
                      : const [
                          Color(0xF2060F1E),
                          Color(0xDD060F1E),
                          Color(0xAA060F1E),
                        ],
                ),
              ),
            ),
          ),

          // Content
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
                  vertical: isMobile ? 48 : 64,
                ),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _EcosystemHeader(),
                          SizedBox(height: 36),
                          _EcosystemGridMobile(),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Expanded(flex: 48, child: _EcosystemHeader()),
                          SizedBox(width: 48),
                          Expanded(flex: 52, child: _EcosystemGridDesktop()),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EcosystemHeader extends StatelessWidget {
  const _EcosystemHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
            Text(
              'A COLLABORATIVE ECOSYSTEM',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          'Building Greater Value Together',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 14),

        Text(
          'Associated companies contribute to a broader ecosystem of businesses, '
          'technology and market opportunities, creating long-term value for customers, '
          'partners and stakeholders.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 14 : 18,
            color: const Color(0xFFBAC7D5),
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _EcosystemGridDesktop extends StatelessWidget {
  const _EcosystemGridDesktop();

  @override
  Widget build(BuildContext context) {
    const items = [
      _EcosystemPillar(icon: Icons.settings_outlined, label: 'Business\nSynergy'),
      _EcosystemPillar(icon: Icons.memory_outlined, label: 'Technology\nEnablement'),
      _EcosystemPillar(icon: Icons.groups_outlined, label: 'Market\nExpansion'),
      _EcosystemPillar(icon: Icons.eco_outlined, label: 'Sustainable\nGrowth'),
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: items.asMap().entries.map((e) {
        return Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: e.key == 0
                      ? Colors.transparent
                      : const Color(0xFF1E2D45),
                  width: 1,
                ),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(e.value.icon, color: AppTheme.white, size: 30),
                const SizedBox(height: 12),
                Text(
                  e.value.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _EcosystemGridMobile extends StatelessWidget {
  const _EcosystemGridMobile();

  @override
  Widget build(BuildContext context) {
    const items = [
      _EcosystemPillar(icon: Icons.settings_outlined, label: 'Business\nSynergy'),
      _EcosystemPillar(icon: Icons.memory_outlined, label: 'Tech\nEnablement'),
      _EcosystemPillar(icon: Icons.groups_outlined, label: 'Market\nExpansion'),
      _EcosystemPillar(icon: Icons.eco_outlined, label: 'Sustainable\nGrowth'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0x55060F1E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: items.asMap().entries.map((e) {
            return Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: e.key == 0
                          ? Colors.transparent
                          : Colors.white.withValues(alpha: 0.18),
                      width: 1,
                    ),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(e.value.icon, color: AppTheme.white, size: 19),
                    const SizedBox(height: 6),
                    Text(
                      e.value.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.white,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _EcosystemPillar {
  const _EcosystemPillar({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  EXPLORE ACTION BANNER ("Explore Our Businesses")
// ─────────────────────────────────────────────────────────────────────────────
class _ExploreBanner extends StatelessWidget {
  const _ExploreBanner({required this.onExploreTap});
  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.white,
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: 28,
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Explore Our Businesses',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0A1628),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Learn more about our associated companies and their business offerings.',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 13,
                          color: Color(0xFF5A6880),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _ActionCtaButton(onTap: onExploreTap),
                    ],
                  )
                : Row(
                    children: [
                      const Text(
                        'Explore Our Businesses',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0A1628),
                        ),
                      ),
                      Container(
                        height: 32,
                        width: 1,
                        color: const Color(0xFFD2D6DC),
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                      ),
                      const Expanded(
                        child: Text(
                          'Learn more about our associated companies and their business offerings.',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 16.5,
                            color: Color(0xFF5A6880),
                          ),
                        ),
                      ),
                      _ActionCtaButton(onTap: onExploreTap),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ActionCtaButton extends StatelessWidget {
  const _ActionCtaButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.orange.withValues(alpha: 0.28),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View All Associated Companies',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
