import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Image assets ─────────────────────────────────────────────────────────────
const _kHeroBg            = 'assets/images/Connected Earth Global Network.png';
const _kMobileHeroBg      = 'assets/images/Global Connections Above Earth.png';
const _kProcessBg       = 'assets/images/India Futuristic Skyline at Sunset.webp';
const _kMobileProcessBg = 'assets/images/Neon India Over a Futuristic Skyline.png';
const _kBottomCtaBg       = 'assets/images/Futuristic Amber Lightwave Horizon.webp';
const _kMobileBottomCtaBg = 'assets/images/Luminous Blue and Orange Wave Ribbons.png';

// Product visuals for the 8 investment opportunity cards
const _kImgMckPay     = 'assets/images/MCK Pay Product Visual.webp';
const _kImgDtaxifi    = 'assets/images/DTAXIFI Product Visual.webp';
const _kImgMavion     = 'assets/images/MAVION Product Visual.webp';
const _kImgClotree    = 'assets/images/Golden Hour Shopping Bags.webp';
const _kImgAssured    = 'assets/images/Sunlit Modern Residential Boulevard.webp';
const _kImgFood       = 'assets/images/Amberlit Cityscape Dining Room.webp';
const _kImgAgri       = 'assets/images/Golden Sunrise Over Crop Rows.webp';
const _kImgEv         = 'assets/images/Futuristic Truck at Golden Highway Dawn.webp';

// Scroll keys
final _opportunitiesKey = GlobalKey();
final _partnershipsKey  = GlobalKey();

// ─────────────────────────────────────────────────────────────────────────────
/// Investment & Partnerships Page.
/// Matches the reference design mockup:
///  1. Sticky top navigation bar
///  2. Hero with Global Handshake, Dual CTA buttons
///  3. "Why Invest or Partner with Us?" 4-pillar value proposition
///  4. 8-card visual Investment Opportunities grid
///  5. "Collaborate for Greater Impact" 5-pillar Partnership Opportunities
///  6. "A Simple and Structured Approach" 4-stage Process
///  7. "Let's Build Together" closing CTA banner with enquiry button
///  8. Corporate footer
// ─────────────────────────────────────────────────────────────────────────────
class InvestmentPartnershipsPage extends StatelessWidget {
  const InvestmentPartnershipsPage({super.key});

  static void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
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
              child: const AppHeader(activePage: 'investment'),
            ),
          ),
          SliverToBoxAdapter(
            child: _InvestmentHero(
              onExploreOpportunities: () => _scrollTo(_opportunitiesKey),
              onBecomePartner: () => _scrollTo(_partnershipsKey),
            ),
          ),
          const SliverToBoxAdapter(child: _WhyPartnerSection()),
          SliverToBoxAdapter(
            child: _OpportunitiesSection(key: _opportunitiesKey),
          ),
          SliverToBoxAdapter(
            child: _PartnershipsSection(key: _partnershipsKey),
          ),
          const SliverToBoxAdapter(child: _ProcessSection()),
          const SliverToBoxAdapter(child: _LetsBuildTogetherBanner()),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

// ─── Header Delegate ─────────────────────────────────────────────────────────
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
// § 1  HERO SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _InvestmentHero extends StatelessWidget {
  const _InvestmentHero({
    required this.onExploreOpportunities,
    required this.onBecomePartner,
  });

  final VoidCallback onExploreOpportunities;
  final VoidCallback onBecomePartner;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final isMobile = w < AppTheme.mobileBreakpoint;
        final isTablet = w >= AppTheme.mobileBreakpoint && w < AppTheme.tabletBreakpoint;

        if (isMobile) {
          final mobileMinH = (w * 1.44).clamp(510.0, 610.0).toDouble();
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
                      alignment: Alignment.center,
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
                          stops: [0.0, 0.45, 0.72, 1.0],
                          colors: [
                            Color(0xA6060F1E),
                            Color(0x70060F1E),
                            Color(0x14060F1E),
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
                      (mobileMinH * 0.43).clamp(210.0, 260.0),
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
                              'INVESTMENT & PARTNERSHIPS',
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
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 29,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                              height: 1.15,
                              letterSpacing: -0.4,
                            ),
                            children: [
                              TextSpan(text: 'Invest, Partner and\n'),
                              TextSpan(
                                text: 'Build the Next Chapter',
                                style: TextStyle(color: AppTheme.orange),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Collaborate with MCKTECHNICA to develop scalable businesses, '
                          'create long-term value and unlock opportunities across multiple '
                          'high-growth sectors.',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14,
                            color: Color(0xFFD6E2F0),
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Expanded(
                              child: _HeroActionButton(
                                label: 'Explore Investment Opportunities',
                                isPrimary: true,
                                expand: true,
                                onTap: onExploreOpportunities,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _HeroActionButton(
                                label: 'Become a Strategic Partner',
                                isPrimary: false,
                                expand: true,
                                onTap: onBecomePartner,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final double heroH = (w * 0.42).clamp(480.0, 620.0);

        return SizedBox(
          width: double.infinity,
          height: heroH,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Background image
              Image.asset(
                _kHeroBg,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF060F1E)),
              ),

              // 2. Content aligned with maxContentWidth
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
                        constraints: const BoxConstraints(maxWidth: 660),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Orange dash line + text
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
                                  'INVESTMENT & PARTNERSHIPS',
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

                            const SizedBox(height: 20),

                            // Headline
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 56,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.white,
                                  height: 1.15,
                                  letterSpacing: -0.4,
                                ),
                                children: [
                                  TextSpan(text: 'Invest, Partner and\n'),
                                  TextSpan(
                                    text: 'Build the Next Chapter',
                                    style: TextStyle(color: AppTheme.orange),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),

                            // Subtitle
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 680),
                              child: const Text(
                                'Collaborate with MCKTECHNICA to develop scalable businesses, '
                                'create long-term value and unlock opportunities across multiple '
                                'high-growth sectors.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 19.5,
                                  color: Color(0xFFC4D2E4),
                                  height: 1.6,
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            // Dual Action Buttons
                            Wrap(
                              spacing: 14,
                              runSpacing: 12,
                              children: [
                                _HeroActionButton(
                                  label: 'Explore Investment Opportunities',
                                  isPrimary: true,
                                  onTap: onExploreOpportunities,
                                ),
                                _HeroActionButton(
                                  label: 'Become a Strategic Partner',
                                  isPrimary: false,
                                  onTap: onBecomePartner,
                                ),
                              ],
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

class _HeroActionButton extends StatefulWidget {
  const _HeroActionButton({
    required this.label,
    required this.isPrimary,
    required this.onTap,
    this.expand = false,
  });

  final String label;
  final bool isPrimary;
  final VoidCallback onTap;
  final bool expand;

  @override
  State<_HeroActionButton> createState() => _HeroActionButtonState();
}

class _HeroActionButtonState extends State<_HeroActionButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.isPrimary;
    final isMobile = AppTheme.isMobile(context);

    final row = FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 12 : 15.5,
              fontWeight: FontWeight.w700,
              color: primary
                  ? AppTheme.white
                  : (_hov ? AppTheme.orange : AppTheme.white),
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(width: isMobile ? 5 : 8),
          Icon(
            Icons.arrow_forward_rounded,
            size: isMobile ? 13.5 : 17,
            color: primary
                ? AppTheme.white
                : (_hov ? AppTheme.orange : AppTheme.white),
          ),
        ],
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.expand ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 10 : 24,
            vertical: isMobile ? 11 : 14,
          ),
          decoration: BoxDecoration(
            color: primary
                ? (_hov ? AppTheme.orangeLight : AppTheme.orange)
                : (_hov
                    ? const Color(0xFF16253B)
                    : const Color(0x990A1628)),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: primary
                  ? Colors.transparent
                  : (_hov ? AppTheme.orange : const Color(0xFF4A5D78)),
              width: 1.5,
            ),
            boxShadow: primary
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: _hov ? 0.40 : 0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: widget.expand ? Center(child: row) : row,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 2  VALUE PROPOSITION ("Why Invest or Partner with Us?")
// ─────────────────────────────────────────────────────────────────────────────
class _WhyPartnerSection extends StatelessWidget {
  const _WhyPartnerSection();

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
                      _WhyPartnerHeader(),
                      SizedBox(height: 32),
                      _WhyPartnerPillars(isMobile: true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(flex: 32, child: _WhyPartnerHeader()),
                      SizedBox(width: 44),
                      Expanded(flex: 68, child: _WhyPartnerPillars(isMobile: false)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _WhyPartnerHeader extends StatelessWidget {
  const _WhyPartnerHeader();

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
              'OUR VALUE PROPOSITION',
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
          'Why Invest or\nPartner with Us?',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

class _WhyPartnerPillars extends StatelessWidget {
  const _WhyPartnerPillars({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    const pillars = [
      _ValPillar(
        icon: Icons.rocket_launch_outlined,
        title: 'High-Growth\nPortfolio',
        desc: 'Diversified and future-ready businesses.',
      ),
      _ValPillar(
        icon: Icons.layers_outlined,
        title: 'Technology-Driven\nExecution',
        desc: 'Scalable, secure and innovative platforms.',
      ),
      _ValPillar(
        icon: Icons.groups_outlined,
        title: 'Expanding\nMarket Opportunities',
        desc: 'Across India and emerging segments.',
      ),
      _ValPillar(
        icon: Icons.shield_outlined,
        title: 'Long-Term\nValue Creation',
        desc: 'Sustainable, responsible and impact-focused growth.',
      ),
    ];

    if (isMobile) {
      return Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _ValPillarWidget(p: pillars[0])),
              const SizedBox(width: 16),
              Expanded(child: _ValPillarWidget(p: pillars[1])),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _ValPillarWidget(p: pillars[2])),
              const SizedBox(width: 16),
              Expanded(child: _ValPillarWidget(p: pillars[3])),
            ],
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: pillars.asMap().entries.map((e) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: e.key < 3 ? 16 : 0),
            child: _ValPillarWidget(p: e.value),
          ),
        );
      }).toList(),
    );
  }
}

class _ValPillar {
  const _ValPillar({
    required this.icon,
    required this.title,
    required this.desc,
  });
  final IconData icon;
  final String title;
  final String desc;
}

class _ValPillarWidget extends StatelessWidget {
  const _ValPillarWidget({required this.p});
  final _ValPillar p;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(p.icon, color: AppTheme.orange, size: AppTheme.isMobile(context) ? 36 : 44),
        const SizedBox(height: 14),
        Text(
          p.title,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 15 : 18.5,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0A1628),
            height: 1.25,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          p.desc,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 13 : 15,
            color: const Color(0xFF5A6880),
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  INVESTMENT OPPORTUNITIES (8 Visual Cards Grid)
// ─────────────────────────────────────────────────────────────────────────────
class _OpportunitiesSection extends StatelessWidget {
  const _OpportunitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      color: const Color(0xFF07111F),
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 48 : 68,
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      _OpportunitiesIntro(),
                      SizedBox(height: 36),
                      _OpportunitiesGrid(),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(flex: 34, child: _OpportunitiesIntro()),
                      SizedBox(width: 48),
                      Expanded(flex: 66, child: _OpportunitiesGrid()),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _OpportunitiesIntro extends StatelessWidget {
  const _OpportunitiesIntro();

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
              'INVESTMENT OPPORTUNITIES',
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
          'Explore Our Business\nInvestment Opportunities',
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
          'Be part of a growing ecosystem of digital products and real-world '
          'businesses across high-potential sectors.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 14 : 18,
            color: const Color(0xFFBAC7D5),
            height: 1.6,
          ),
        ),

        const SizedBox(height: 28),

        // Action button
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => context.go('/contact'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View Investment Opportunities',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.white,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right_rounded, color: AppTheme.white, size: 18),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OpportunitiesGrid extends StatelessWidget {
  const _OpportunitiesGrid();

  static const _opps = [
    _OpportunityItem(
      title: 'MCK Pay',
      subtitle: 'Digital Payments &\nFinancial Ecosystem',
      icon: Icons.account_balance_wallet_outlined,
      imageAsset: _kImgMckPay,
      route: '/portfolio/mck-pay',
    ),
    _OpportunityItem(
      title: 'DTAXIFI',
      subtitle: 'Tax, Compliance &\nBusiness Services',
      icon: Icons.receipt_long_outlined,
      imageAsset: _kImgDtaxifi,
      route: '/portfolio/dtaxifi',
    ),
    _OpportunityItem(
      title: 'MAVION',
      subtitle: 'Service & Appointment\nMarketplace',
      icon: Icons.calendar_month_outlined,
      imageAsset: _kImgMavion,
      route: '/portfolio/mavion',
    ),
    _OpportunityItem(
      title: 'CLOTREE',
      subtitle: 'Fashion & Lifestyle\nCommerce',
      icon: Icons.shopping_bag_outlined,
      imageAsset: _kImgClotree,
      route: '/associated-companies/clotree',
    ),
    _OpportunityItem(
      title: 'Assured',
      subtitle: 'Real Estate Solutions\n& Property Development',
      icon: Icons.domain_outlined,
      imageAsset: _kImgAssured,
      route: '/associated-companies/assured',
    ),
    _OpportunityItem(
      title: 'Food & Restaurant',
      subtitle: 'Food Delivery, Dining\n& Restaurant Ecosystem',
      icon: Icons.restaurant_outlined,
      imageAsset: _kImgFood,
      route: '/portfolio/food-restaurant',
    ),
    _OpportunityItem(
      title: 'Agriculture Ecosystem',
      subtitle: 'Agri Supply Chain &\nDigital Farming',
      icon: Icons.eco_outlined,
      imageAsset: _kImgAgri,
      route: '/portfolio/agriculture',
    ),
    _OpportunityItem(
      title: 'EV & Mobility',
      subtitle: 'EV Rental, Battery\nRental & Swapping',
      icon: Icons.electric_bolt_outlined,
      imageAsset: _kImgEv,
      route: '/portfolio/mobility-logistics',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final int cols = w >= 600 ? 4 : (w >= 340 ? 2 : 1);
        final double spacing = 12.0;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _opps.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: cols == 1 ? 1.5 : (cols == 2 ? 0.92 : 0.86),
          ),
          itemBuilder: (ctx, i) => _OpportunityCard(item: _opps[i]),
        );
      },
    );
  }
}

class _OpportunityItem {
  const _OpportunityItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.imageAsset,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String imageAsset;
  final String route;
}

class _OpportunityCard extends StatefulWidget {
  const _OpportunityCard({required this.item});
  final _OpportunityItem item;

  @override
  State<_OpportunityCard> createState() => _OpportunityCardState();
}

class _OpportunityCardState extends State<_OpportunityCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go(widget.item.route),
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1B2E),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hov
                ? AppTheme.orange
                : const Color(0xFF1E2D45),
            width: 1.5,
          ),
          boxShadow: _hov
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.20),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    widget.item.imageAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (ctx, err, stack) => Container(
                      color: const Color(0xFF16253B),
                      child: Icon(
                        widget.item.icon,
                        color: AppTheme.orange.withValues(alpha: 0.4),
                        size: 32,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.6, 1.0],
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0F1B2E).withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Content
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Icon(widget.item.icon,
                            color: AppTheme.orange, size: 14),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            widget.item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: AppTheme.isMobile(context) ? 13.5 : 16,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.item.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: AppTheme.isMobile(context) ? 11.5 : 13.5,
                        color: const Color(0xFF90A3BF),
                        height: 1.35,
                      ),
                    ),
                  ],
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

// ─────────────────────────────────────────────────────────────────────────────
// § 4  PARTNERSHIP OPPORTUNITIES ("Collaborate for Greater Impact")
// ─────────────────────────────────────────────────────────────────────────────
class _PartnershipsSection extends StatelessWidget {
  const _PartnershipsSection({super.key});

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
                      _PartnershipHeader(),
                      SizedBox(height: 28),
                      _PartnershipCardsRow(isMobile: true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Expanded(flex: 38, child: _PartnershipHeader()),
                      SizedBox(width: 36),
                      Expanded(flex: 62, child: _PartnershipCardsRow(isMobile: false)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _PartnershipHeader extends StatelessWidget {
  const _PartnershipHeader();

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
              'PARTNERSHIP OPPORTUNITIES',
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
          'Collaborate for\nGreater Impact',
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
          'We welcome strategic partnerships across technology, market expansion, '
          'operations and ecosystem development.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 14 : 18,
            color: const Color(0xFF5A6880),
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _PartnershipCardsRow extends StatelessWidget {
  const _PartnershipCardsRow({required this.isMobile});
  final bool isMobile;

  static const _types = [
    _PartnerType(
      icon: Icons.developer_board_outlined,
      title: 'Technology\nPartnerships',
    ),
    _PartnerType(
      icon: Icons.handshake_outlined,
      title: 'Business\nAlliances',
    ),
    _PartnerType(
      icon: Icons.groups_outlined,
      title: 'Channel &\nMarket Partnerships',
    ),
    _PartnerType(
      icon: Icons.settings_outlined,
      title: 'Operations &\nService Partnerships',
    ),
    _PartnerType(
      icon: Icons.favorite_border_rounded,
      title: 'Impact &\nSocial Partnerships',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        if (isMobile) {
          final cardW = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _types
                .map((t) => _PartnerPillCard(
                      item: t,
                      width: constraints.maxWidth < 310 ? constraints.maxWidth : cardW,
                    ))
                .toList(),
          );
        }
        if (constraints.maxWidth < 720) {
          final cardW = (constraints.maxWidth - 24) / 3;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _types
                .map((t) => _PartnerPillCard(item: t, width: cardW))
                .toList(),
          );
        }

        return Row(
          children: _types.asMap().entries.map((e) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: e.key < 4 ? 12 : 0),
                child: _PartnerPillCard(item: e.value),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _PartnerType {
  const _PartnerType({required this.icon, required this.title});
  final IconData icon;
  final String title;
}

class _PartnerPillCard extends StatefulWidget {
  const _PartnerPillCard({required this.item, this.width});
  final _PartnerType item;
  final double? width;

  @override
  State<_PartnerPillCard> createState() => _PartnerPillCardState();
}

class _PartnerPillCardState extends State<_PartnerPillCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: widget.width,
        height: AppTheme.isMobile(context) ? 130 : 156,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hov
                ? AppTheme.orange
                : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: _hov
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(widget.item.icon, color: AppTheme.orange, size: AppTheme.isMobile(context) ? 30 : 38),
            const SizedBox(height: 12),
            Text(
              widget.item.title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 12.5 : 15,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0A1628),
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  INVESTMENT & PARTNERSHIP PROCESS ("A Simple and Structured Approach")
// ─────────────────────────────────────────────────────────────────────────────
class _ProcessSection extends StatelessWidget {
  const _ProcessSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFF060F1E),
      child: Stack(
        children: [
          // Background graphic spanning the full section width
          Positioned.fill(
            child: Image.asset(
              isMobile ? _kMobileProcessBg : _kProcessBg,
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF060F1E)),
            ),
          ),

          // Horizontal gradient: Solid dark navy over text (left) to atmospheric view (right)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: isMobile
                      ? const [0.0, 0.75, 1.0]
                      : const [0.0, 0.45, 0.85, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0xF9060F1E),
                          Color(0xEA060F1E),
                          Color(0x99060F1E),
                        ]
                      : const [
                          Color(0xFA060F1E),
                          Color(0xF2060F1E),
                          Color(0x99060F1E),
                          Color(0x55060F1E),
                        ],
                ),
              ),
            ),
          ),

          // Vertical gradient edges for seamless section blending
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.15, 0.85, 1.0],
                  colors: [
                    Color(0xFF060F1E),
                    Colors.transparent,
                    Colors.transparent,
                    Color(0xFF060F1E),
                  ],
                ),
              ),
            ),
          ),

          // Content body
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 48 : 68,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _ProcessHeader(),
                    SizedBox(height: isMobile ? 28 : 40),
                    _ProcessCards(isMobile: isMobile),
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

class _ProcessHeader extends StatelessWidget {
  const _ProcessHeader();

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
              'OUR INVESTMENT & PARTNERSHIP PROCESS',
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
          'A Simple and Structured Approach',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'A transparent, collaborative and focused process to evaluate '
          'opportunities and build long-term partnerships.',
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

class _ProcessCards extends StatelessWidget {
  const _ProcessCards({required this.isMobile});
  final bool isMobile;

  static const _steps = [
    _ProcessStep(
      number: '1',
      title: 'Enquire',
      desc: 'Submit your strategic interest and engagement scope.',
      icon: Icons.edit_note_outlined,
    ),
    _ProcessStep(
      number: '2',
      title: 'Discuss',
      desc: 'Explore strategic opportunities and core objectives.',
      icon: Icons.search_rounded,
    ),
    _ProcessStep(
      number: '3',
      title: 'Evaluate',
      desc: 'Assess business fit, projected impact and structure.',
      icon: Icons.bar_chart_rounded,
    ),
    _ProcessStep(
      number: '4',
      title: 'Collaborate',
      desc: 'Finalize agreements and initiate active partnership.',
      icon: Icons.handshake_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ProcessStepCard(step: _steps[0], isHighlight: false),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: AppTheme.orange,
                      size: 18,
                    ),
                  ),
                ),
                Expanded(
                  child: _ProcessStepCard(step: _steps[1], isHighlight: false),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Icon(
              Icons.arrow_downward_rounded,
              color: AppTheme.orange,
              size: 20,
            ),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ProcessStepCard(step: _steps[2], isHighlight: true),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: AppTheme.orange,
                      size: 18,
                    ),
                  ),
                ),
                Expanded(
                  child: _ProcessStepCard(step: _steps[3], isHighlight: false),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: _steps.asMap().entries.expand((e) {
          final widgets = <Widget>[
            Expanded(
              child: _ProcessStepCard(
                step: e.value,
                isHighlight: e.key == 2,
              ),
            ),
          ];
          if (e.key < _steps.length - 1) {
            widgets.add(
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Center(
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: AppTheme.orange,
                    size: 22,
                  ),
                ),
              ),
            );
          }
          return widgets;
        }).toList(),
      ),
    );
  }
}

class _ProcessStep {
  const _ProcessStep({
    required this.number,
    required this.title,
    required this.desc,
    required this.icon,
  });

  final String number;
  final String title;
  final String desc;
  final IconData icon;
}

class _ProcessStepCard extends StatefulWidget {
  const _ProcessStepCard({
    required this.step,
    this.isHighlight = false,
  });

  final _ProcessStep step;
  final bool isHighlight;

  @override
  State<_ProcessStepCard> createState() => _ProcessStepCardState();
}

class _ProcessStepCardState extends State<_ProcessStepCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final active = _hov || widget.isHighlight;

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        constraints: const BoxConstraints(minHeight: 154),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1B2E),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? AppTheme.orange : const Color(0xFF1E2D45),
            width: active ? 1.5 : 1.0,
          ),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.20),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ]
              : const [
                  BoxShadow(
                    color: Color(0x18000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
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
                Icon(widget.step.icon, color: AppTheme.orange, size: AppTheme.isMobile(context) ? 24 : 32),
                const SizedBox(height: 12),
                Text(
                  '${widget.step.number}. ${widget.step.title}',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: AppTheme.isMobile(context) ? 15 : 18.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.step.desc,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 12.5 : 15,
                color: const Color(0xFF90A3BF),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 6  CLOSING BANNER ("Let's Build Together")
// ─────────────────────────────────────────────────────────────────────────────
class _LetsBuildTogetherBanner extends StatelessWidget {
  const _LetsBuildTogetherBanner();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          // Background glowing wave
          Positioned.fill(
            child: Image.asset(
              isMobile ? _kMobileBottomCtaBg : _kBottomCtaBg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF060F1E)),
            ),
          ),

          // Navy overlay — lighter on mobile so Luminous Blue & Orange Wave Ribbons shows cleanly
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: const [0.0, 0.45, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0x9E060F1E),
                          Color(0x66060F1E),
                          Color(0x22060F1E),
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
                  vertical: isMobile ? 40 : 48,
                ),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Let\'s Build Together',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Whether you are an investor, strategic partner, technology '
                            'collaborator or ecosystem enabler, we invite you to connect with us.',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 14,
                              color: Color(0xFFBAC7D5),
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _EnquiryCtaButton(),
                        ],
                      )
                    : Row(
                        children: [
                          const Text(
                            'Let\'s Build\nTogether',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 38,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                              height: 1.15,
                            ),
                          ),
                          Container(
                            height: 54,
                            width: 1,
                            color: const Color(0xFF2C3E5A),
                            margin: const EdgeInsets.symmetric(horizontal: 32),
                          ),
                          const Expanded(
                            child: Text(
                              'Whether you are an investor, strategic partner, technology '
                              'collaborator or ecosystem enabler, we invite you to connect with us.',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 18,
                                color: Color(0xFFBAC7D5),
                                height: 1.55,
                              ),
                            ),
                          ),
                          const SizedBox(width: 24),
                          _EnquiryCtaButton(),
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

class _EnquiryCtaButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go('/contact'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
          decoration: BoxDecoration(
            color: AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.orange.withValues(alpha: 0.35),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Submit an Enquiry',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.send_rounded, color: AppTheme.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
