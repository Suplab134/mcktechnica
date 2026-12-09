import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Assets ──────────────────────────────────────────────────────────────────
const _kGlobeBg       = 'assets/images/Connected Earth Global Network.png';
const _kMobileGlobeBg = 'assets/images/Global Connections Above Earth.png';
const _kAmberBg       = 'assets/images/Modern Glass Office with Metallic Emblem.webp';
const _kMobileCtaBg   = 'assets/images/Midnight Glass Tower Logo.png';

// ─── Filter tabs ─────────────────────────────────────────────────────────────
enum _Filter { all, underDev, upcoming, associated }

// ─────────────────────────────────────────────────────────────────────────────
/// Our Business Portfolio full page.
// ─────────────────────────────────────────────────────────────────────────────
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  _Filter _activeFilter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.navyDark,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
                child: const AppHeader(activePage: 'portfolio')),
          ),
          const SliverToBoxAdapter(child: _PortfolioHero()),
          const SliverToBoxAdapter(child: _PortfolioOverview()),
          SliverToBoxAdapter(
            child: _PortfolioNav(
              active: _activeFilter,
              onChanged: (f) => setState(() => _activeFilter = f),
            ),
          ),
          if (_activeFilter == _Filter.all ||
              _activeFilter == _Filter.underDev)
            const SliverToBoxAdapter(child: _UnderDevelopmentSection()),
          if (_activeFilter == _Filter.all ||
              _activeFilter == _Filter.upcoming)
            const SliverToBoxAdapter(child: _UpcomingSection()),
          if (_activeFilter == _Filter.all ||
              _activeFilter == _Filter.associated)
            const SliverToBoxAdapter(child: _AssociatedSection()),
          const SliverToBoxAdapter(child: _PortfolioCTA()),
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
class _PortfolioHero extends StatelessWidget {
  const _PortfolioHero();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;
      final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

      if (isMobile) {
        final mobileMinH = (w * 1.10).clamp(380.0, 460.0).toDouble();
        return SizedBox(
          width: double.infinity,
          child: Stack(
            fit: StackFit.loose,
            children: [
              Positioned.fill(
                child: Image.asset(
                  _kMobileGlobeBg,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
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
                      stops: [0.0, 0.5, 1.0],
                      colors: [
                        Color(0x88060F1E),
                        Color(0xAA060F1E),
                        Color(0x88060F1E),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                constraints: BoxConstraints(minHeight: mobileMinH),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    _Eyebrow('OUR BUSINESS PORTFOLIO'),
                    SizedBox(height: 12),
                    Text(
                      'Our Business Portfolio',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.white,
                        height: 1.12,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'A growing collection of digital products, technology-enabled '
                      'business initiatives and strategic ventures across multiple industries.',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFE2E8F0),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
            Image.asset(
              _kGlobeBg,
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: AppTheme.navyDark),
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
                      _Eyebrow('OUR BUSINESS PORTFOLIO'),
                      const SizedBox(height: 14),
                      Text(
                        'Our Business\nPortfolio',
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
                        'A growing collection of digital products, technology-enabled '
                        'business initiatives and strategic ventures across multiple industries.',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 19.5,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFC4D2E4),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 2  PORTFOLIO OVERVIEW  — white bg, left orange-border heading, right pillars
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioOverview extends StatelessWidget {
  const _PortfolioOverview();

  static const _pillars = [
    _Pillar(icon: Icons.inventory_2_outlined,  label: 'Proprietary\nProducts'),
    _Pillar(icon: Icons.rocket_launch_outlined, label: 'Scalable\nInitiatives'),
    _Pillar(icon: Icons.diversity_3_outlined,   label: 'Multi-Industry\nFocus'),
    _Pillar(icon: Icons.emoji_events_outlined,  label: 'Long-Term\nValue'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
        vertical:   isMobile ? 32 : 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: isMobile
              ? _OverviewMobile(pillars: _pillars)
              : _OverviewDesktop(pillars: _pillars, isTablet: isTablet),
        ),
      ),
    );
  }
}

class _OverviewDesktop extends StatelessWidget {
  const _OverviewDesktop({required this.pillars, required this.isTablet});
  final List<_Pillar> pillars;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── Left: orange left-border + large heading ────────────────
          SizedBox(
            width: isTablet ? 240 : 320,
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: AppTheme.orange, width: 4),
                ),
              ),
              padding: const EdgeInsets.only(left: 20),
              child: const Text(
                'Building\nPlatforms for\nReal-World\nOpportunities',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0A1628),
                  height: 1.2,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ),

          SizedBox(width: isTablet ? 20 : 32),

          // ── Centre: description ─────────────────────────────────────
          Expanded(
            flex: 32,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'We develop and operate a range of digital products and technology-enabled '
                'business initiatives that address everyday needs, create efficiencies and '
                'open new opportunities across key industries.',
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 17.5,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A5568),
                  height: 1.65,
                ),
              ),
            ),
          ),

          SizedBox(width: isTablet ? 16 : 32),

          // ── Right: 4 pillars with vertical dividers ─────────────────
          Expanded(
            flex: 50,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: () {
                final items = <Widget>[];
                for (int i = 0; i < pillars.length; i++) {
                  if (i > 0) {
                    items.add(Container(
                      width: 1,
                      height: 48,
                      color: const Color(0xFFE2E8F0),
                      margin: EdgeInsets.symmetric(horizontal: isTablet ? 20 : 32),
                    ));
                  }
                  items.add(_PillarItem(pillar: pillars[i]));
                }
                return items;
              }(),
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewMobile extends StatelessWidget {
  const _OverviewMobile({required this.pillars});
  final List<_Pillar> pillars;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: AppTheme.orange, width: 4)),
          ),
          padding: const EdgeInsets.only(left: 14),
          child: const Text(
            'Building Platforms for\nReal-World Opportunities',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF0A1628), height: 1.25),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'We develop and operate a range of digital products and technology-enabled '
          'business initiatives that address everyday needs, create efficiencies and '
          'open new opportunities across key industries.',
          style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 13, fontWeight: FontWeight.w400, color: Color(0xFF4A5568), height: 1.65),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: () {
            final items = <Widget>[];
            for (int i = 0; i < pillars.length; i++) {
              if (i > 0) {
                items.add(
                  Container(
                    width: 1,
                    height: 36,
                    color: const Color(0xFFE2E8F0),
                  ),
                );
              }
              items.add(
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _PillarItem(pillar: pillars[i]),
                  ),
                ),
              );
            }
            return items;
          }(),
        ),
      ],
    );
  }
}

// Individual pillar: icon + label, centred, no box
class _PillarItem extends StatelessWidget {
  const _PillarItem({required this.pillar});
  final _Pillar pillar;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(pillar.icon, color: AppTheme.orange, size: isMobile ? 24 : 44),
        SizedBox(height: isMobile ? 6 : 10),
        Text(
          pillar.label,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 11 : 17,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0A1628),
            height: 1.25,
          ),
        ),
      ],
    );
  }
}

class _Pillar {
  const _Pillar({required this.icon, required this.label});
  final IconData icon;
  final String   label;
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  PORTFOLIO NAVIGATION / FILTER
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioNav extends StatelessWidget {
  const _PortfolioNav({required this.active, required this.onChanged});
  final _Filter active;
  final ValueChanged<_Filter> onChanged;

  static const _tabs = [
    (label: 'All Initiatives',      filter: _Filter.all),
    (label: 'Under Development',    filter: _Filter.underDev),
    (label: 'Upcoming Initiatives', filter: _Filter.upcoming),
    (label: 'Associated Companies', filter: _Filter.associated),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      color: AppTheme.navyDark,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: isMobile ? 12 : 20,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _tabs.map((t) => Padding(
                padding: EdgeInsets.only(right: isMobile ? 8 : 12),
                child: _NavTab(
                  label: t.label,
                  isActive: active == t.filter,
                  compact: isMobile,
                  onTap: () => onChanged(t.filter),
                ),
              )).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatefulWidget {
  const _NavTab({
    required this.label,
    required this.isActive,
    required this.onTap,
    this.compact = false,
  });
  final String label;
  final bool   isActive;
  final VoidCallback onTap;
  final bool   compact;

  @override
  State<_NavTab> createState() => _NavTabState();
}

class _NavTabState extends State<_NavTab> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.isActive;
    final compact = widget.compact;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 13 : 22,
            vertical: compact ? 7 : 12,
          ),
          decoration: BoxDecoration(
            color: active
                ? AppTheme.orange
                : (_hov ? AppTheme.orange.withValues(alpha: 0.08) : Colors.transparent),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: active
                  ? AppTheme.orange
                  : (_hov ? AppTheme.orange.withValues(alpha: 0.5) : const Color(0xFF3A5068)),
              width: 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: compact ? 12 : 14,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? AppTheme.white : const Color(0xFFB0BEC8),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 4  PRODUCTS UNDER DEVELOPMENT
// ─────────────────────────────────────────────────────────────────────────────
class _UnderDevelopmentSection extends StatelessWidget {
  const _UnderDevelopmentSection();

  static const _products = [
    _Product(
      slug: 'mck-pay',
      title: 'MCK Pay',
      icon: Icons.payment_outlined,
      tag: 'FinTech',
      image: 'assets/images/MCK Pay Product Visual.webp',
      desc: 'A digital payment platform. Further project information will be '
            'published following corporate approval.',
    ),
    _Product(
      slug: 'mavion',
      title: 'MAVION',
      icon: Icons.rocket_launch_outlined,
      tag: 'Technology',
      image: 'assets/images/MAVION Product Visual.webp',
      desc: 'Further project information will be published following corporate approval.',
    ),
    _Product(
      slug: 'dtaxifi',
      title: 'DTAXIFI',
      icon: Icons.receipt_long_outlined,
      tag: 'Tax & Finance',
      image: 'assets/images/DTAXIFI Product Visual.webp',
      desc: 'A tax and finance-focused digital platform. Its services and capabilities '
            'will be communicated as they are confirmed.',
    ),
    _Product(
      slug: 'travel-tourism',
      title: 'Travel & Tourism Ecosystem',
      icon: Icons.travel_explore_outlined,
      tag: 'Travel',
      image: 'assets/images/Lone Hiker at Sunrise Over Misty Mountains.webp',
      desc: 'A digital ecosystem initiative within the travel and tourism sector, '
            'currently under development.',
    ),
    _Product(
      slug: 'ngo-ecosystem',
      title: 'NGO Digital Ecosystem',
      icon: Icons.volunteer_activism_outlined,
      tag: 'Social Impact',
      image: 'assets/images/Nurturing a Greener Future.webp',
      desc: 'A digital ecosystem initiative focused on the NGO and social-impact '
            'sector, currently under development.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
        vertical:   isMobile ? 40 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(
                eyebrow: 'PRODUCTS UNDER DEVELOPMENT',
                title: 'Products Under Development',
                desc: 'Our current portfolio of digital products and technology '
                      'initiatives at various stages of active development.',
                badge: 'Under Development',
                badgeColor: const Color(0xFF1A56DB),
                dark: false,
              ),
              const SizedBox(height: 32),
              _ProductGrid(products: _products, isMobile: isMobile, isTablet: isTablet),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  UPCOMING INITIATIVES
// ─────────────────────────────────────────────────────────────────────────────
class _UpcomingSection extends StatelessWidget {
  const _UpcomingSection();

  static const _products = [
    _Product(
      slug: 'nevilo',
      title: 'NEVILO',
      icon: Icons.electric_bolt_outlined,
      tag: 'Technology',
      image: 'assets/images/Futuristic Nevilo Neon Tech Logo.webp',
      desc: 'An upcoming product initiative. Further information will be published '
            'following corporate approval.',
    ),
    _Product(
      slug: 'food-restaurant',
      title: 'Food & Restaurant Ecosystem',
      icon: Icons.restaurant_outlined,
      tag: 'Food & Beverage',
      image: 'assets/images/Amberlit Cityscape Dining Room.webp',
      desc: 'A digital ecosystem initiative targeting the food and restaurant industry.',
    ),
    _Product(
      slug: 'mobility-logistics',
      title: 'Mobility & Logistics Ecosystem',
      icon: Icons.local_shipping_outlined,
      tag: 'Logistics',
      image: 'assets/images/Futuristic Truck at Golden Highway Dawn.webp',
      desc: 'A digital ecosystem initiative within the mobility and logistics sector.',
    ),
    _Product(
      slug: 'agriculture',
      title: 'Agriculture Digital Ecosystem',
      icon: Icons.agriculture_outlined,
      tag: 'Agriculture',
      image: 'assets/images/Golden Sunrise Over Crop Rows.webp',
      desc: 'A digital ecosystem initiative focused on agricultural operations and supply chains.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.navyDark,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
        vertical:   isMobile ? 40 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(
                eyebrow: 'UPCOMING INITIATIVES',
                title: 'Upcoming Initiatives',
                desc: 'Business and technology initiatives that are planned or in '
                      'early-stage exploration.',
                badge: 'Upcoming',
                badgeColor: const Color(0xFF7C3AED),
                dark: true,
              ),
              const SizedBox(height: 32),
              _ProductGrid(products: _products, isMobile: isMobile, isTablet: isTablet),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 6  ASSOCIATED COMPANIES
// ─────────────────────────────────────────────────────────────────────────────
class _AssociatedSection extends StatelessWidget {
  const _AssociatedSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 32 : 56),
        vertical:   isMobile ? 40 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(
                eyebrow: 'ASSOCIATED COMPANIES',
                title: 'Associated Companies',
                desc: 'Strategic businesses within the MCKTECHNICA ecosystem.',
                badge: null,
                badgeColor: null,
                dark: false,
              ),
              const SizedBox(height: 32),
              isMobile
                  ? LayoutBuilder(
                      builder: (context, constraints) {
                        final cardW = (constraints.maxWidth - 12) / 2;
                        final cardH = cardW < 180 ? 226.0 : 210.0;
                        return Row(
                          children: [
                            SizedBox(
                              width: cardW,
                              height: cardH,
                              child: _AssocCard(
                                name: 'CLOTREE',
                                trademark: true,
                                badge: 'Under Development',
                                badgeColor: const Color(0xFF1A56DB),
                                desc: 'Fashion and lifestyle retail business.',
                                icon: Icons.checkroom_outlined,
                                route: '/associated-companies/clotree',
                                logoAsset: 'assets/images/Clotree.webp',
                                imageAsset: 'assets/images/Golden Hour Shopping Bags.webp',
                                isMobileGrid: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: cardW,
                              height: cardH,
                              child: _AssocCard(
                                name: 'Assured',
                                trademark: true,
                                badge: 'Operating Business',
                                badgeColor: const Color(0xFF1E7E34),
                                desc: 'Real estate business involved in property-related activities '
                                      'and development of a digital real estate marketplace.',
                                icon: Icons.home_work_outlined,
                                route: '/associated-companies/assured',
                                logoAsset: 'assets/images/Assured.webp',
                                imageAsset: 'assets/images/Sunlit Modern Residential Boulevard.webp',
                                isMobileGrid: true,
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _AssocCard(
                            name: 'CLOTREE',
                            trademark: true,
                            badge: 'Under Development',
                            badgeColor: const Color(0xFF1A56DB),
                            desc: 'Fashion and lifestyle retail business.',
                            icon: Icons.checkroom_outlined,
                            route: '/associated-companies/clotree',
                            logoAsset: 'assets/images/Clotree.webp',
                            imageAsset: 'assets/images/Golden Hour Shopping Bags.webp',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _AssocCard(
                            name: 'Assured',
                            trademark: true,
                            badge: 'Operating Business',
                            badgeColor: const Color(0xFF1E7E34),
                            desc: 'Real estate business involved in property-related activities '
                                  'and development of a digital real estate marketplace.',
                            icon: Icons.home_work_outlined,
                            route: '/associated-companies/assured',
                            logoAsset: 'assets/images/Assured.webp',
                            imageAsset: 'assets/images/Sunlit Modern Residential Boulevard.webp',
                          ),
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

class _AssocCard extends StatefulWidget {
  const _AssocCard({
    required this.name,
    required this.trademark,
    required this.badge,
    required this.badgeColor,
    required this.desc,
    required this.icon,
    required this.route,
    this.logoAsset,
    this.imageAsset,
    this.isMobileGrid = false,
  });
  final String   name;
  final bool     trademark;
  final String   badge;
  final Color    badgeColor;
  final String   desc;
  final IconData icon;
  final String   route;
  final String?  logoAsset;
  final String?  imageAsset;
  final bool     isMobileGrid;

  @override
  State<_AssocCard> createState() => _AssocCardState();
}

class _AssocCardState extends State<_AssocCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    if (widget.isMobileGrid) {
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hov = true),
        onExit:  (_) => setState(() => _hov = false),
        child: GestureDetector(
          onTap: () => context.go(widget.route),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _hov
                    ? AppTheme.orange.withValues(alpha: 0.5)
                    : const Color(0xFFE2E8F0),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: _hov ? 0.10 : 0.06),
                  blurRadius: _hov ? 20 : 12,
                  offset: Offset(0, _hov ? 6 : 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 40,
                            height: 40,
                            padding: const EdgeInsets.all(3),
                            color: const Color(0xFFF9FAFB),
                            child: widget.logoAsset != null
                                ? Image.asset(
                                    widget.logoAsset!,
                                    fit: BoxFit.contain,
                                    errorBuilder: (ctx, err, stack) => Container(
                                      color: AppTheme.orange.withValues(alpha: 0.12),
                                      child: Icon(widget.icon, color: AppTheme.orange, size: 22),
                                    ),
                                  )
                                : Icon(widget.icon, color: AppTheme.orange, size: 22),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    widget.name,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0A1628),
                                    ),
                                  ),
                                ),
                              ),
                              if (widget.trademark)
                                const Padding(
                                  padding: EdgeInsets.only(left: 1, bottom: 2),
                                  child: Text(
                                    '®',
                                    style: TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 7.5,
                                      color: Color(0xFF8898B2),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: widget.badgeColor.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.badge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: widget.badgeColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.desc,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        color: Color(0xFF5A6880),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Explore Profile',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.orange,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 13,
                      color: AppTheme.orange,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final useStacked = constraints.maxWidth < 460;
        final showRightImage = constraints.maxWidth >= 560 && widget.imageAsset != null;

        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hov = true),
          onExit:  (_) => setState(() => _hov = false),
          child: GestureDetector(
            onTap: () => context.go(widget.route),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: useStacked ? null : 215,
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _hov
                      ? AppTheme.orange.withValues(alpha: 0.5)
                      : const Color(0xFFE2E8F0),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: _hov ? 0.10 : 0.06),
                    blurRadius: _hov ? 24 : 14,
                    offset: Offset(0, _hov ? 8 : 3),
                  ),
                  if (_hov)
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.10),
                      blurRadius: 22,
                      offset: const Offset(0, 6),
                    ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: useStacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 72,
                            height: 84,
                            color: const Color(0xFFF9FAFB),
                            child: widget.logoAsset != null
                                ? Image.asset(
                                    widget.logoAsset!,
                                    fit: BoxFit.contain,
                                    errorBuilder: (ctx, err, stack) => Container(
                                      color: AppTheme.orange.withValues(alpha: 0.12),
                                      child: Icon(widget.icon, color: AppTheme.orange, size: 30),
                                    ),
                                  )
                                : Container(
                                    color: AppTheme.orange.withValues(alpha: 0.12),
                                    child: Icon(widget.icon, color: AppTheme.orange, size: 30),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: Text(
                                      widget.name,
                                      style: const TextStyle(
                                        fontFamily: AppTheme.fontFamily,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0A1628),
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                  ),
                                  if (widget.trademark)
                                    const Padding(
                                      padding: EdgeInsets.only(left: 1, bottom: 3),
                                      child: Text(
                                        '®',
                                        style: TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 8,
                                          color: Color(0xFF8898B2),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: widget.badgeColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: widget.badgeColor.withValues(alpha: 0.4),
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  widget.badge,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: widget.badgeColor,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Color(0xFFE2E8F0)),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.desc,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF5A6880),
                            height: 1.55,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              'Explore Profile',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _hov ? AppTheme.orange : const Color(0xFF0A1628),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: _hov ? AppTheme.orange : const Color(0xFF0A1628),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Left section: logo + name + badge (horizontal) ───────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Logo — 86×108
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 86,
                              height: 108,
                              color: const Color(0xFFF9FAFB),
                              child: widget.logoAsset != null
                                  ? Image.asset(
                                      widget.logoAsset!,
                                      fit: BoxFit.contain,
                                      errorBuilder: (ctx, err, stack) => Container(
                                        color: AppTheme.orange.withValues(alpha: 0.12),
                                        child: Icon(widget.icon, color: AppTheme.orange, size: 32),
                                      ),
                                    )
                                  : Container(
                                      color: AppTheme.orange.withValues(alpha: 0.12),
                                      child: Icon(widget.icon, color: AppTheme.orange, size: 32),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          // Name + trademark + badge (vertical)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    widget.name,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0A1628),
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  if (widget.trademark)
                                    const Padding(
                                      padding: EdgeInsets.only(left: 1, bottom: 3),
                                      child: Text(
                                        '®',
                                        style: TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 8,
                                          color: Color(0xFF8898B2),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: widget.badgeColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: widget.badgeColor.withValues(alpha: 0.4),
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  widget.badge,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: widget.badgeColor,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // ── Divider ──────────────────────────────────────────────
                    Container(width: 1, color: const Color(0xFFE2E8F0)),

                    // ── Centre column: description + CTA (vertically centred) ─
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.desc,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF5A6880),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Explore Profile',
                                    style: TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      color: _hov ? AppTheme.orange : const Color(0xFF0A1628),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 15,
                                    color: _hov ? AppTheme.orange : const Color(0xFF0A1628),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // ── Right: image panel (wide desktop cards only) ──────────
                    if (showRightImage)
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                        child: SizedBox(
                          width: 200,
                          child: Image.asset(
                            widget.imageAsset!,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, err, stack) =>
                                Container(color: const Color(0xFFF1F3F5)),
                          ),
                        ),
                      ),
                  ],
                ),
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 7  CLOSING CTA
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioCTA extends StatelessWidget {
  const _PortfolioCTA();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: isMobile ? 0.85 : 0.35,
              child: Image.asset(
                isMobile ? _kMobileCtaBg : _kAmberBg,
                fit: BoxFit.cover,
                alignment: isMobile ? Alignment.centerLeft : Alignment.center,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF060D1A)),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: const [0.0, 0.5, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0xA6060D1A),
                          Color(0x70060D1A),
                          Color(0x33060D1A),
                        ]
                      : const [
                          Color(0xAA060D1A),
                          Color(0x88060D1A),
                          Color(0x99060D1A),
                        ],
                ),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 56,
                  vertical:   isMobile ? 48 : 56,
                ),
                child: isMobile
                    ? _CTAMobile()
                    : const _CTADesktop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CTADesktop extends StatelessWidget {
  const _CTADesktop();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          flex: 40,
          child: Text(
            'Interested in Our\nBusiness Portfolio?',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 38, fontWeight: FontWeight.w800, color: AppTheme.white, height: 1.2, letterSpacing: -0.3),
          ),
        ),
        const SizedBox(width: 40),
        const Expanded(
          flex: 36,
          child: Text(
            'Explore our portfolio of digital products, upcoming initiatives and '
            'technology-led business ventures across industries.',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFF8898B2), height: 1.6),
          ),
        ),
        const SizedBox(width: 32),
        _GetInTouchButton(),
      ],
    );
  }
}

class _CTAMobile extends StatelessWidget {
  const _CTAMobile();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Interested in Our\nBusiness Portfolio?',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.white, height: 1.2)),
        const SizedBox(height: 16),
        const Text('Explore our portfolio of digital products, upcoming initiatives and technology-led business ventures.',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 14, fontWeight: FontWeight.w400, color: Color(0xFFD6E2F0), height: 1.65)),
        const SizedBox(height: 22),
        _GetInTouchButton(fullWidth: false),
      ],
    );
  }
}

class _GetInTouchButton extends StatefulWidget {
  const _GetInTouchButton({this.fullWidth = false});
  final bool fullWidth;

  @override
  State<_GetInTouchButton> createState() => _GetInTouchButtonState();
}

class _GetInTouchButtonState extends State<_GetInTouchButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => context.go('/contact'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [BoxShadow(color: AppTheme.orange.withValues(alpha: 0.45), blurRadius: 20, offset: const Offset(0, 6))]
                : [],
          ),
          child: Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.fullWidth ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Text('Get in Touch',
                style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5, fontWeight: FontWeight.w700, color: AppTheme.white, letterSpacing: 0.3),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward_rounded, color: AppTheme.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared: Product card grid
// ─────────────────────────────────────────────────────────────────────────────
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products, required this.isMobile, required this.isTablet});
  final List<_Product> products;
  final bool isMobile;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    if (!isMobile && !isTablet) {
      // Desktop — row of equal cards with uniform height
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: products.map((p) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: _ProductCard(product: p),
            ),
          )).toList(),
        ),
      );
    }
    if (isMobile) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardW = (constraints.maxWidth - 12) / 2;
          final cardH = cardW < 180 ? 276.0 : 262.0;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: products.map((p) {
              return SizedBox(
                width: cardW,
                height: cardH,
                child: _ProductCard(product: p, isMobileGrid: true),
              );
            }).toList(),
          );
        },
      );
    }

    // Tablet — paired rows of 2 equal-height cards without GridView aspect-ratio clipping
    final rows = <Widget>[];
    for (int i = 0; i < products.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ProductCard(product: products[i], flexibleHeight: true),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < products.length
                    ? _ProductCard(product: products[i + 1], flexibleHeight: true)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < products.length) {
        rows.add(const SizedBox(height: 12));
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}

class _ProductCard extends StatefulWidget {
  const _ProductCard({
    required this.product,
    this.flexibleHeight = false,
    this.isMobileGrid = false,
  });
  final _Product product;
  final bool flexibleHeight;
  final bool isMobileGrid;

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final hasImage = widget.product.image != null;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () {
          context.go('/portfolio/${widget.product.slug}');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: _hov ? const Color(0xFFF0F4FF) : const Color(0xFFF8F9FB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hov ? AppTheme.orange.withValues(alpha: 0.4) : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
            boxShadow: _hov
                ? [BoxShadow(color: AppTheme.orange.withValues(alpha: 0.10), blurRadius: 24, offset: const Offset(0, 6))]
                : [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 3))],
          ),
          clipBehavior: Clip.antiAlias,
          child: widget.isMobileGrid
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasImage)
                      SizedBox(
                        height: 92,
                        width: double.infinity,
                        child: Image.asset(
                          widget.product.image!,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (ctx, err, stack) => Container(
                            color: const Color(0xFFE8ECF0),
                            child: Icon(widget.product.icon, color: AppTheme.orange, size: 28),
                          ),
                        ),
                      ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  widget.product.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0A1628),
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.orange.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: AppTheme.orange.withValues(alpha: 0.3), width: 1),
                                  ),
                                  child: Text(
                                    widget.product.tag,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.orange,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  widget.product.desc,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF4A5568),
                                    height: 1.38,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  'Explore Details',
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: _hov ? AppTheme.orange : const Color(0xFF5A6880),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  color: _hov ? AppTheme.orange : const Color(0xFF5A6880),
                                  size: 12,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image thumbnail with strict uniform height
              if (hasImage)
                SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: Image.asset(
                    widget.product.image!,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (ctx, err, stack) => Container(
                      color: const Color(0xFFE8ECF0),
                      child: Icon(widget.product.icon, color: AppTheme.orange, size: 32),
                    ),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 24),
                      child: Row(
                        children: [
                          if (!hasImage)
                            Container(
                              width: 24, height: 24,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: AppTheme.orange.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Icon(widget.product.icon, color: AppTheme.orange, size: 14),
                            ),
                          Expanded(
                            child: Text(widget.product.title,
                              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: AppTheme.isMobile(context) ? 14.5 : 17.5, fontWeight: FontWeight.w700, color: const Color(0xFF0A1628), height: 1.2),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.orange.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppTheme.orange.withValues(alpha: 0.3), width: 1),
                            ),
                            child: Text(widget.product.tag,
                              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: AppTheme.isMobile(context) ? 10 : 11.5, fontWeight: FontWeight.w700, color: AppTheme.orange, letterSpacing: 0.3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (widget.flexibleHeight)
                      Text(widget.product.desc,
                        style: const TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 13.5, fontWeight: FontWeight.w400, color: Color(0xFF4A5568), height: 1.5),
                      )
                    else
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 72),
                        child: Text(widget.product.desc,
                          style: const TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 14.5, fontWeight: FontWeight.w400, color: Color(0xFF4A5568), height: 1.55),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          'Explore Details',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: AppTheme.isMobile(context) ? 12 : 14,
                            fontWeight: FontWeight.w600,
                            color: _hov ? AppTheme.orange : const Color(0xFF5A6880),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: _hov ? AppTheme.orange : const Color(0xFF5A6880),
                          size: 13,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Product {
  const _Product({
    required this.slug,
    required this.title,
    required this.icon,
    required this.tag,
    required this.desc,
    this.image,
  });
  final String   slug;
  final String   title;
  final IconData icon;
  final String   tag;
  final String   desc;
  final String?  image;
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared: Section header with eyebrow, title, desc and optional badge
// ─────────────────────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.eyebrow,
    required this.title,
    required this.desc,
    required this.badge,
    required this.badgeColor,
    this.dark = true,
  });
  final String  eyebrow;
  final String  title;
  final String  desc;
  final String? badge;
  final Color?  badgeColor;
  final bool    dark;

  @override
  Widget build(BuildContext context) {
    final isMobile   = AppTheme.isMobile(context);
    final titleColor = dark ? AppTheme.white : const Color(0xFF0A1628);
    final descColor  = dark ? const Color(0xFFB0BEC8) : const Color(0xFF4A5568);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            _Eyebrow(eyebrow),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor!.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: badgeColor!.withValues(alpha: 0.4), width: 1),
                ),
                child: Text(badge!, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 11 : 13, fontWeight: FontWeight.w700, color: badgeColor!)),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(title, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 28 : 40, fontWeight: FontWeight.w800, color: titleColor, height: 1.2, letterSpacing: -0.3)),
        const SizedBox(height: 10),
        Text(desc, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 14 : 18, fontWeight: FontWeight.w400, color: descColor, height: 1.65)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared: Eyebrow label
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
        Container(width: 24, height: 3, decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Flexible(
          child: Text(text, style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: isMobile ? 11.5 : 14.5, fontWeight: FontWeight.w700, color: AppTheme.orange, letterSpacing: 2.0)),
        ),
      ],
    );
  }
}
