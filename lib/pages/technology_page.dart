import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Asset Constants ─────────────────────────────────────────────────────────
const _kHeroBg = 'assets/images/Connected Earth Global Network.webp';
const _kAiChipBg = 'assets/images/Futuristic AI Microchip on Circuit Board.webp';
const _kFintechBg = 'assets/images/Neon Contactless FinTech Smartphone.webp';
const _kBlockchainBg = 'assets/images/Glowing Blockchain Network Cubes.webp';
const _kCyberBg = 'assets/images/Neon Cybersecurity Shield and Lock.webp';
const _kQuantumBg = 'assets/images/Futuristic Quantum Computer Chamber.webp';
const _kEcosystemGlobeBg = 'assets/images/Connected Earth Global Network.webp';
const _kSkylineVisionBg = 'assets/images/India Futuristic Skyline at Sunset.webp';
const _kLightwaveCtaBg = 'assets/images/Futuristic Amber Lightwave Horizon.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// Technology & Innovation Page for MCKTECHNICA.
///
/// Designed to exactly match the official corporate reference mockup:
///   § 1  Hero Section (Technology & Innovation - Engineering Ideas Into Impact)
///   § 2  Technology Focus Areas (5 White Cards with Overlapping Icon Badges)
///   § 3  Our Technology Approach (From Insight to Innovation - 4 Circular Steps)
///   § 4  Technology Ecosystem (A Connected Ecosystem with Center 3D Digital Globe)
///   § 5  Innovation & Future Vision (Innovating Today. Transforming Tomorrow.)
///   § 6  Closing CTA (Let's Build the Future Together - Contact Us)
///   § 7  AppFooter
// ─────────────────────────────────────────────────────────────────────────────
class TechnologyPage extends StatefulWidget {
  const TechnologyPage({super.key});

  @override
  State<TechnologyPage> createState() => _TechnologyPageState();
}

class _TechnologyPageState extends State<TechnologyPage> {
  final _focusAreasKey = GlobalKey();
  final _approachKey = GlobalKey();
  final _visionKey = GlobalKey();

  void _scrollToKey(GlobalKey key) {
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
          // Pinned persistent header
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'technology'),
            ),
          ),

          // § 1 Hero Section
          SliverToBoxAdapter(
            child: _TechnologyHero(
              onExploreInnovations: () => _scrollToKey(_focusAreasKey),
            ),
          ),

          // § 2 Technology Focus Areas (5 Cards in White Section)
          SliverToBoxAdapter(
            child: _TechnologyFocusSection(key: _focusAreasKey),
          ),

          // § 3 Our Technology Approach (4-Step Process in Deep Navy)
          SliverToBoxAdapter(
            child: _TechnologyApproachSection(
              key: _approachKey,
              onLearnMore: () => _scrollToKey(_visionKey),
            ),
          ),

          // § 4 Connected Technology Ecosystem (Center Digital Globe + 6 Pills)
          const SliverToBoxAdapter(
            child: _TechnologyEcosystemSection(),
          ),

          // § 5 Innovation & Future Vision (Cityscape Skyline + Humanoid AI)
          SliverToBoxAdapter(
            child: _FutureVisionSection(key: _visionKey),
          ),

          // § 6 Closing CTA (Let's Build the Future Together)
          const SliverToBoxAdapter(
            child: _ClosingCtaSection(),
          ),

          // § 7 Footer
          const SliverToBoxAdapter(
            child: AppFooter(),
          ),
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
// § 1  HERO SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyHero extends StatelessWidget {
  const _TechnologyHero({
    required this.onExploreInnovations,
  });

  final VoidCallback onExploreInnovations;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    if (isMobile) {
      return Container(
        width: double.infinity,
        color: const Color(0xFF071426),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    _kHeroBg,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    errorBuilder: (ctx, err, stack) =>
                        Container(color: const Color(0xFF071426)),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.6, 1.0],
                        colors: [
                          Color(0x18071426),
                          Color(0x66071426),
                          Color(0xFF071426),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 4,
                    children: [
                      Container(
                        width: 24,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppTheme.orange,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const Text(
                        'TECHNOLOGY & INNOVATION',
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
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        height: 1.12,
                        letterSpacing: -0.5,
                      ),
                      children: [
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
                  const SizedBox(height: 10),
                  const Text(
                    'Engineering Ideas Into Impact.',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.white,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Leveraging cutting-edge technologies to create smarter solutions, '
                    'drive digital transformation, and build a more connected future.',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 14,
                      color: Color(0xFFC4D2E4),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _PillButton(
                    label: 'Explore Our Innovations',
                    primary: true,
                    compact: true,
                    icon: Icons.arrow_forward_ios_rounded,
                    onTap: onExploreInnovations,
                  ),
                ],
              ),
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
            // Background graphic: Digital global network
            Positioned.fill(
              child: Image.asset(
                _kHeroBg,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (ctx, err, stack) =>
                    Container(color: const Color(0xFF071426)),
              ),
            ),

            // Multi-layer dark navy overlay with orange glow accent
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [0.0, 0.42, 0.82, 1.0],
                    colors: [
                      Color(0xF9050D19),
                      Color(0xED050D19),
                      Color(0x77071324),
                      Color(0x2A071324),
                    ],
                  ),
                ),
              ),
            ),

            // Left-aligned Hero Content aligned inside maxContentWidth
            Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 64,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Orange accent dash line + text
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 10,
                            runSpacing: 4,
                            children: [
                              Container(
                                width: 26,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: AppTheme.orange,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const Text(
                                'TECHNOLOGY & INNOVATION',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.orange,
                                  letterSpacing: 1.8,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          // Main Headline: "Technology &" (white) \n "Innovation" (orange)
                          RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 52,
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                                letterSpacing: -0.5,
                              ),
                              children: [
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

                          const SizedBox(height: 14),

                          // Subtitle: "Engineering Ideas Into Impact."
                          const Text(
                            'Engineering Ideas Into Impact.',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.white,
                              letterSpacing: -0.2,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Description matching reference
                          const Text(
                            'Leveraging cutting-edge technologies to create smarter solutions, '
                            'drive digital transformation, and build a more connected future.',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 16,
                              color: Color(0xFFC4D2E4),
                              height: 1.6,
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Single CTA Button matching reference: "Explore Our Innovations >"
                          _PillButton(
                            label: 'Explore Our Innovations',
                            primary: true,
                            icon: Icons.arrow_forward_ios_rounded,
                            onTap: onExploreInnovations,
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
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 2  TECHNOLOGY FOCUS AREAS (5 Cards in White Section)
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyFocusSection extends StatelessWidget {
  const _TechnologyFocusSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    const cards = [
      _FocusCardData(
        title: 'Artificial Intelligence &\nMachine Learning',
        desc: 'Building intelligent systems that learn, adapt and innovate.',
        imagePath: _kAiChipBg,
        icon: Icons.psychology_rounded,
      ),
      _FocusCardData(
        title: 'Financial Technology\n(FinTech)',
        desc: 'Revolutionizing finance with digital-first solutions.',
        imagePath: _kFintechBg,
        icon: Icons.credit_card_rounded,
      ),
      _FocusCardData(
        title: 'Blockchain\nTechnology',
        desc: 'Building trust through decentralized innovation.',
        imagePath: _kBlockchainBg,
        icon: Icons.view_in_ar_rounded,
      ),
      _FocusCardData(
        title: 'Cybersecurity\n',
        desc: 'Protecting what matters in a connected world.',
        imagePath: _kCyberBg,
        icon: Icons.shield_outlined,
      ),
      _FocusCardData(
        title: 'Quantum\nComputing',
        desc: 'Unlocking unprecedented computing power.',
        imagePath: _kQuantumBg,
        icon: Icons.blur_on_rounded,
      ),
    ];

    return Container(
      width: double.infinity,
      color: const Color(0xFFFFFFFF),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
        vertical: isMobile ? 56 : 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Orange tag: "TECHNOLOGY FOCUS AREAS"
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  Container(
                    width: 24,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppTheme.orange,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const Text(
                    'TECHNOLOGY FOCUS AREAS',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                      letterSpacing: 1.8,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Heading: "Cutting-Edge Technologies for a Smarter Tomorrow"
              Text(
                'Cutting-Edge Technologies for a Smarter Tomorrow',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0A192F),
                  letterSpacing: -0.3,
                ),
              ),

              const SizedBox(height: 44),

              // 5 Technology Cards
              LayoutBuilder(
                builder: (ctx, constraints) {
                  // Desktop (width >= 1050): 5 cards in a single row
                  if (constraints.maxWidth >= 1050) {
                    final cardW = (constraints.maxWidth - (4 * 18)) / 5;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: cards
                          .map((data) => SizedBox(
                                width: cardW,
                                child: _TechFocusCard(data: data),
                              ))
                          .toList(),
                    );
                  }

                  // Tablet (width between 640 and 1050): Wrap 2 or 3 per row
                  if (constraints.maxWidth >= 640) {
                    final cardW = (constraints.maxWidth - (2 * 18)) / 3;
                    return Center(
                      child: Wrap(
                        spacing: 18,
                        runSpacing: 24,
                        alignment: WrapAlignment.center,
                        children: cards
                            .map((data) => SizedBox(
                                  width: cardW,
                                  child: _TechFocusCard(data: data),
                                ))
                            .toList(),
                      ),
                    );
                  }

                  // Mobile (< 640): Single column
                  return Column(
                    children: cards
                        .map((data) => Padding(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: _TechFocusCard(data: data),
                            ))
                        .toList(),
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

class _FocusCardData {
  const _FocusCardData({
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

class _TechFocusCard extends StatefulWidget {
  const _TechFocusCard({required this.data});
  final _FocusCardData data;

  @override
  State<_TechFocusCard> createState() => _TechFocusCardState();
}

class _TechFocusCardState extends State<_TechFocusCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered ? AppTheme.orange : const Color(0xFFE2E8F0),
            width: _hovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? AppTheme.orange.withValues(alpha: 0.16)
                  : const Color(0x0C000000),
              blurRadius: _hovered ? 20 : 10,
              offset: Offset(0, _hovered ? 8 : 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Image Header with Overlapping Icon Badge
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  // Top graphic image
                  SizedBox(
                    height: 125,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          widget.data.imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, stack) =>
                              Container(color: const Color(0xFF0F213A)),
                        ),
                        // Dark vignette gradient overlay
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0x1A081528),
                                Color(0x55081528),
                                Color(0x88081528),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Floating circular badge overlapping image bottom
                  Positioned(
                    bottom: -18,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.orange,
                          width: 1.8,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x18000000),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Icon(
                        widget.data.icon,
                        color: AppTheme.orange,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              // Content body
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 26, 14, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title: 2 lines fixed height
                    SizedBox(
                      height: 42,
                      child: Text(
                        widget.data.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: _hovered
                              ? AppTheme.orange
                              : const Color(0xFF0F172A),
                          height: 1.25,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Description: 3 lines fixed height
                    SizedBox(
                      height: 52,
                      child: Text(
                        widget.data.desc,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          color: Color(0xFF64748B),
                          height: 1.45,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Orange circle arrow button matching reference
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: _hovered
                            ? AppTheme.orangeLight
                            : AppTheme.orange,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.orange
                                .withValues(alpha: _hovered ? 0.45 : 0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: AppTheme.white,
                          size: 15,
                        ),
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
// § 3  OUR TECHNOLOGY APPROACH (4-Step Process in Deep Navy)
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyApproachSection extends StatelessWidget {
  const _TechnologyApproachSection({
    super.key,
    required this.onLearnMore,
  });

  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFF071224),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
        vertical: isMobile ? 56 : 76,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: LayoutBuilder(
            builder: (ctx, constraints) {
              if (constraints.maxWidth < 1080) {
                // Stacked on tablet/mobile
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLeftContent(isMobile),
                    const SizedBox(height: 40),
                    _buildStepRow(
                      isMobile: true,
                      availableWidth: constraints.maxWidth,
                    ),
                  ],
                );
              }

              // Desktop: 2-Column Split
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 340,
                    child: _buildLeftContent(isMobile),
                  ),
                  const SizedBox(width: 36),
                  Expanded(
                    child: _buildStepRow(isMobile: false),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLeftContent(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Orange dash + "OUR TECHNOLOGY APPROACH"
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            Container(
              width: 24,
              height: 3,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Text(
              'OUR TECHNOLOGY APPROACH',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.6,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Heading: "From Insight to Innovation"
        Text(
          'From Insight to Innovation',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 26 : 34,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.18,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 12),

        // Subtitle: "Our structured approach ensures we turn technology opportunities into scalable, impactful solutions."
        const Text(
          'Our structured approach ensures we turn technology opportunities into scalable, impactful solutions.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14.5,
            color: Color(0xFF9FB1C8),
            height: 1.55,
          ),
        ),

        const SizedBox(height: 24),

        // Button: "Learn More >"
        _PillButton(
          label: 'Learn More',
          primary: true,
          icon: Icons.arrow_forward_ios_rounded,
          onTap: onLearnMore,
        ),
      ],
    );
  }

  Widget _buildStepRow({required bool isMobile, double? availableWidth}) {
    const steps = [
      _ApproachStepData(
        number: '1',
        title: 'Research &\nDiscover',
        desc: 'Identify emerging opportunities and market needs.',
        icon: Icons.explore_outlined,
      ),
      _ApproachStepData(
        number: '2',
        title: 'Design &\nEngineer',
        desc: 'Craft innovative solutions with purpose.',
        icon: Icons.lightbulb_outline_rounded,
      ),
      _ApproachStepData(
        number: '3',
        title: 'Develop &\nIntegrate',
        desc: 'Build and deploy robust technologies.',
        icon: Icons.code_rounded,
      ),
      _ApproachStepData(
        number: '4',
        title: 'Innovate &\nImprove',
        desc: 'Continuously enhance for greater impact.',
        icon: Icons.trending_up_rounded,
      ),
    ];

    if (isMobile) {
      final width = availableWidth ?? 400.0;
      if (width >= 580) {
        // 2x2 grid on tablet
        final cardW = (width - 24) / 2;
        return Wrap(
          spacing: 24,
          runSpacing: 28,
          children: steps
              .map((s) => SizedBox(
                    width: cardW,
                    child: _ApproachStepNode(data: s),
                  ))
              .toList(),
        );
      }
      return Column(
        children: steps
            .map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: _ApproachStepNode(data: s),
                ))
            .toList(),
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _ApproachStepNode(data: steps[0])),
          const _StepArrowConnector(),
          Expanded(child: _ApproachStepNode(data: steps[1])),
          const _StepArrowConnector(),
          Expanded(child: _ApproachStepNode(data: steps[2])),
          const _StepArrowConnector(),
          Expanded(child: _ApproachStepNode(data: steps[3])),
        ],
      ),
    );
  }
}

class _ApproachStepData {
  const _ApproachStepData({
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

class _ApproachStepNode extends StatefulWidget {
  const _ApproachStepNode({required this.data});
  final _ApproachStepData data;

  @override
  State<_ApproachStepNode> createState() => _ApproachStepNodeState();
}

class _ApproachStepNodeState extends State<_ApproachStepNode> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circular step icon container with orange glowing border
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: _hovered ? const Color(0xFF142845) : const Color(0xFF0C1D36),
              shape: BoxShape.circle,
              border: Border.all(
                color: _hovered ? AppTheme.orangeLight : AppTheme.orange,
                width: 2.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.orange
                      .withValues(alpha: _hovered ? 0.45 : 0.22),
                  blurRadius: _hovered ? 14 : 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(
              widget.data.icon,
              color: AppTheme.orange,
              size: 26,
            ),
          ),

          const SizedBox(height: 14),

          // Title: "1. Research & Discover"
          Text(
            '${widget.data.number}. ${widget.data.title}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.white,
              height: 1.25,
            ),
          ),

          const SizedBox(height: 6),

          // Subtitle
          Text(
            widget.data.desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 11.5,
              color: Color(0xFF8FA3BD),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepArrowConnector extends StatelessWidget {
  const _StepArrowConnector();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 62,
      alignment: Alignment.center,
      child: const Icon(
        Icons.arrow_forward_rounded,
        color: Color(0xFF5B6F8A),
        size: 20,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 4  TECHNOLOGY ECOSYSTEM (Center Digital Globe + 6 Pills in Light Section)
// ─────────────────────────────────────────────────────────────────────────────
class _TechnologyEcosystemSection extends StatelessWidget {
  const _TechnologyEcosystemSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
        vertical: isMobile ? 56 : 76,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Orange dash + "TECHNOLOGY ECOSYSTEM"
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  Container(
                    width: 24,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppTheme.orange,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const Text(
                    'TECHNOLOGY ECOSYSTEM',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                      letterSpacing: 1.8,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Heading: "A Connected Ecosystem for Greater Possibilities"
              Text(
                'A Connected Ecosystem for Greater Possibilities',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0A192F),
                  letterSpacing: -0.3,
                ),
              ),

              const SizedBox(height: 10),

              // Subtitle
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Text(
                  'Our technologies work together to create integrated, intelligent and scalable digital solutions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 13.5 : 15,
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // Connected Globe Graphic with 6 Technology Pills
              LayoutBuilder(
                builder: (ctx, constraints) {
                  if (constraints.maxWidth < 840) {
                    // Mobile & compact tablet: vertical stacked layout
                    return Column(
                      children: [
                        // Left 3 pills
                        _buildPillColumn([
                          const _EcosystemPillData('AI & Machine Learning', Icons.psychology_rounded),
                          const _EcosystemPillData('Cloud Computing', Icons.cloud_queue_rounded),
                          const _EcosystemPillData('Data Analytics', Icons.bar_chart_rounded),
                        ]),
                        const SizedBox(height: 28),

                        // Center globe
                        _buildCenterGlobe(size: 220),
                        const SizedBox(height: 28),

                        // Right 3 pills
                        _buildPillColumn([
                          const _EcosystemPillData('IoT & Edge Computing', Icons.sensors_rounded),
                          const _EcosystemPillData('Blockchain', Icons.view_in_ar_rounded),
                          const _EcosystemPillData('Cybersecurity', Icons.security_rounded),
                        ]),
                      ],
                    );
                  }

                  // Desktop: 3-column layout (Left Pills | Globe | Right Pills)
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Left 3 Pills
                      SizedBox(
                        width: 250,
                        child: _buildPillColumn([
                          const _EcosystemPillData('AI & Machine Learning', Icons.psychology_rounded),
                          const _EcosystemPillData('Cloud Computing', Icons.cloud_queue_rounded),
                          const _EcosystemPillData('Data Analytics', Icons.bar_chart_rounded),
                        ]),
                      ),

                      // Center Globe with Orbiting Rings
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 36),
                        child: _buildCenterGlobe(size: 280),
                      ),

                      // Right 3 Pills
                      SizedBox(
                        width: 250,
                        child: _buildPillColumn([
                          const _EcosystemPillData('IoT & Edge Computing', Icons.sensors_rounded),
                          const _EcosystemPillData('Blockchain', Icons.view_in_ar_rounded),
                          const _EcosystemPillData('Cybersecurity', Icons.security_rounded),
                        ]),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPillColumn(List<_EcosystemPillData> items) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: items
          .map((data) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: _EcosystemPill(data: data),
              ))
          .toList(),
    );
  }

  Widget _buildCenterGlobe({required double size}) {
    return SizedBox(
      width: size + 40,
      height: size + 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer decorative glowing orbital rings
          CustomPaint(
            size: Size(size + 40, size + 40),
            painter: _OrbitalRingPainter(),
          ),

          // Central 3D Digital Blue Earth Globe
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0284C7).withValues(alpha: 0.35),
                  blurRadius: 36,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                _kEcosystemGlobeBg,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) => Container(
                  color: const Color(0xFF0A2540),
                  child: const Center(
                    child: Icon(
                      Icons.public_rounded,
                      color: Color(0xFF38BDF8),
                      size: 80,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrbitalRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    final paint1 = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final paint2 = Paint()
      ..color = AppTheme.orange.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Draw elliptical orbital rings around globe
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-math.pi / 6);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: radius * 2.2, height: radius * 0.95),
      paint1,
    );
    canvas.rotate(math.pi / 3);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: radius * 2.1, height: radius * 0.90),
      paint2,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EcosystemPillData {
  const _EcosystemPillData(this.label, this.icon);
  final String label;
  final IconData icon;
}

class _EcosystemPill extends StatefulWidget {
  const _EcosystemPill({required this.data});
  final _EcosystemPillData data;

  @override
  State<_EcosystemPill> createState() => _EcosystemPillState();
}

class _EcosystemPillState extends State<_EcosystemPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF0C1B30),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: _hovered ? AppTheme.orange : const Color(0xFF1E3352),
            width: _hovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? AppTheme.orange.withValues(alpha: 0.22)
                  : const Color(0x2A000000),
              blurRadius: _hovered ? 14 : 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon container
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _hovered ? AppTheme.orange : const Color(0xFF162A45),
                shape: BoxShape.circle,
              ),
              child: Icon(
                widget.data.icon,
                color: _hovered ? AppTheme.white : AppTheme.orange,
                size: 17,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              widget.data.label,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.white,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § 5  INNOVATION & FUTURE VISION (Cityscape Skyline + Humanoid AI)
// ─────────────────────────────────────────────────────────────────────────────
class _FutureVisionSection extends StatelessWidget {
  const _FutureVisionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isMobile ? 480.0 : 540.0,
      ),
      color: const Color(0xFF050D19),
      child: Stack(
        children: [
          // Background Futuristic Skyline Graphic - anchored to right & bottom
          Positioned.fill(
            child: Image.asset(
              _kSkylineVisionBg,
              fit: BoxFit.cover,
              alignment: Alignment.bottomRight,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: const Color(0xFF071224)),
            ),
          ),

          // Soft horizontal fade: text area clear, right graphic visible
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: isMobile
                      ? const [0.0, 0.70, 1.0]
                      : const [0.0, 0.40, 0.85, 1.0],
                  colors: isMobile
                      ? const [
                          Color(0xF2060F1E),
                          Color(0xCC060F1E),
                          Color(0x66060F1E),
                        ]
                    : const [
                        Color(0xF5060F1E),
                        Color(0xD9060F1E),
                        Color(0x55060F1E),
                        Colors.transparent,
                      ],
                ),
              ),
            ),
          ),

          // Gentle bottom transition blending directly into CTA amber glow without solid black bar
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  stops: [0.0, 0.35, 1.0],
                  colors: [
                    Color(0x55050D19),
                    Color(0x22050D19),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Content body
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 56 : 76,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left: Core Vision Copy
                    Expanded(
                      flex: 6,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 580),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Orange dash + "INNOVATION & FUTURE VISION"
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 10,
                              runSpacing: 4,
                              children: [
                                Container(
                                  width: 24,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: AppTheme.orange,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                const Text(
                                  'INNOVATION & FUTURE VISION',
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

                            const SizedBox(height: 16),

                            // Title: "Innovating Today.\nTransforming Tomorrow."
                            Text(
                              'Innovating Today.\nTransforming Tomorrow.',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: isMobile ? 28 : 40,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.white,
                                height: 1.15,
                                letterSpacing: -0.4,
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Description
                            const Text(
                              'We are committed to advancing research, exploring emerging technologies, '
                              'and shaping a future where innovation drives a more connected, sustainable and intelligent world.',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 15,
                                color: Color(0xFFBAC7D5),
                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 28),

                            // Button: "Discover Our Vision >"
                            _PillButton(
                              label: 'Discover Our Vision',
                              primary: true,
                              icon: Icons.arrow_forward_ios_rounded,
                              onTap: () => context.go('/about'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Right: Floating holographic smart badges (desktop/tablet only)
                    if (!isMobile) ...[
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 5,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _VisionFloatingBadge(
                                icon: Icons.eco_outlined,
                                label: 'Green Energy & Sustainability',
                                tag: 'AI OPTIMIZED',
                                color: const Color(0xFF10B981),
                              ),
                              const SizedBox(height: 14),
                              _VisionFloatingBadge(
                                icon: Icons.precision_manufacturing_outlined,
                                label: 'Autonomous Systems & Robotics',
                                tag: 'NEXT-GEN',
                                color: const Color(0xFF38BDF8),
                              ),
                              const SizedBox(height: 14),
                              _VisionFloatingBadge(
                                icon: Icons.hub_outlined,
                                label: 'Intelligent Connected Cities',
                                tag: 'INFRASTRUCTURE',
                                color: AppTheme.orange,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class _VisionFloatingBadge extends StatelessWidget {
  const _VisionFloatingBadge({
    required this.icon,
    required this.label,
    required this.tag,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String tag;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 310),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xCC09182E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tag,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white,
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

// ─────────────────────────────────────────────────────────────────────────────
// § 6  CLOSING CTA (Let's Build the Future Together)
// ─────────────────────────────────────────────────────────────────────────────
class _ClosingCtaSection extends StatelessWidget {
  const _ClosingCtaSection();

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < AppTheme.tabletBreakpoint;

    return Container(
      width: double.infinity,
      color: const Color(0xFF050D19),
      child: Stack(
        children: [
          // Amber wave texture spanning the entire CTA section
          Positioned.fill(
            child: Opacity(
              opacity: 0.60,
              child: Image.asset(
                _kLightwaveCtaBg,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (ctx, err, stack) => const SizedBox.shrink(),
              ),
            ),
          ),

          // Subtle top gradient blending smoothly with the Section 5 skyline
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.5, 1.0],
                  colors: [
                    Color(0x33050D19),
                    Colors.transparent,
                    Color(0x22050D19),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 56,
              vertical: isMobile ? 48 : 56,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Let's Build the Future Together.",
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.white,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Partner with MCKTECHNICA to turn innovative ideas into reality.',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 14,
                              color: Color(0xFFBAC7D5),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _PillButton(
                            label: 'Contact Us',
                            primary: true,
                            icon: Icons.arrow_forward_ios_rounded,
                            onTap: () => context.go('/contact'),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  "Let's Build the Future Together.",
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.white,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Partner with MCKTECHNICA to turn innovative ideas into reality.',
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 15,
                                    color: Color(0xFFBAC7D5),
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 32),
                          _PillButton(
                            label: 'Contact Us',
                            primary: true,
                            icon: Icons.arrow_forward_ios_rounded,
                            onTap: () => context.go('/contact'),
                          ),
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

// ─────────────────────────────────────────────────────────────────────────────
// Reusable Pill Button Widget
// ─────────────────────────────────────────────────────────────────────────────
class _PillButton extends StatefulWidget {
  const _PillButton({
    required this.label,
    required this.onTap,
    this.primary = true,
    this.compact = false,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
  final bool compact;
  final IconData? icon;

  @override
  State<_PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<_PillButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.primary;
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
            horizontal: compact ? 18 : 24,
            vertical: compact ? 10 : 13,
          ),
          decoration: BoxDecoration(
            color: primary
                ? (_hovered ? AppTheme.orangeLight : AppTheme.orange)
                : (_hovered
                    ? const Color(0xFF16253B)
                    : const Color(0x990A1628)),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: primary
                  ? Colors.transparent
                  : (_hovered ? AppTheme.orange : const Color(0xFF4A5D78)),
              width: 1.5,
            ),
            boxShadow: primary
                ? [
                    BoxShadow(
                      color: AppTheme.orange
                          .withValues(alpha: _hovered ? 0.40 : 0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: compact ? 13 : 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              if (widget.icon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.icon,
                  color: AppTheme.white,
                  size: compact ? 13 : 14,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
