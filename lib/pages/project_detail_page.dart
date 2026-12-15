import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Project Data Model & Registry
// ─────────────────────────────────────────────────────────────────────────────
class ProjectPillar {
  const ProjectPillar({
    required this.title,
    required this.desc,
    required this.icon,
  });

  final String title;
  final String desc;
  final IconData icon;
}

class ProjectProfile {
  const ProjectProfile({
    required this.slug,
    required this.title,
    required this.category,
    required this.status,
    required this.statusColor,
    required this.tagline,
    required this.overview,
    required this.purpose,
    required this.image,
    this.heroImage,
    this.mobileHeroImage,
    required this.icon,
    required this.pillars,
    required this.disclosureNotice,
    this.externalUrl,
    required this.techStack,
    required this.relatedSlugs,
  });

  final String slug;
  final String title;
  final String category;
  final String status;
  final Color statusColor;
  final String tagline;
  final String overview;
  final String purpose;
  final String image;
  final String? heroImage;
  final String? mobileHeroImage;
  final IconData icon;
  final List<ProjectPillar> pillars;
  final String disclosureNotice;
  final String? externalUrl;
  final List<String> techStack;
  final List<String> relatedSlugs;
}

const Map<String, ProjectProfile> kProjectRegistry = {
  'mck-pay': ProjectProfile(
    slug: 'mck-pay',
    title: 'MCK Pay',
    category: 'Financial Technology (FinTech)',
    status: 'Under Development',
    statusColor: Color(0xFF1A56DB),
    tagline: 'Digital Payment Platform & Unified Financial Infrastructure',
    image: 'assets/images/MCK Pay Product Visual.webp',
    heroImage: 'assets/images/Futuristic Mobile Payment Cityscape.webp',
    mobileHeroImage: 'assets/images/Futuristic Mobile Payment Cityscape (1).webp',
    icon: Icons.payment_outlined,
    overview:
        'MCK Pay is a proprietary digital financial technology initiative engineered to deliver seamless transaction experiences, scalable payment infrastructure, and modern business financial connectivity. Built with a focus on high-throughput performance, security, and developer-first integration, MCK Pay aims to bridge emerging digital economies with enterprise-grade payment rails.',
    purpose:
        'Addressing fragmentation in enterprise payment collection, high transaction reconciliation overheads, and the growing demand for frictionless digital wallet and financial API ecosystems.',
    pillars: [
      ProjectPillar(
        title: 'Unified Payment Architecture',
        desc: 'Engineered to support multi-channel transactions across web, mobile, and contactless touchpoints.',
        icon: Icons.account_tree_outlined,
      ),
      ProjectPillar(
        title: 'Enterprise Security & Integrity',
        desc: 'Zero-trust architecture with end-to-end encryption, fraud mitigation, and strict ledger immutability.',
        icon: Icons.security_rounded,
      ),
      ProjectPillar(
        title: 'Scalable Financial APIs',
        desc: 'Modular microservice infrastructure facilitating rapid, developer-friendly integration for commercial partners.',
        icon: Icons.code_rounded,
      ),
      ProjectPillar(
        title: 'Automated Reconciliation',
        desc: 'Streamlined settlement reporting, real-time balance tracking, and verifiable operational transparency.',
        icon: Icons.receipt_long_outlined,
      ),
    ],
    techStack: ['FinTech Architecture', 'Cloud Microservices', 'High-Throughput APIs', 'Cryptographic Security', 'Automated Ledgers'],
    disclosureNotice:
        'MCK Pay is actively under engineering and development. In compliance with financial services regulations, specific payment processing capabilities, merchant agreements, and regulatory clearances will be communicated upon verified operational launch. No public token, cryptocurrency, or speculative financial products are offered.',
    relatedSlugs: ['dtaxifi', 'mavion', 'travel-tourism'],
  ),

  'mavion': ProjectProfile(
    slug: 'mavion',
    title: 'MAVION',
    category: 'Enterprise Technology & Service Marketplace',
    status: 'Under Development',
    statusColor: Color(0xFF1A56DB),
    tagline: 'Intelligent Service Coordination & Appointment Marketplace',
    image: 'assets/images/MAVION Product Visual.webp',
    heroImage: 'assets/images/Connected Home Services Team.webp',
    mobileHeroImage: 'assets/images/Connected Services, Smiling Team.webp',
    icon: Icons.rocket_launch_outlined,
    overview:
        'MAVION is an enterprise digital platform designed to optimize service delivery, intelligent scheduling, and customer-provider interactions. By leveraging cloud architecture and algorithmic dispatch, MAVION provides businesses and professionals with an automated ecosystem for appointment booking, workflow orchestration, and service execution.',
    purpose:
        'Eliminating manual scheduling inefficiencies, missed customer appointments, and disjointed service fulfillment through an integrated, user-friendly digital marketplace.',
    pillars: [
      ProjectPillar(
        title: 'Intelligent Scheduling Engine',
        desc: 'Real-time calendar synchronization, dynamic slot allocation, and automated multi-channel client reminders.',
        icon: Icons.calendar_month_outlined,
      ),
      ProjectPillar(
        title: 'Provider Management Dashboard',
        desc: 'Comprehensive operational telemetry, client relationship management, and integrated billing tracking.',
        icon: Icons.dashboard_customize_outlined,
      ),
      ProjectPillar(
        title: 'Consumer Discovery Portal',
        desc: 'Location-aware service exploration, transparent ratings, and instant verified booking confirmations.',
        icon: Icons.explore_outlined,
      ),
      ProjectPillar(
        title: 'Modular Enterprise API',
        desc: 'Secure enterprise hooks enabling organizations to embed booking capabilities directly into existing applications.',
        icon: Icons.integration_instructions_outlined,
      ),
    ],
    techStack: ['Cloud Native', 'Algorithmic Dispatch', 'Mobile-First UI', 'Role-Based Access', 'RESTful APIs'],
    disclosureNotice:
        'MAVION is currently under active engineering. Features, commercial tiers, and public deployment schedules remain subject to internal testing milestones and corporate approval.',
    relatedSlugs: ['mck-pay', 'dtaxifi', 'food-restaurant'],
  ),

  'dtaxifi': ProjectProfile(
    slug: 'dtaxifi',
    title: 'DTAXIFI',
    category: 'Tax, Compliance & Business Advisory',
    status: 'Under Development',
    statusColor: Color(0xFF1A56DB),
    tagline: 'Digital Taxation, Regulatory Compliance & Business Portal',
    image: 'assets/images/DTAXIFI Product Visual.webp',
    icon: Icons.receipt_long_outlined,
    externalUrl: 'https://www.dtaxifi.in',
    overview:
        'DTAXIFI is a specialized digital platform initiative focused on simplifying direct and indirect taxation, corporate regulatory compliance, GST filings, and business secretarial management. Developed to reduce compliance complexity for enterprises, startups, and individual taxpayers, DTAXIFI combines intuitive digital interfaces with automated compliance verification.',
    purpose:
        'Demystifying intricate regulatory statutory requirements, preventing costly filing deadline misses, and providing verified fiscal management tools for growing businesses.',
    pillars: [
      ProjectPillar(
        title: 'Automated GST & Tax Filings',
        desc: 'Structured workflows for accurate data validation, return preparation, and computerized reconciliation.',
        icon: Icons.calculate_outlined,
      ),
      ProjectPillar(
        title: 'Corporate Compliance Calendar',
        desc: 'Proactive tracking of statutory ROC filings, annual returns, and audit documentation milestones.',
        icon: Icons.event_available_outlined,
      ),
      ProjectPillar(
        title: 'Dedicated Expert Advisory',
        desc: 'Bridging technology automation with certified chartered accountants and professional tax specialists.',
        icon: Icons.support_agent_outlined,
      ),
      ProjectPillar(
        title: 'Document Vault & Audit Trail',
        desc: 'Bank-grade encrypted storage for historical financial records, invoices, and compliance certificates.',
        icon: Icons.folder_shared_outlined,
      ),
    ],
    techStack: ['Tax Automation Engine', 'Data Encryption AES-256', 'Document Processing', 'Auditable Ledgers'],
    disclosureNotice:
        'DTAXIFI is in progressive deployment. Online filing services and software modules are being released in phased rollouts. Direct access to www.dtaxifi.in reflects currently approved live platform features.',
    relatedSlugs: ['mck-pay', 'mavion', 'mobility-logistics'],
  ),

  'travel-tourism': ProjectProfile(
    slug: 'travel-tourism',
    title: 'Travel & Tourism Ecosystem',
    category: 'Hospitality & Regional Tourism Technology',
    status: 'Under Development',
    statusColor: Color(0xFF1A56DB),
    tagline: 'Connected Regional Tourism & Experiential Discovery Platform',
    image: 'assets/images/Lone Hiker at Sunrise Over Misty Mountains.webp',
    heroImage: 'assets/images/Sunset Mountains and River Valley (1).webp',
    mobileHeroImage: 'assets/images/Sunset River Valley Wanderer.webp',
    icon: Icons.travel_explore_outlined,
    overview:
        'The Travel & Tourism Ecosystem is a regional and national tourism infrastructure initiative designed to digitally empower tour operators, boutique homestays, transport providers, and travelers. By unifying itinerary planning, local artisan discovery, and transparent booking, the platform elevates emerging travel destinations while preserving sustainable tourism practices.',
    purpose:
        'Connecting underserved regional travel economies to global tourists while eliminating predatory aggregator commissions and fragmented information silos.',
    pillars: [
      ProjectPillar(
        title: 'Curated Destination Discovery',
        desc: 'Hyper-local storytelling, hidden trails, verified local guide registries, and cultural showcase tours.',
        icon: Icons.map_outlined,
      ),
      ProjectPillar(
        title: 'Direct Host & Homestay Booking',
        desc: 'Transparent, low-overhead reservation rails for regional hospitality providers and eco-resorts.',
        icon: Icons.hotel_outlined,
      ),
      ProjectPillar(
        title: 'Integrated Travel Logistics',
        desc: 'Combined transport coordination, itinerary management, and localized weather/safety advisories.',
        icon: Icons.commute_outlined,
      ),
      ProjectPillar(
        title: 'Sustainable Cultural Commerce',
        desc: 'Direct market access for local craftspeople, cultural artisans, and regional culinary hosts.',
        icon: Icons.shopping_bag_outlined,
      ),
    ],
    techStack: ['Geo-Spatial Mapping', 'Real-Time Inventory', 'Payment Rails', 'Multi-Lingual Mobile UI'],
    disclosureNotice:
        'The Travel & Tourism Ecosystem is actively being developed. Regional coverage, vendor onboarding, and booking integrations are published strictly in accordance with verified commercial agreements.',
    relatedSlugs: ['mck-pay', 'food-restaurant', 'ngo-ecosystem'],
  ),

  'ngo-ecosystem': ProjectProfile(
    slug: 'ngo-ecosystem',
    title: 'NGO Digital Ecosystem',
    category: 'Social Impact & Non-Profit Governance',
    status: 'Under Development',
    statusColor: Color(0xFF1A56DB),
    tagline: 'Transparent Governance, Donor Engagement & Impact Telemetry',
    image: 'assets/images/Nurturing a Greener Future.webp',
    heroImage: 'assets/images/Community Outreach Under the Iconic Arc.webp',
    mobileHeroImage: 'assets/images/Community Outreach in Action.webp',
    icon: Icons.volunteer_activism_outlined,
    overview:
        'The NGO Digital Ecosystem is a purpose-engineered technology platform designed to transform non-profit accountability, donor transparency, and field project execution. By introducing immutable reporting, verifiable milestone tracking, and streamlined donation disbursement, the platform restores donor trust and maximizes ground-level impact.',
    purpose:
        'Overcoming donor skepticism, high administrative friction, and the lack of auditable impact metrics across philanthropic and social organizations.',
    pillars: [
      ProjectPillar(
        title: 'Milestone-Based Grant Tracking',
        desc: 'Auditable proof-of-work documentation required before funding or donation tranches are disbursed.',
        icon: Icons.verified_outlined,
      ),
      ProjectPillar(
        title: 'Donor Telemetry & Live Reports',
        desc: 'Interactive telemetry displaying how individual contributions directly transform target communities.',
        icon: Icons.insights_outlined,
      ),
      ProjectPillar(
        title: 'Volunteer & Field Coordination',
        desc: 'Centralized logistics and communication management for ground volunteers and disaster relief teams.',
        icon: Icons.groups_outlined,
      ),
      ProjectPillar(
        title: 'Statutory Compliance Support',
        desc: 'Automated 80G/12A compliance reporting, receipt generation, and financial auditing tools for non-profits.',
        icon: Icons.gavel_outlined,
      ),
    ],
    techStack: ['Verifiable Audit Ledgers', 'Impact Analytics', 'Secure Donation Gateway', 'Field Mobile Portal'],
    disclosureNotice:
        'The NGO Digital Ecosystem is under active development. Strict data privacy safeguards are maintained; no beneficiary identity records or unauthorized partner listings are exposed publicly.',
    relatedSlugs: ['travel-tourism', 'agriculture', 'dtaxifi'],
  ),

  'nevilo': ProjectProfile(
    slug: 'nevilo',
    title: 'NEVILO',
    category: 'Consumer Tech & Intelligent Digital Services',
    status: 'Upcoming Initiative',
    statusColor: Color(0xFF7C3AED),
    tagline: 'Next-Generation Digital Consumer Experience & Smart Utility',
    image: 'assets/images/Futuristic Nevilo Neon Tech Logo.webp',
    heroImage: 'assets/images/Neon Orbital Brain Profile.webp',
    mobileHeroImage: 'assets/images/Neon Neural Network Portrait.webp',
    icon: Icons.electric_bolt_outlined,
    overview:
        'NEVILO represents an approved upcoming consumer technology venture planned within the MCKTECHNICA digital portfolio. Positioned at the intersection of everyday convenience and smart digital utility, NEVILO explores innovative ways to simplify modern lifestyles through mobile-first technology and connected services.',
    purpose:
        'Creating cohesive digital touchpoints for modern urban consumers through intelligent automation and personalized service delivery.',
    pillars: [
      ProjectPillar(
        title: 'Mobile-First Architecture',
        desc: 'High-responsiveness, minimalist interface tailored for frictionless daily consumer engagement.',
        icon: Icons.smartphone_outlined,
      ),
      ProjectPillar(
        title: 'Predictive Smart Utilities',
        desc: 'Context-aware technology designed to anticipate user preferences and automate routine actions.',
        icon: Icons.auto_awesome_outlined,
      ),
      ProjectPillar(
        title: 'Secure Data Isolation',
        desc: 'Strict adherence to user data minimization, privacy compliance, and consent-driven personalized features.',
        icon: Icons.lock_outline_rounded,
      ),
      ProjectPillar(
        title: 'Ecosystem Cross-Connectivity',
        desc: 'Native synergy with MCKTECHNICA’s broader FinTech, mobility, and commerce networks.',
        icon: Icons.hub_outlined,
      ),
    ],
    techStack: ['Flutter / Native Frameworks', 'Predictive ML', 'Edge Computing', 'Encrypted Cloud Storage'],
    disclosureNotice:
        'NEVILO is an approved upcoming initiative planned for a future development phase. Full product specifications will be released upon project commencement.',
    relatedSlugs: ['mavion', 'mck-pay', 'food-restaurant'],
  ),

  'food-restaurant': ProjectProfile(
    slug: 'food-restaurant',
    title: 'Food & Restaurant Ecosystem',
    category: 'Food & Beverage Technology',
    status: 'Upcoming Initiative',
    statusColor: Color(0xFF7C3AED),
    tagline: 'Integrated Digital Dining, Kitchen Operations & Supply Chain Rails',
    image: 'assets/images/Amberlit Cityscape Dining Room.webp',
    icon: Icons.restaurant_outlined,
    overview:
        'An approved upcoming digital initiative aimed at transforming food service operations, dining discovery, and kitchen inventory management. Designed to provide independent restaurants and culinary enterprises with enterprise-grade technology without prohibitive aggregator fees.',
    purpose:
        'Empowering independent food businesses with direct customer relationships, fair operational economics, and intelligent food inventory tracking.',
    pillars: [
      ProjectPillar(
        title: 'Direct Digital Ordering',
        desc: 'Contactless dine-in QR ordering, takeaway scheduling, and commission-free delivery options.',
        icon: Icons.touch_app_outlined,
      ),
      ProjectPillar(
        title: 'Intelligent Kitchen Management',
        desc: 'Point-of-Sale integration, real-time ticket routing, and waste reduction telemetry.',
        icon: Icons.kitchen_outlined,
      ),
      ProjectPillar(
        title: 'Farm-to-Kitchen Sourcing',
        desc: 'Supply chain connectivity linking restaurants directly with agricultural producers for fresh wholesale sourcing.',
        icon: Icons.local_shipping_outlined,
      ),
      ProjectPillar(
        title: 'Loyalty & Patron Insights',
        desc: 'Customer retention tools that allow restaurants to build authentic, recurring guest loyalty.',
        icon: Icons.loyalty_outlined,
      ),
    ],
    techStack: ['Kitchen Display Systems', 'Direct Delivery Routing', 'Inventory Automation', 'POS Integration'],
    disclosureNotice:
        'This ecosystem is an approved upcoming initiative. Commercial availability, partner onboarding, and restaurant network rollout will be announced in subsequent phases.',
    relatedSlugs: ['agriculture', 'mobility-logistics', 'mavion'],
  ),

  'mobility-logistics': ProjectProfile(
    slug: 'mobility-logistics',
    title: 'Mobility & Logistics Ecosystem',
    category: 'Transportation, Telematics & Green Mobility',
    status: 'Upcoming Initiative',
    statusColor: Color(0xFF7C3AED),
    tagline: 'Smart Fleet Telematics, EV Swapping Infrastructure & Logistics',
    image: 'assets/images/Futuristic Truck at Golden Highway Dawn.webp',
    heroImage: 'assets/images/Sunset City Roadway with Modern Vehicles.webp',
    mobileHeroImage: 'assets/images/Sunset City Traffic Glow.webp',
    icon: Icons.local_shipping_outlined,
    overview:
        'An approved future-phase initiative targeting the transformation of commercial transportation and sustainable urban logistics. The platform explores connected fleet management, electric vehicle (EV) battery rental/swapping operations, and route optimization algorithms.',
    purpose:
        'Lowering commercial freight costs, accelerating clean EV fleet adoption, and improving delivery visibility across regional transit corridors.',
    pillars: [
      ProjectPillar(
        title: 'Fleet Telematics & Diagnostics',
        desc: 'Real-time vehicle tracking, fuel efficiency analysis, driver behavior scoring, and predictive maintenance.',
        icon: Icons.speed_outlined,
      ),
      ProjectPillar(
        title: 'EV Battery Swapping Network',
        desc: 'Digital management rails for battery charging stations, reservation, and real-time battery health monitoring.',
        icon: Icons.battery_charging_full_outlined,
      ),
      ProjectPillar(
        title: 'Dynamic Route Optimization',
        desc: 'Machine-learning algorithms that minimize transit delays, fuel burn, and cargo idle times.',
        icon: Icons.alt_route_outlined,
      ),
      ProjectPillar(
        title: 'Driver Welfare & Transparency',
        desc: 'Transparent compensation tracking, automated safety metrics, and verified trip coordination.',
        icon: Icons.shield_outlined,
      ),
    ],
    techStack: ['IoT Telematics', 'Battery Management Systems (BMS)', 'Route Optimization AI', 'Fleet ERP'],
    disclosureNotice:
        'This initiative is approved for future phase development. No operational fleet or commercial transit licenses are currently claimed or active.',
    relatedSlugs: ['food-restaurant', 'agriculture', 'dtaxifi'],
  ),

  'agriculture': ProjectProfile(
    slug: 'agriculture',
    title: 'Agriculture Digital Ecosystem',
    category: 'AgriTech & Rural Supply Chain Rails',
    status: 'Upcoming Initiative',
    statusColor: Color(0xFF7C3AED),
    tagline: 'Digital Farming Intelligence, Post-Harvest Logistics & Fair Trade',
    image: 'assets/images/Golden Sunrise Over Crop Rows.webp',
    icon: Icons.agriculture_outlined,
    overview:
        'An approved upcoming technology platform engineered to empower agricultural producers, rural aggregators, and food processors. By combining climate telemetry, crop advisory, and direct farm-to-market trade channels, the initiative aims to enhance farm yields and income security.',
    purpose:
        'Bridging the gap between remote farming communities and wholesale buyers while reducing post-harvest wastage through intelligent logistics.',
    pillars: [
      ProjectPillar(
        title: 'Smart Crop & Climate Advisory',
        desc: 'Soil intelligence, satellite weather forecasting, and pest mitigation guidance delivered directly to growers.',
        icon: Icons.wb_sunny_outlined,
      ),
      ProjectPillar(
        title: 'Transparent Produce Marketplace',
        desc: 'Fair-value digital marketplace connecting farmers directly with certified institutional buyers.',
        icon: Icons.storefront_outlined,
      ),
      ProjectPillar(
        title: 'Cold-Chain & Warehouse Tracking',
        desc: 'IoT monitoring for produce freshness and humidity levels during storage and inter-state transit.',
        icon: Icons.warehouse_outlined,
      ),
    ProjectPillar(
        title: 'Rural Financial Inclusion',
        desc: 'Working capital assessment tools based on verified harvest output and historical yield data.',
        icon: Icons.account_balance_outlined,
      ),
    ],
    techStack: ['Agri-IoT Sensors', 'Satellite Imagery Telemetry', 'Supply Chain Traceability', 'Low-Bandwidth Mobile UI'],
    disclosureNotice:
        'The Agriculture Digital Ecosystem is an approved future initiative. Field deployment, farmer association partnerships, and platform features will be announced upon project rollout.',
    relatedSlugs: ['food-restaurant', 'mobility-logistics', 'ngo-ecosystem'],
  ),
};

// ─────────────────────────────────────────────────────────────────────────────
// Project Detail Page
// ─────────────────────────────────────────────────────────────────────────────
class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final profile = kProjectRegistry[slug] ?? kProjectRegistry['mck-pay']!;

    return Scaffold(
      backgroundColor: const Color(0xFF060F1E),
      body: CustomScrollView(
        slivers: [
          const SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: AppHeader(activePage: 'portfolio'),
            ),
          ),
          SliverToBoxAdapter(child: _ProjectHero(profile: profile)),
          SliverToBoxAdapter(child: _ProjectOverview(profile: profile)),
          SliverToBoxAdapter(child: _ProjectPillars(profile: profile)),
          SliverToBoxAdapter(child: _ProjectDisclosureSection(profile: profile)),
          SliverToBoxAdapter(child: _RelatedProjectsSection(currentSlug: profile.slug)),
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
class _ProjectHero extends StatelessWidget {
  const _ProjectHero({required this.profile});

  final ProjectProfile profile;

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
                profile.mobileHeroImage ?? profile.heroImage ?? profile.image,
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
              child: _buildHeroCopy(isMobile: true),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 480.0,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background visual
          Image.asset(
            profile.heroImage ?? profile.image,
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            errorBuilder: (ctx, err, stack) =>
                Container(color: const Color(0xFF071426)),
          ),

          // Left-to-right scrim for crisp left-aligned text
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

          // Hero Content aligned to left
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 56,
              vertical: 56,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 660),
                    child: _buildHeroCopy(isMobile: false),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCopy({required bool isMobile}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

                    // Eyebrow + Badges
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
                              profile.category.toUpperCase(),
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
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: profile.statusColor.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: profile.statusColor.withValues(alpha: 0.5),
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
                                  color: profile.statusColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                profile.status,
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: isMobile ? 11.5 : 13,
                                  fontWeight: FontWeight.w700,
                                  color: profile.statusColor,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Title
                    Text(
                      profile.title,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 32 : 54,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.white,
                        letterSpacing: -0.5,
                        height: 1.1,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Tagline
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 740),
                      child: Text(
                        profile.tagline,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: isMobile ? 15.5 : 19,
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
// § 2  OVERVIEW & PURPOSE
// ─────────────────────────────────────────────────────────────────────────────
class _ProjectOverview extends StatelessWidget {
  const _ProjectOverview({required this.profile});

  final ProjectProfile profile;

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
                    _buildMetaCard(context),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 62, child: _buildOverviewText()),
                    const SizedBox(width: 48),
                    Expanded(flex: 38, child: _buildMetaCard(context)),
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
              'EXECUTIVE OVERVIEW',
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
          'Engineering Purposeful Solutions',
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
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              border: Border(
                left: BorderSide(color: AppTheme.orange, width: 3.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Problem Statement & Strategic Value',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0A1628),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  profile.purpose,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15.5,
                    color: Color(0xFF5A6880),
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetaCard(BuildContext context) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Project Metadata',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0A1628),
            ),
          ),
          const SizedBox(height: 18),
          _metaRow('Sector', profile.category),
          _divider(),
          _metaRow('Current Status', profile.status, statusColor: profile.statusColor),
          _divider(),
          _metaRow('Governance', 'MCKTECHNICA Portfolio'),
          if (profile.externalUrl != null) ...[
            _divider(),
            _metaRow('Official Link', profile.externalUrl!),
          ],
          const SizedBox(height: 20),
          const Text(
            'Technology Focus',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4A5568),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: profile.techStack
                .map(
                  (tech) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
                    ),
                    child: Text(
                      tech,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0A1628),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _metaRow(String label, String value, {Color? statusColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                color: Color(0xFF5A6880),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: statusColor ?? const Color(0xFF0A1628),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        height: 1,
        color: const Color(0xFFE2E8F0),
        margin: const EdgeInsets.symmetric(vertical: 4),
      );
}

// ─────────────────────────────────────────────────────────────────────────────
// § 3  CORE STRATEGIC PILLARS
// ─────────────────────────────────────────────────────────────────────────────
class _ProjectPillars extends StatelessWidget {
  const _ProjectPillars({required this.profile});

  final ProjectProfile profile;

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
                    'CORE ARCHITECTURE & CAPABILITIES',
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
                'Key Functional Pillars',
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
                    for (int i = 0; i < profile.pillars.length; i += 2) {
                      rows.add(
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _PillarCard(
                                  pillar: profile.pillars[i],
                                  flexibleHeight: true,
                                  compact: true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: i + 1 < profile.pillars.length
                                    ? _PillarCard(
                                        pillar: profile.pillars[i + 1],
                                        flexibleHeight: true,
                                        compact: true,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      );
                      if (i + 2 < profile.pillars.length) {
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
                    for (int i = 0; i < profile.pillars.length; i += 2) {
                      rows.add(
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _PillarCard(
                                    pillar: profile.pillars[i],
                                    flexibleHeight: true),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: i + 1 < profile.pillars.length
                                    ? _PillarCard(
                                        pillar: profile.pillars[i + 1],
                                        flexibleHeight: true)
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      );
                      if (i + 2 < profile.pillars.length) {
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
                      children: profile.pillars.asMap().entries.map((e) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: e.key < profile.pillars.length - 1 ? 16 : 0,
                            ),
                            child: _PillarCard(
                              pillar: e.value,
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

class _PillarCard extends StatefulWidget {
  const _PillarCard({
    required this.pillar,
    this.flexibleHeight = false,
    this.compact = false,
  });
  final ProjectPillar pillar;
  final bool flexibleHeight;
  final bool compact;

  @override
  State<_PillarCard> createState() => _PillarCardState();
}

class _PillarCardState extends State<_PillarCard> {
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
                widget.pillar.icon,
                color: AppTheme.orange,
                size: widget.compact ? 18 : 22,
              ),
            ),
            SizedBox(height: widget.compact ? 10 : 16),
            Text(
              widget.pillar.title,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: widget.compact ? 13.5 : (widget.flexibleHeight ? 15.5 : 18),
                fontWeight: FontWeight.w700,
                color: AppTheme.white,
                height: 1.25,
              ),
            ),
            SizedBox(height: widget.compact ? 6 : 10),
            if (widget.flexibleHeight)
              Text(
                widget.pillar.desc,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 11.5 : 13.5,
                  color: const Color(0xFF8FA0B8),
                  height: widget.compact ? 1.45 : 1.55,
                ),
              )
            else
              Expanded(
                child: Text(
                  widget.pillar.desc,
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
// § 4  DISCLOSURE & REGULATORY NOTICE
// ─────────────────────────────────────────────────────────────────────────────
class _ProjectDisclosureSection extends StatelessWidget {
  const _ProjectDisclosureSection({required this.profile});

  final ProjectProfile profile;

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
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  color: AppTheme.orange,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Corporate Disclosure & Safe Harbor Notice',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0A1628),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        profile.disclosureNotice,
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
// § 5  RELATED PROJECTS
// ─────────────────────────────────────────────────────────────────────────────
class _RelatedProjectsSection extends StatelessWidget {
  const _RelatedProjectsSection({required this.currentSlug});

  final String currentSlug;

  @override
  Widget build(BuildContext context) {
    final current = kProjectRegistry[currentSlug] ?? kProjectRegistry['mck-pay']!;
    final relatedList = current.relatedSlugs
        .map((s) => kProjectRegistry[s])
        .whereType<ProjectProfile>()
        .toList();
    for (final entry in kProjectRegistry.entries) {
      if (relatedList.length >= 4) break;
      if (entry.key != current.slug &&
          !relatedList.any((p) => p.slug == entry.key)) {
        relatedList.add(entry.value);
      }
    }

    if (relatedList.isEmpty) return const SizedBox.shrink();

    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      color: const Color(0xFF060F1E),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Explore Other Initiatives',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 22 : 32,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.white,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context.go('/portfolio'),
                    icon: Text(
                      'View All Portfolio',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 13 : 15,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.orange,
                      ),
                    ),
                    label: const Icon(Icons.arrow_forward_rounded, color: AppTheme.orange, size: 16),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              isMobile
                  ? LayoutBuilder(
                      builder: (ctx, constraints) {
                        final cardW = (constraints.maxWidth - 12) / 2;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: relatedList
                              .map((p) => SizedBox(
                                    width: cardW,
                                    height: 218,
                                    child: _RelatedCard(profile: p),
                                  ))
                              .toList(),
                        );
                      },
                    )
                  : IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: relatedList
                            .asMap()
                            .entries
                            .map(
                              (e) => Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: e.key < relatedList.length - 1 ? 16 : 0,
                                  ),
                                  child: _RelatedCard(profile: e.value),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RelatedCard extends StatefulWidget {
  const _RelatedCard({required this.profile});
  final ProjectProfile profile;

  @override
  State<_RelatedCard> createState() => _RelatedCardState();
}

class _RelatedCardState extends State<_RelatedCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => context.go('/portfolio/${widget.profile.slug}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          decoration: BoxDecoration(
            color: const Color(0xFF0F1B2E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hov ? AppTheme.orange : const Color(0xFF1E2D45),
              width: 1.5,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 110,
                width: double.infinity,
                child: Image.asset(
                  widget.profile.image,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => Container(color: const Color(0xFF142236)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.profile.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.profile.category,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11,
                        color: AppTheme.orange,
                        fontWeight: FontWeight.w600,
                      ),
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

// ─────────────────────────────────────────────────────────────────────────────
// § 6  CLOSING CTA
// ─────────────────────────────────────────────────────────────────────────────
class _ClosingCta extends StatelessWidget {
  const _ClosingCta({required this.profile});

  final ProjectProfile profile;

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
                            'Interested in ${profile.title}?',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Explore strategic partnership, enterprise collaboration or investment discussions with MCKTECHNICA.',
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
                                  'Interested in ${profile.title}?',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Explore strategic partnership, enterprise collaboration or investment discussions with MCKTECHNICA.',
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
        onTap: () => context.go('/contact'),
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
            children: const [
              Text(
                'Discuss This Initiative',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward_ios_rounded, color: AppTheme.white, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
