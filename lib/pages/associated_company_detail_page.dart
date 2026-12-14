import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Associated Company Data Model & Registry
// ─────────────────────────────────────────────────────────────────────────────
class CompanyCapability {
  const CompanyCapability({
    required this.title,
    required this.desc,
    required this.icon,
  });

  final String title;
  final String desc;
  final IconData icon;
}

class AssociatedCompanyProfile {
  const AssociatedCompanyProfile({
    required this.key,
    required this.brandName,
    required this.fullName,
    required this.tradingAs,
    required this.sector,
    required this.badge,
    required this.badgeColor,
    required this.tagline,
    required this.logoAsset,
    required this.heroImageAsset,
    this.mobileHeroImageAsset,
    required this.icon,
    required this.overview,
    required this.businessModelTitle,
    required this.businessModelDesc,
    required this.capabilitiesTitle,
    required this.capabilities,
    required this.digitalInfrastructure,
    required this.governanceNotice,
    this.externalUrl,
    required this.relatedCompanyKey,
  });

  final String key;
  final String brandName;
  final String fullName;
  final String? tradingAs;
  final String sector;
  final String badge;
  final Color badgeColor;
  final String tagline;
  final String logoAsset;
  final String heroImageAsset;
  final String? mobileHeroImageAsset;
  final IconData icon;
  final String overview;
  final String businessModelTitle;
  final String businessModelDesc;
  final String capabilitiesTitle;
  final List<CompanyCapability> capabilities;
  final List<String> digitalInfrastructure;
  final String governanceNotice;
  final String? externalUrl;
  final String relatedCompanyKey;
}

const Map<String, AssociatedCompanyProfile> kAssociatedCompanyRegistry = {
  'clotree': AssociatedCompanyProfile(
    key: 'clotree',
    brandName: 'CLOTREE',
    fullName: 'CLOTREE PRIVATE LIMITED',
    tradingAs: null,
    sector: 'Fashion & Lifestyle Retail',
    badge: 'Under Development',
    badgeColor: Color(0xFF1A56DB),
    tagline: 'PREMIUM FASHION. TIMELESS YOU.',
    logoAsset: 'assets/images/Clotree.webp',
    heroImageAsset: 'assets/images/Smiling Woman in a Cream Saree.webp',
    mobileHeroImageAsset: 'assets/images/Graceful Saree Portrait with Warm Bokeh.webp',
    icon: Icons.checkroom_outlined,
    overview:
        'CLOTREE Private Limited is an independent associated commercial retail business specializing in contemporary fashion, lifestyle apparel, and premium personal accessories. Built with a commitment to design excellence, customer trust, and seamless digital commerce, CLOTREE delivers carefully curated wardrobe collections tailored for the modern consumer.',
    businessModelTitle: 'Single-Vendor Quality-Verified Retail Model',
    businessModelDesc:
        'CLOTREE operates on a dedicated single-vendor retail structure. Rather than hosting unverified third-party sellers as an open marketplace, CLOTREE directly curates, sources, and quality-inspects every product collection before offering it to consumers. This centralized quality-assurance approach ensures authentic craftsmanship, consistent fabric standards, and dependable delivery integrity.',
    capabilitiesTitle: 'Core Brand & Operational Pillars',
    capabilities: [
      CompanyCapability(
        title: 'Curated Fashion Collections',
        desc: 'Seasonally updated collections spanning urban wear, formal attire, everyday casuals, and lifestyle essentials.',
        icon: Icons.auto_awesome_mosaic_outlined,
      ),
      CompanyCapability(
        title: 'End-to-End Quality Inspection',
        desc: 'Rigorous multi-stage fabric testing, stitching verification, and packaging standards before customer fulfillment.',
        icon: Icons.verified_outlined,
      ),
      CompanyCapability(
        title: 'Customer-Centric Fulfillment',
        desc: 'Hassle-free digital ordering, rapid dispatch tracking, easy returns, and responsive customer support.',
        icon: Icons.local_shipping_outlined,
      ),
      CompanyCapability(
        title: 'Affiliate Executive Network',
        desc: 'A structured partner network enabling approved fashion ambassadors and affiliates to collaborate directly with CLOTREE.',
        icon: Icons.groups_outlined,
      ),
    ],
    digitalInfrastructure: [
      'Customer Mobile App (iOS / Android)',
      'Responsive E-Commerce Web Store',
      'Centralized Inventory ERP & Dispatch Engine',
      'Affiliate Executive Telemetry Dashboard',
      'Automated Order & Logistics Gateway',
    ],
    governanceNotice:
        'CLOTREE Private Limited is an independent associated corporate entity incorporated under applicable company law. It operates under its own board of directors, management team, and commercial direction. In compliance with corporate transparency guidelines, CLOTREE is an associated ecosystem business under common promoter leadership and is not an MCKTECHNICA subsidiary.',
    externalUrl: null,
    relatedCompanyKey: 'assured',
  ),

  'assured': AssociatedCompanyProfile(
    key: 'assured',
    brandName: 'Assured',
    fullName: 'ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED',
    tradingAs: 'Trading as Assured / Assured Properties',
    sector: 'Real Estate & Property Development',
    badge: 'Operating Business',
    badgeColor: Color(0xFF1E7E34),
    tagline: 'Building Trust, Delivering Excellence in Real Estate',
    logoAsset: 'assets/images/Assured.webp',
    heroImageAsset: 'assets/images/Sunlit Modern Residential Boulevard.webp',
    icon: Icons.home_work_outlined,
    overview:
        'ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED (operating under the brand Assured / Assured Properties) is a real estate enterprise engaged in property development, commercial and residential land aggregation, project execution, and specialized property advisory services. With an emphasis on legal title purity, sustainable urban planning, and client-centric integrity, Assured develops enduring real estate assets.',
    businessModelTitle: 'Integrated Real Estate Development & Digital Advisory',
    businessModelDesc:
        'Assured combines conventional real estate expertise—such as strategic land acquisition, residential plot layout development, and architectural construction—with digital innovation. The company is actively building an intelligent real estate marketplace platform designed to provide transparent property listings, title-verified transactions, and institutional advisory services.',
    capabilitiesTitle: 'Core Real Estate Practices',
    capabilities: [
      CompanyCapability(
        title: 'Residential Plotted Developments',
        desc: 'Carefully planned gated communities, clear-title residential plots, and modern amenities across growing transit corridors.',
        icon: Icons.domain_outlined,
      ),
      CompanyCapability(
        title: 'Commercial & Mixed-Use Projects',
        desc: 'Strategic commercial retail spaces, corporate office layouts, and mixed-use properties designed for high rental yields.',
        icon: Icons.location_city_outlined,
      ),
      CompanyCapability(
        title: 'Land Aggregation & Investment',
        desc: 'Structured land acquisition, legal due diligence, title clearance, and strategic investment guidance for institutional buyers.',
        icon: Icons.landscape_outlined,
      ),
      CompanyCapability(
        title: 'Property Valuation & Consultancy',
        desc: 'Comprehensive market valuation, property management, architectural liaison, and transaction legal documentation.',
        icon: Icons.account_balance_outlined,
      ),
    ],
    digitalInfrastructure: [
      'Digital Real Estate Marketplace (Under Development)',
      'Verified Property Listing Engine',
      'Legal Title Due Diligence Telemetry',
      'Site Visit & Customer Relationship CRM',
      'Investor Portfolio Management Dashboard',
    ],
    governanceNotice:
        'ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED is a distinct, independently incorporated legal entity. While collaborating strategically with MCKTECHNICA on technology initiatives and digital marketplace infrastructure, it maintains separate corporate ownership, executive governance, and legal identity. It is not an MCKTECHNICA subsidiary.',
    externalUrl: null,
    relatedCompanyKey: 'clotree',
  ),
};

// ─────────────────────────────────────────────────────────────────────────────
// Associated Company Detail Page
// ─────────────────────────────────────────────────────────────────────────────
class AssociatedCompanyDetailPage extends StatelessWidget {
  const AssociatedCompanyDetailPage({
    super.key,
    required this.companyKey,
  });

  final String companyKey;

  @override
  Widget build(BuildContext context) {
    final profile = kAssociatedCompanyRegistry[companyKey] ??
        kAssociatedCompanyRegistry['clotree']!;

    return Scaffold(
      backgroundColor: const Color(0xFF060F1E),
      body: CustomScrollView(
        slivers: [
          const SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: AppHeader(activePage: 'associated'),
            ),
          ),
          SliverToBoxAdapter(child: _CompanyHero(profile: profile)),
          SliverToBoxAdapter(child: _CompanyOverview(profile: profile)),
          SliverToBoxAdapter(child: _CompanyCapabilities(profile: profile)),
          SliverToBoxAdapter(child: _DigitalInfrastructureSection(profile: profile)),
          SliverToBoxAdapter(child: _CompanyGovernanceSection(profile: profile)),
          SliverToBoxAdapter(child: _RelatedCompanySection(currentKey: profile.key)),
          SliverToBoxAdapter(child: _ClosingCta(profile: profile)),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

// ─── Pinned Header Delegate ──────────────────────────────────────────────────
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
class _CompanyHero extends StatelessWidget {
  const _CompanyHero({required this.profile});

  final AssociatedCompanyProfile profile;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.mobileBreakpoint;
    final isTablet = screenW >= AppTheme.mobileBreakpoint && screenW < AppTheme.tabletBreakpoint;

    if (isMobile) {
      final mobileMinH = (screenW * 1.15).clamp(400.0, 480.0).toDouble();
      return SizedBox(
        width: double.infinity,
        child: Stack(
          fit: StackFit.loose,
          children: [
            Positioned.fill(
              child: Image.asset(
                profile.mobileHeroImageAsset ?? profile.heroImageAsset,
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
                      Color(0xBB060F1E),
                      Color(0x66060F1E),
                      Color(0x11060F1E),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              constraints: BoxConstraints(minHeight: mobileMinH),
              alignment: Alignment.topLeft,
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 32),
              child: _buildHeroContent(context, isMobile: true),
            ),
          ],
        ),
      );
    }

    final heroHeight = 500.0;

    return SizedBox(
      width: double.infinity,
      height: heroHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background visual
          Image.asset(
            profile.heroImageAsset,
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            errorBuilder: (ctx, err, stack) =>
                Container(color: const Color(0xFF071426)),
          ),

          // Left-to-right scrim so left-aligned hero text stays crisp
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: [0.0, 0.42, 0.72, 1.0],
                colors: [
                  Color(0xCC060F1E),
                  Color(0x99060F1E),
                  Color(0x22060F1E),
                  Color(0x00060F1E),
                ],
              ),
            ),
          ),

          // Content aligned to left inside maxContentWidth
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 56,
              vertical: 48,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 660),
                    child: _buildHeroContent(context, isMobile: false),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroContent(BuildContext context, {required bool isMobile}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
                    // Eyebrow + Sector Badge
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 8,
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
                            const SizedBox(width: 8),
                            Text(
                              profile.sector.toUpperCase(),
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: isMobile ? 11.5 : 14.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.orange,
                                letterSpacing: 1.6,
                              ),
                            ),
                          ],
                        ),

                        // Status Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: profile.badgeColor.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: profile.badgeColor.withValues(alpha: 0.5),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: profile.badgeColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                profile.badge,
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: isMobile ? 11 : 13,
                                  fontWeight: FontWeight.w700,
                                  color: profile.badgeColor,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Brand Title
                    Text(
                      profile.fullName,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 26 : 50,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.white,
                        letterSpacing: -0.4,
                        height: 1.15,
                      ),
                    ),

                    if (profile.tradingAs != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        profile.tradingAs!,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: isMobile ? 14 : 17.5,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFBAC7D5),
                        ),
                      ),
                    ],

                    const SizedBox(height: 12),

                    // Tagline
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 740),
                      child: Text(
                        profile.tagline,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: isMobile ? 15 : 19,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFBAC7D5),
                          height: 1.55,
                        ),
                      ),
                    ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 2  OVERVIEW & BUSINESS MODEL
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyOverview extends StatelessWidget {
  const _CompanyOverview({required this.profile});

  final AssociatedCompanyProfile profile;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: isMobile ? 48 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOverviewText(),
                    const SizedBox(height: 36),
                    _buildBrandCard(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 62, child: _buildOverviewText()),
                    const SizedBox(width: 48),
                    Expanded(flex: 38, child: _buildBrandCard()),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildOverviewText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 20, height: 3, color: AppTheme.orange),
            const SizedBox(width: 8),
            const Text(
              'COMPANY INTRODUCTION',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.6,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Strategic Business Overview',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 38,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0A1628),
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profile.overview,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 18,
            color: Color(0xFF4A5568),
            height: 1.65,
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: const Border(
              left: BorderSide(color: AppTheme.orange, width: 3.5),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.businessModelTitle,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0A1628),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                profile.businessModelDesc,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  color: Color(0xFF5A6880),
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBrandCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.orange.withValues(alpha: 0.32),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 200,
            height: 200,
            child: Image.asset(
              profile.logoAsset,
              fit: BoxFit.contain,
              errorBuilder: (ctx, err, stack) => Icon(
                profile.icon,
                size: 80,
                color: AppTheme.orange,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            profile.brandName,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0A1628),
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            profile.sector,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.orange,
            ),
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEDF2F7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Relationship: Independent Associated Entity',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4A5568),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  CAPABILITIES SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyCapabilities extends StatelessWidget {
  const _CompanyCapabilities({required this.profile});

  final AssociatedCompanyProfile profile;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < 700;
    final isTablet = screenW >= 700 && screenW < 1100;

    return Container(
      color: const Color(0xFF060F1E),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: isMobile ? 48 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 20, height: 3, color: AppTheme.orange),
                  const SizedBox(width: 8),
                  Text(
                    profile.capabilitiesTitle.toUpperCase(),
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: isMobile ? 11.5 : 14.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.orange,
                      letterSpacing: 1.6,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Commercial Capabilities & Services',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 26 : 38,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.white,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 32),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (isMobile) {
                    final rows = <Widget>[];
                    for (int i = 0; i < profile.capabilities.length; i += 2) {
                      rows.add(
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _CapabilityCard(
                                  cap: profile.capabilities[i],
                                  flexibleHeight: true,
                                  compact: true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: i + 1 < profile.capabilities.length
                                    ? _CapabilityCard(
                                        cap: profile.capabilities[i + 1],
                                        flexibleHeight: true,
                                        compact: true,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      );
                      if (i + 2 < profile.capabilities.length) {
                        rows.add(const SizedBox(height: 12));
                      }
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: rows,
                    );
                  }
                  if (isTablet) {
                    final rows = <Widget>[];
                    for (int i = 0; i < profile.capabilities.length; i += 2) {
                      rows.add(
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _CapabilityCard(
                                    cap: profile.capabilities[i],
                                    flexibleHeight: true),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: i + 1 < profile.capabilities.length
                                    ? _CapabilityCard(
                                        cap: profile.capabilities[i + 1],
                                        flexibleHeight: true)
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      );
                      if (i + 2 < profile.capabilities.length) {
                        rows.add(const SizedBox(height: 16));
                      }
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: rows,
                    );
                  }
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: profile.capabilities.asMap().entries.map((e) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: e.key < profile.capabilities.length - 1 ? 16 : 0,
                            ),
                            child: _CapabilityCard(
                              cap: e.value,
                              flexibleHeight: true,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CapabilityCard extends StatefulWidget {
  const _CapabilityCard({
    required this.cap,
    this.flexibleHeight = false,
    this.compact = false,
  });
  final CompanyCapability cap;
  final bool flexibleHeight;
  final bool compact;

  @override
  State<_CapabilityCard> createState() => _CapabilityCardState();
}

class _CapabilityCardState extends State<_CapabilityCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.all(widget.compact ? 14 : 22),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1B2D),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hov ? AppTheme.orange : const Color(0xFF1B2F49),
            width: _hov ? 1.5 : 1.0,
          ),
          boxShadow: _hov
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.16),
                    blurRadius: 18,
                    offset: const Offset(0, 4),
                  ),
                ]
              : const [
                  BoxShadow(
                    color: Color(0x18000000),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: widget.flexibleHeight ? MainAxisSize.min : MainAxisSize.max,
          children: [
            Container(
              width: widget.compact ? 36 : 44,
              height: widget.compact ? 36 : 44,
              decoration: BoxDecoration(
                color: AppTheme.orange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                widget.cap.icon,
                color: AppTheme.orange,
                size: widget.compact ? 18 : 22,
              ),
            ),
            SizedBox(height: widget.compact ? 10 : 16),
            Text(
              widget.cap.title,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: widget.compact ? 13.5 : (widget.flexibleHeight ? 15 : 18),
                fontWeight: FontWeight.w700,
                color: AppTheme.white,
                height: 1.25,
              ),
            ),
            SizedBox(height: widget.compact ? 6 : 10),
            if (widget.flexibleHeight)
              Text(
                widget.cap.desc,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 11.5 : 13,
                  color: const Color(0xFF8FA0B8),
                  height: widget.compact ? 1.45 : 1.55,
                ),
              )
            else
              Expanded(
                child: Text(
                  widget.cap.desc,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15,
                    color: Color(0xFF8FA0B8),
                    height: 1.6,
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
// § 4  DIGITAL INFRASTRUCTURE
// ─────────────────────────────────────────────────────────────────────────────
class _DigitalInfrastructureSection extends StatelessWidget {
  const _DigitalInfrastructureSection({required this.profile});

  final AssociatedCompanyProfile profile;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: isMobile ? 44 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Digital Platforms & Technological Architecture',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 22 : 34,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0A1628),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Technology infrastructure developed in collaboration with MCKTECHNICA engineering standards.',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 13.5 : 17,
                  color: const Color(0xFF4A5568),
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: profile.digitalInfrastructure.map((item) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: const Color(0xFFE2E8F0), width: 1.2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_outline_rounded,
                          color: AppTheme.orange,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          item,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: isMobile ? 13 : 15.5,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF0A1628),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  GOVERNANCE & RELATIONSHIP NOTICE
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyGovernanceSection extends StatelessWidget {
  const _CompanyGovernanceSection({required this.profile});

  final AssociatedCompanyProfile profile;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: 36,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.policy_outlined,
                  color: AppTheme.orange,
                  size: 26,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Corporate Governance & Non-Subsidiary Relationship Statement',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0A1628),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        profile.governanceNotice,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14.5,
                          color: Color(0xFF4A5568),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 6  RELATED ASSOCIATED COMPANY CROSS-LINK
// ─────────────────────────────────────────────────────────────────────────────
class _RelatedCompanySection extends StatelessWidget {
  const _RelatedCompanySection({required this.currentKey});

  final String currentKey;

  @override
  Widget build(BuildContext context) {
    final otherProfile = currentKey == 'clotree'
        ? kAssociatedCompanyRegistry['assured']!
        : kAssociatedCompanyRegistry['clotree']!;

    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      color: AppTheme.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: isMobile ? 40 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1E324F), width: 1),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    isMobile
                        ? (otherProfile.mobileHeroImageAsset ??
                            otherProfile.heroImageAsset)
                        : otherProfile.heroImageAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (ctx, err, stack) =>
                        Container(color: const Color(0xFF0D1E35)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0.0, 0.55, 1.0],
                        colors: [
                          Color(0xE0060F1E),
                          Color(0xBC060F1E),
                          Color(0x88060F1E),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Also Explore: ${otherProfile.brandName}',
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              otherProfile.overview,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 13,
                                color: Color(0xFFD6E2F0),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _crossButton(context, otherProfile),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Also Explore: ${otherProfile.fullName}',
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.white,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    otherProfile.overview,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 16,
                                      color: Color(0xFFD6E2F0),
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 32),
                            _crossButton(context, otherProfile),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _crossButton(BuildContext context, AssociatedCompanyProfile other) {
    return _CrossProfileButton(
      label: 'View ${other.brandName} Profile',
      onTap: () => context.go('/associated-companies/${other.key}'),
    );
  }
}

class _CrossProfileButton extends StatefulWidget {
  const _CrossProfileButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  State<_CrossProfileButton> createState() => _CrossProfileButtonState();
}

class _CrossProfileButtonState extends State<_CrossProfileButton> {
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
          transform: Matrix4.translationValues(0, _hov ? -1.5 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.orange.withValues(alpha: _hov ? 0.45 : 0.28),
                blurRadius: _hov ? 18 : 12,
                offset: Offset(0, _hov ? 6 : 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 7  CLOSING CTA
// ─────────────────────────────────────────────────────────────────────────────
class _ClosingCta extends StatelessWidget {
  const _ClosingCta({required this.profile});

  final AssociatedCompanyProfile profile;

  Future<void> _handleAction(BuildContext context) async {
    if (profile.externalUrl != null && profile.externalUrl!.isNotEmpty) {
      final uri = Uri.parse(profile.externalUrl!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        return;
      }
    }
    if (context.mounted) {
      context.go('/contact');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              isMobile
                  ? 'assets/images/Luminous Blue and Orange Wave Ribbons.webp'
                  : 'assets/images/Futuristic Amber Lightwave Horizon.webp',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF050D19)),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.0, 0.5, 1.0],
                  colors: [
                    Color(0xD8050D19),
                    Color(0xB8050D19),
                    Color(0x88050D19),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 56,
              vertical: isMobile ? 44 : 56,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Connect with ${profile.brandName}',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'For partnership, commercial retail inquiries or enterprise engagement, reach out to corporate communications.',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13.5,
                              color: Color(0xFFD6E2F0),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _ctaButton(context),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Connect with ${profile.brandName}',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'For partnership, commercial retail inquiries or enterprise engagement, reach out to corporate communications.',
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 18,
                                    color: Color(0xFFD6E2F0),
                                    height: 1.55,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 32),
                          _ctaButton(context),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ctaButton(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _handleAction(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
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
                'Enquire About ${profile.brandName}',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 13.5 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: AppTheme.white, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
