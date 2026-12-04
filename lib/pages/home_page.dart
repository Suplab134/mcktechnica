import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/hero_section.dart';
import '../widgets/capability_strip.dart';
import '../widgets/about_section.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/associated_companies.dart';
import '../widgets/technology_section.dart';
import '../widgets/statistics_section.dart';
import '../widgets/investment_section.dart';
import '../widgets/app_footer.dart';
import '../theme/app_theme.dart';

/// Main homepage — assembles all section widgets in order inside a
/// [CustomScrollView]. The [AppHeader] is pinned via [SliverPersistentHeader]
/// so it stays fixed while the page scrolls.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    const criticalAssets = [
      'assets/logos/mcktechnica_logo_4k.webp',
      'assets/images/Neon Ribbon Skyline at Night.webp',
      'assets/images/Modern Office at Sunset.webp',
      'assets/images/Neon Earth Horizon with Orbital Arcs.webp',
      'assets/images/Clotree.webp',
      'assets/images/Assured.webp',
    ];
    for (final path in criticalAssets) {
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.navyDark,
      body: CustomScrollView(
        slivers: [
          // ── Pinned navigation header ──────────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(child: const AppHeader()),
          ),

          // ── Homepage sections in order ────────────────────────────────
          const SliverToBoxAdapter(child: HeroSection()),
          const SliverToBoxAdapter(child: CapabilityStrip()),
          const SliverToBoxAdapter(child: AboutSection()),
          const SliverToBoxAdapter(child: PortfolioSection()),
          const SliverToBoxAdapter(child: AssociatedCompanies()),
          const SliverToBoxAdapter(child: TechnologySection()),
          const SliverToBoxAdapter(child: StatisticsSection()),
          const SliverToBoxAdapter(child: InvestmentSection()),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

/// Delegate that wraps a fixed-height widget for [SliverPersistentHeader].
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
