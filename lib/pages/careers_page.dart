import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Background image assets ──────────────────────────────────────────────────
// PRESENT — used as hero background
const _kHeroBg       = 'assets/images/Modern Teamwork with MCKTECHNICA Branding.webp';
const _kMobileHeroBg = 'assets/images/Collaborative Tech Team at Work.webp';
// PRESENT — used for culture split-panel image
const _kCultureImg   = 'assets/images/Modern Corporate Lobby with Metallic Emblem.webp';
// PRESENT — used for the closing CTA background
const _kCtaBg        = 'assets/images/Lone Hiker Over Misty Mountain Sunrise.webp';
const _kMobileCtaBg  = 'assets/images/Lone Hiker at Sunrise Over Misty Mountains.webp';

// MISSING IMAGE ASSETS — create these for the best visual result:
// 'assets/images/Careers Team Collaboration.png'
//   Recommended: diverse team collaborating in a modern office
//   Used in: hero background (replace _kHeroBg when available)
//
// 'assets/images/Career Technology.png'
//   Recommended: developer/engineer working on a laptop
//   Used in: Technology & Product department card
//
// 'assets/images/Career Marketing.png'
//   Recommended: creative/marketing team brainstorming
//   Used in: Marketing & Growth department card
//
// 'assets/images/Career Operations.png'
//   Recommended: corporate operations/strategy meeting
//   Used in: Business & Operations department card
//
// 'assets/images/Career HR.png'
//   Recommended: HR/people team
//   Used in: People & Culture department card
//
// 'assets/images/Career Finance.png'
//   Recommended: finance/legal professional setting
//   Used in: Finance, Legal & Compliance department card

// ─── Scroll keys for anchor navigation ───────────────────────────────────────
final _positionsKey = GlobalKey();
final _cultureKey   = GlobalKey();

// ─────────────────────────────────────────────────────────────────────────────
/// Careers page root
// ─────────────────────────────────────────────────────────────────────────────
class CareersPage extends StatelessWidget {
  const CareersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'careers'),
            ),
          ),
          SliverToBoxAdapter(
            child: _CareersHero(
              onViewPositions: () => _scrollTo(_positionsKey),
              onWhyWorkWithUs: () => _scrollTo(_cultureKey),
            ),
          ),
          const SliverToBoxAdapter(child: _PeopleStrength()),
          const SliverToBoxAdapter(child: _WhyJoin()),
          SliverToBoxAdapter(
            child: _WorkCulture(key: _cultureKey),
          ),
          SliverToBoxAdapter(
            child: _DepartmentCards(key: _positionsKey),
          ),
          const SliverToBoxAdapter(child: _HiringProcess()),
          const SliverToBoxAdapter(child: _CareersCTA()),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }

  static void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
  }
}

// ─── Shared SliverPersistentHeader delegate (copied pattern) ─────────────────
class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;
  @override double get minExtent => AppTheme.headerHeight;
  @override double get maxExtent => AppTheme.headerHeight;
  @override Widget build(BuildContext ctx, double shrinkOffset, bool overlaps) => child;
  @override bool shouldRebuild(covariant _HeaderDelegate old) => old.child != child;
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED HELPERS
// ─────────────────────────────────────────────────────────────────────────────

/// Orange dash + all-caps eyebrow label (matches hero_section / about_page pattern)
class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22, height: 3,
          decoration: BoxDecoration(
            color: AppTheme.orange,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 11.5 : 14.5,
            fontWeight: FontWeight.w700,
            color: AppTheme.orange,
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }
}

/// Pill-shaped solid orange button (matches investment_section / hero_section)
class _OrangeButton extends StatefulWidget {
  const _OrangeButton({
    required this.label,
    required this.onTap,
    this.fullWidth = false,
  });
  final String    label;
  final VoidCallback onTap;
  final bool      fullWidth;

  @override
  State<_OrangeButton> createState() => _OrangeButtonState();
}

class _OrangeButtonState extends State<_OrangeButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.fullWidth ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: (widget.fullWidth && isMobile) ? 10 : (isMobile ? 18 : 24),
            vertical: isMobile ? 10.5 : 13,
          ),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.40),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  )]
                : [],
          ),
          child: Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.fullWidth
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
                    fontSize: (widget.fullWidth && isMobile)
                        ? 12
                        : (isMobile ? 13.5 : 15.5),
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    letterSpacing: (widget.fullWidth && isMobile) ? 0.1 : 0.2,
                  ),
                ),
              ),
              SizedBox(width: (widget.fullWidth && isMobile) ? 5 : 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: (widget.fullWidth && isMobile) ? 13 : 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Outlined white button
class _OutlineButton extends StatefulWidget {
  const _OutlineButton({
    required this.label,
    required this.onTap,
    this.fullWidth = false,
  });
  final String    label;
  final VoidCallback onTap;
  final bool      fullWidth;

  @override
  State<_OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<_OutlineButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: widget.fullWidth ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: (widget.fullWidth && isMobile) ? 10 : (isMobile ? 18 : 24),
            vertical: isMobile ? 10.5 : 13,
          ),
          decoration: BoxDecoration(
            color: _hov
                ? AppTheme.white.withValues(alpha: 0.08)
                : const Color(0x66060F1E),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _hov ? AppTheme.white : AppTheme.white.withValues(alpha: 0.6),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.fullWidth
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
                    fontSize: (widget.fullWidth && isMobile)
                        ? 12
                        : (isMobile ? 13.5 : 15.5),
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white,
                    letterSpacing: (widget.fullWidth && isMobile) ? 0.1 : 0.2,
                  ),
                ),
              ),
              SizedBox(width: (widget.fullWidth && isMobile) ? 5 : 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: (widget.fullWidth && isMobile) ? 13 : 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § A  HERO
// ─────────────────────────────────────────────────────────────────────────────
class _CareersHero extends StatelessWidget {
  const _CareersHero({
    required this.onViewPositions,
    required this.onWhyWorkWithUs,
  });
  final VoidCallback onViewPositions;
  final VoidCallback onWhyWorkWithUs;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w        = constraints.maxWidth;
      final isMobile = w < AppTheme.mobileBreakpoint;

      if (isMobile) {
        final mobileMinH = (w * 1.15).clamp(400.0, 480.0).toDouble();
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
                      Container(color: AppTheme.navyDark),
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
                child: _HeroText(
                  isMobile: true,
                  onViewPositions: onViewPositions,
                  onWhyWorkWithUs: onWhyWorkWithUs,
                ),
              ),
            ],
          ),
        );
      }

      final height = (w * 0.40).clamp(480.0, 640.0);

      return SizedBox(
        width: double.infinity,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              _kHeroBg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: AppTheme.navyDark),
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.0, 0.38, 0.68, 1.0],
                  colors: [
                    Color(0x9E060F1E),
                    Color(0x66060F1E),
                    Color(0x1C060F1E),
                    Color(0x00060F1E),
                  ],
                ),
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 56,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: _HeroText(
                        isMobile: false,
                        onViewPositions: onViewPositions,
                        onWhyWorkWithUs: onWhyWorkWithUs,
                      ),
                    ),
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

class _HeroText extends StatelessWidget {
  const _HeroText({
    required this.isMobile,
    required this.onViewPositions,
    required this.onWhyWorkWithUs,
  });
  final bool isMobile;
  final VoidCallback onViewPositions;
  final VoidCallback onWhyWorkWithUs;

  @override
  Widget build(BuildContext context) {
    final double fs = isMobile ? 29 : 56;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('CAREERS AT MCKTECHNICA'),
        SizedBox(height: isMobile ? 12 : 18),
        Text(
          'Build. Innovate.\nCreate Real Impact.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: fs,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: isMobile ? 12 : 18),
        Text(
          'Be part of a technology-led enterprise that is building digital products, '
          'businesses and solutions for a more connected and inclusive future.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 19.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFFC4D2E4),
            height: 1.6,
          ),
        ),
        SizedBox(height: isMobile ? 22 : 32),
        if (isMobile)
          Row(
            children: [
              Expanded(
                child: _OrangeButton(
                  label: 'View Open Positions',
                  fullWidth: true,
                  onTap: onViewPositions,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _OutlineButton(
                  label: 'Why Work With Us',
                  fullWidth: true,
                  onTap: onWhyWorkWithUs,
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: 14,
            runSpacing: 10,
            children: [
              _OrangeButton(
                label: 'View Open Positions',
                fullWidth: false,
                onTap: onViewPositions,
              ),
              _OutlineButton(
                label: 'Why Work With Us',
                fullWidth: false,
                onTap: onWhyWorkWithUs,
              ),
            ],
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § B  OUR PEOPLE, OUR STRENGTH
// ─────────────────────────────────────────────────────────────────────────────
class _PeopleStrength extends StatelessWidget {
  const _PeopleStrength();

  static const _highlights = [
    _Highlight(icon: Icons.diversity_3_outlined,  label: 'Diverse Teams',       desc: 'People from different backgrounds, skills and perspectives.'),
    _Highlight(icon: Icons.gps_fixed_outlined,    label: 'Real Impact',         desc: 'Work that creates measurable change across industries.'),
    _Highlight(icon: Icons.trending_up_outlined,  label: 'Growth Opportunities', desc: 'A multi-business ecosystem with long-term career paths.'),
  ];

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
              vertical: isMobile ? 40 : 60,
            ),
            child: isMobile
                ? _PeopleStrengthMobile(highlights: _highlights)
                : _PeopleStrengthDesktop(highlights: _highlights, isTablet: isTablet),
          ),
        ),
      ),
    );
  }
}

class _PeopleStrengthDesktop extends StatelessWidget {
  const _PeopleStrengthDesktop({
    required this.highlights,
    required this.isTablet,
  });
  final List<_Highlight> highlights;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: isTablet ? 270 : 380,
          child: const _PeopleText(),
        ),
        const SizedBox(width: 48),
        Expanded(
          child: Row(
            children: highlights.asMap().entries.map((e) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: e.key < highlights.length - 1 ? 16 : 0,
                  ),
                  child: _HighlightCard(h: e.value),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _PeopleStrengthMobile extends StatelessWidget {
  const _PeopleStrengthMobile({required this.highlights});
  final List<_Highlight> highlights;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardW = (constraints.maxWidth - 12) / 2;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _PeopleText(),
            const SizedBox(height: 24),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _HighlightCard(h: highlights[0])),
                  const SizedBox(width: 12),
                  Expanded(child: _HighlightCard(h: highlights[1])),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: SizedBox(
                width: cardW,
                child: _HighlightCard(h: highlights[2]),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PeopleText extends StatelessWidget {
  const _PeopleText();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('OUR PEOPLE'),
        const SizedBox(height: 14),
        Text(
          'Build. Innovate.\nGrow. Together.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 28 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'At MCKTECHNICA, we bring together passionate people, bold ideas and real-world execution. '
          'Here, you will work on impactful products, solve meaningful problems and grow your career '
          'in a dynamic, multi-business ecosystem.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 17.5,
            color: const Color(0xFF4A5568),
            height: 1.65,
          ),
        ),
      ],
    );
  }
}

class _Highlight {
  const _Highlight({
    required this.icon,
    required this.label,
    required this.desc,
  });
  final IconData icon;
  final String   label;
  final String   desc;
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({required this.h});
  final _Highlight h;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 14 : 24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isMobile ? 44 : 54, height: isMobile ? 44 : 54,
            decoration: BoxDecoration(
              color: AppTheme.orange.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(h.icon, color: AppTheme.orange, size: isMobile ? 22 : 28),
          ),
          const SizedBox(height: 14),
          Text(
            h.label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 14.5 : 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0A1628),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            h.desc,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 12.5 : 15,
              color: const Color(0xFF5A6880),
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § C  WHY JOIN
// ─────────────────────────────────────────────────────────────────────────────

// NOTE: Benefits below are general value-proposition statements, not guaranteed
// company policies. Verify and update content with HR before publishing.
const _kBenefits = [
  _Benefit(
    icon: Icons.lightbulb_outline_rounded,
    title: 'Meaningful Work',
    desc: 'Work on products and businesses that create real-world impact.',
  ),
  _Benefit(
    icon: Icons.school_outlined,
    title: 'Learning & Growth',
    desc: 'Continuous learning, upskilling and career advancement opportunities.',
  ),
  _Benefit(
    icon: Icons.groups_outlined,
    title: 'Collaborative Culture',
    desc: 'Open, inclusive and team-oriented work environment.',
  ),
  _Benefit(
    icon: Icons.engineering_outlined,
    title: 'Innovation Freedom',
    desc: 'Explore ideas, build prototypes and turn concepts into real solutions.',
  ),
  _Benefit(
    icon: Icons.favorite_border_rounded,
    title: 'Employee Wellbeing',
    desc: 'Work-life balance, wellness support and a healthy workplace.',
  ),
  _Benefit(
    icon: Icons.timeline_rounded,
    title: 'Long-Term Opportunity',
    desc: 'Be part of a growing ecosystem with diverse career paths.',
  ),
];

class _Benefit {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.desc,
  });
  final IconData icon;
  final String   title;
  final String   desc;
}

class _WhyJoin extends StatelessWidget {
  const _WhyJoin();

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
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 40 : 60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header — Left-aligned across all screen sizes
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Eyebrow('WHY JOIN US'),
                    const SizedBox(height: 12),
                    const _WhyJoinHeading(),
                    const SizedBox(height: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: const _WhyJoinDesc(),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                // Benefits grid
                _BenefitsGrid(
                  benefits: _kBenefits,
                  isMobile: isMobile,
                  isTablet: isTablet,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WhyJoinHeading extends StatelessWidget {
  const _WhyJoinHeading();
  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Text(
      'More Than a Job —\nA Long-Term Journey.',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 28 : 40,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF0A1628),
        height: 1.2,
        letterSpacing: -0.3,
      ),
    );
  }
}

class _WhyJoinDesc extends StatelessWidget {
  const _WhyJoinDesc();
  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Text(
      'We offer a purpose-driven work environment where you can learn, '
      'innovate, collaborate and build a meaningful career.',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 14 : 18,
        color: const Color(0xFF5A6880),
        height: 1.65,
      ),
    );
  }
}

class _BenefitsGrid extends StatelessWidget {
  const _BenefitsGrid({
    required this.benefits,
    required this.isMobile,
    required this.isTablet,
  });
  final List<_Benefit> benefits;
  final bool isMobile;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        if (w >= 1050) {
          // Large desktop: 6 uniform-height cards in a single row
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: benefits.asMap().entries.map((e) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: e.key < benefits.length - 1 ? 16 : 0,
                    ),
                    child: _BenefitCard(
                      b: e.value,
                      isCompact: false,
                      stretchHeight: true,
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }

        final int cols;
        final double spacing;
        final double aspectRatio;

        if (w >= 650) {
          // Tablet / medium desktop: 3 square cards x 2 rows
          cols = 3;
          spacing = 16;
          aspectRatio = 1.05;
        } else {
          // Mobile: 2 cards x 3 rows (or 1 on very narrow screen < 340)
          cols = w < 340 ? 1 : 2;
          spacing = 12;
          aspectRatio = w < 340 ? 1.5 : 0.85;
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: benefits.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: aspectRatio,
          ),
          itemBuilder: (context, index) {
            return _BenefitCard(
              b: benefits[index],
              isCompact: cols == 2,
            );
          },
        );
      },
    );
  }
}

class _BenefitCard extends StatefulWidget {
  const _BenefitCard({
    required this.b,
    this.isCompact = false,
    this.stretchHeight = false,
  });
  final _Benefit b;
  final bool isCompact;
  final bool stretchHeight;

  @override
  State<_BenefitCard> createState() => _BenefitCardState();
}

class _BenefitCardState extends State<_BenefitCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final compact = widget.isCompact;

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.all(compact ? 14 : 22),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hov ? AppTheme.orange.withValues(alpha: 0.4) : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: _hov
              ? [BoxShadow(
                  color: AppTheme.orange.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                )]
              : [BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: widget.stretchHeight ? MainAxisSize.max : MainAxisSize.min,
          children: [
            Container(
              width: compact ? 42 : 56,
              height: compact ? 42 : 56,
              decoration: BoxDecoration(
                color: _hov
                    ? AppTheme.orange.withValues(alpha: 0.14)
                    : AppTheme.orange.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                widget.b.icon,
                color: AppTheme.orange,
                size: compact ? 22 : 30,
              ),
            ),
            SizedBox(height: compact ? 12 : 18),
            Text(
              widget.b.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: compact ? 14 : 18.5,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0A1628),
                height: 1.25,
              ),
            ),
            SizedBox(height: compact ? 6 : 8),
            Text(
              widget.b.desc,
              maxLines: compact ? 3 : 5,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: compact ? 12 : 15,
                color: const Color(0xFF5A6880),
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
// § D  WORK CULTURE  (split layout: image left | dark text right)
// ─────────────────────────────────────────────────────────────────────────────
const _kCulturePillars = [
  'People First',
  'Innovation Driven',
  'Ownership Mindset',
  'Inclusive & Respectful',
  'Purpose Led',
];

class _WorkCulture extends StatelessWidget {
  const _WorkCulture({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    if (isMobile || isTablet) return const _CultureStacked();
    return const _CultureDesktop();
  }
}

class _CultureDesktop extends StatelessWidget {
  const _CultureDesktop();

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left: image panel (45%) — stretches to match text panel height
          Expanded(
            flex: 45,
            child: Image.asset(
              _kCultureImg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (ctx, err, stack) =>
                  Container(color: AppTheme.navyMid),
            ),
          ),
          // Right: dark navy panel (55%) — drives the height
          Expanded(
            flex: 55,
            child: Container(
              color: AppTheme.navyDark,
              padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 56),
              child: const _CultureText(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CultureStacked extends StatelessWidget {
  const _CultureStacked();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Column(
      children: [
        SizedBox(
          height: 240,
          width: double.infinity,
          child: Image.asset(
            _kCultureImg,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (ctx, err, stack) =>
                Container(color: AppTheme.navyMid),
          ),
        ),
        Container(
          color: AppTheme.navyDark,
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 40,
            vertical: 36,
          ),
          child: const _CultureText(),
        ),
      ],
    );
  }
}

class _CultureText extends StatelessWidget {
  const _CultureText();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Eyebrow('OUR CULTURE'),
        const SizedBox(height: 14),
        Text(
          'A Culture of Innovation,\nOwnership and Impact.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 26 : 38,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'We believe in trust, transparency and empowerment. Our culture '
          'encourages creative thinking, accountability and a shared commitment '
          'to long-term value creation.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18,
            color: const Color(0xFF8898B2),
            height: 1.65,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _kCulturePillars
              .map((p) => _PillarChip(label: p))
              .toList(),
        ),
      ],
    );
  }
}

class _PillarChip extends StatelessWidget {
  const _PillarChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppTheme.orange.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.orange.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: AppTheme.isMobile(context) ? 12 : 14,
          fontWeight: FontWeight.w600,
          color: AppTheme.orange,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § E  DEPARTMENT CARDS / EXPLORE OPPORTUNITIES
// ─────────────────────────────────────────────────────────────────────────────

// NOTE: No open vacancies are listed here — only department categories.
// Add actual job openings by wiring this section to a backend / CMS.
const _kDepartments = [
  _Department(
    icon: Icons.computer_outlined,
    title: 'Technology & Product',
    desc: 'Software, App, Platform and AI Development.',
    image: 'assets/images/Modern Tech Workspace with Plants.webp',
  ),
  _Department(
    icon: Icons.campaign_outlined,
    title: 'Marketing & Growth',
    desc: 'Brand, Digital, Community and Partnerships.',
    image: 'assets/images/Neon Corporate Growth Pathway.webp',
  ),
  _Department(
    icon: Icons.business_center_outlined,
    title: 'Business & Operations',
    desc: 'Program, Project, Operations and Strategy.',
    image: 'assets/images/Golden King_ Strategy in Focus.webp',
  ),
  _Department(
    icon: Icons.people_outline_rounded,
    title: 'People & Culture',
    desc: 'Talent, Learning and Organisation Development.',
    image: 'assets/images/Modern Office Financial Growth Dashboard.webp',
  ),
  _Department(
    icon: Icons.account_balance_outlined,
    title: 'Finance, Legal & Compliance',
    desc: 'Finance, Accounts, Legal and Governance.',
    image: 'assets/images/Futuristic Financial Growth Dashboard.webp',
  ),
];

class _Department {
  const _Department({
    required this.icon,
    required this.title,
    required this.desc,
    this.image,
  });
  final IconData icon;
  final String   title;
  final String   desc;
  final String?  image;
}

class _DepartmentCards extends StatelessWidget {
  const _DepartmentCards({super.key});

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
              vertical: isMobile ? 40 : 60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section header — always stacked left-aligned
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Eyebrow('EXPLORE OPPORTUNITIES'),
                    SizedBox(height: 12),
                    _DeptHeading(),
                    SizedBox(height: 8),
                    _DeptSubheading(),
                  ],
                ),
                const SizedBox(height: 32),
                // Department cards
                isMobile
                    ? LayoutBuilder(
                        builder: (ctx, constraints) {
                          final cardW = (constraints.maxWidth - 12) / 2;
                          final cardH = cardW < 180 ? 222.0 : 212.0;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,
                            children: _kDepartments
                                .map((d) => SizedBox(
                                      width: cardW,
                                      height: cardH,
                                      child: _DeptCard(dept: d),
                                    ))
                                .toList(),
                          );
                        },
                      )
                    : isTablet
                        ? LayoutBuilder(
                            builder: (ctx, constraints) {
                              final cardW = (constraints.maxWidth - 16) / 2;
                              return Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children: _kDepartments
                                    .map((d) => SizedBox(
                                          width: cardW,
                                          child: _DeptCard(dept: d),
                                        ))
                                    .toList(),
                              );
                            },
                          )
                        : // Desktop single row: all 5 cards
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: _kDepartments
                                .asMap()
                                .entries
                                .map((e) => Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: e.key < _kDepartments.length - 1 ? 12 : 0,
                                        ),
                                        child: _DeptCard(dept: e.value),
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                const SizedBox(height: 20),
                // Notice
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.info_outline_rounded,
                          color: Color(0xFF5A6880), size: 18),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'We are actively building our team. '
                          'No specific vacancies are listed at this time — '
                          'submit your profile and we will reach out when a suitable opportunity arises.',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            color: Color(0xFF5A6880),
                            height: 1.5,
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
      ),
    );
  }
}

class _DeptHeading extends StatelessWidget {
  const _DeptHeading();
  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Text(
      'Explore Career\nOpportunities',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 28 : 40,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF0A1628),
        height: 1.2,
        letterSpacing: -0.3,
      ),
    );
  }
}

class _DeptSubheading extends StatelessWidget {
  const _DeptSubheading();
  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Text(
      'We are growing across multiple business functions. '
      'Find the department that matches your skills and ambitions.',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 14 : 18,
        color: const Color(0xFF5A6880),
        height: 1.65,
      ),
    );
  }
}

class _DeptCard extends StatefulWidget {
  const _DeptCard({required this.dept});
  final _Department dept;

  @override
  State<_DeptCard> createState() => _DeptCardState();
}

class _DeptCardState extends State<_DeptCard> {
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
        decoration: BoxDecoration(
          color: _hov ? AppTheme.navyDark : AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hov ? AppTheme.orange.withValues(alpha: 0.5) : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: _hov
              ? [BoxShadow(
                  color: AppTheme.orange.withValues(alpha: 0.10),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                )]
              : [BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: AppTheme.isMobile(context) ? MainAxisSize.max : MainAxisSize.min,
          children: [
            // Image — landscape ratio so cards stay compact in one row
            AspectRatio(
              aspectRatio: AppTheme.isMobile(context) ? 2.2 : 1.4,
              child: widget.dept.image != null
                  ? Image.asset(
                      widget.dept.image!,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) =>
                          _DeptIconPlaceholder(
                            icon: widget.dept.icon,
                            hov: _hov,
                          ),
                    )
                  : _DeptIconPlaceholder(icon: widget.dept.icon, hov: _hov),
            ),
            Expanded(
              flex: AppTheme.isMobile(context) ? 1 : 0,
              child: Padding(
                padding: EdgeInsets.all(AppTheme.isMobile(context) ? 9 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: AppTheme.isMobile(context)
                      ? MainAxisSize.max
                      : MainAxisSize.min,
                  children: [
                    Text(
                      widget.dept.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: AppTheme.isMobile(context) ? 12.5 : 16.5,
                        fontWeight: FontWeight.w700,
                        color: _hov ? AppTheme.white : const Color(0xFF0A1628),
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: AppTheme.isMobile(context) ? 4 : 5),
                    Text(
                      widget.dept.desc,
                      maxLines: AppTheme.isMobile(context) ? 2 : 5,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: AppTheme.isMobile(context) ? 11 : 14,
                        color: _hov ? const Color(0xFF8898B2) : const Color(0xFF5A6880),
                        height: 1.35,
                      ),
                    ),
                    if (AppTheme.isMobile(context))
                      const Spacer()
                    else
                      const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'View Opportunities',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: AppTheme.isMobile(context) ? 11.5 : 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.orange,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Icon(Icons.arrow_forward_rounded,
                            color: AppTheme.orange, size: 12),
                      ],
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

class _DeptIconPlaceholder extends StatelessWidget {
  const _DeptIconPlaceholder({required this.icon, required this.hov});
  final IconData icon;
  final bool     hov;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: hov
          ? AppTheme.orange.withValues(alpha: 0.15)
          : AppTheme.orange.withValues(alpha: 0.06),
      child: Center(
        child: Icon(icon, color: AppTheme.orange, size: 40),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § F  HIRING PROCESS
// ─────────────────────────────────────────────────────────────────────────────
const _kSteps = [
  _HiringStep(
    number: '01',
    icon: Icons.send_rounded,
    title: 'Apply',
    desc: 'Submit your application online through the careers page.',
  ),
  _HiringStep(
    number: '02',
    icon: Icons.manage_search_rounded,
    title: 'Review',
    desc: 'We review your profile and assess your suitability for the role.',
  ),
  _HiringStep(
    number: '03',
    icon: Icons.people_outline_rounded,
    title: 'Interview',
    desc: 'Role-based discussion and assessment with our team.',
  ),
  _HiringStep(
    number: '04',
    icon: Icons.verified_outlined,
    title: 'Offer',
    desc: 'Receive an offer and join the MCKTECHNICA team.',
  ),
];

class _HiringStep {
  const _HiringStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.desc,
  });
  final String   number;
  final IconData icon;
  final String   title;
  final String   desc;
}

class _HiringProcess extends StatelessWidget {
  const _HiringProcess();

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
              horizontal: isMobile ? 20 : (isTablet ? 32 : 56),
              vertical: isMobile ? 40 : 60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Eyebrow('HOW WE HIRE'),
                const SizedBox(height: 12),
                Text(
                  'A Simple and Transparent\nApplication Process.',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0A1628),
                    height: 1.2,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Text(
                    'Our structured four-stage evaluation process ensures transparency, mutual alignment, and a seamless candidate experience.',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: isMobile ? 14 : 18,
                      color: const Color(0xFF5A6880),
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                const _HiringFlow(steps: _kSteps),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HiringFlow extends StatelessWidget {
  const _HiringFlow({required this.steps});
  final List<_HiringStep> steps;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final int cols;
        const double spacing = 16.0;

        if (w >= 960) {
          cols = 4;
        } else if (w >= 340) {
          cols = 2;
        } else {
          cols = 1;
        }

        if (cols == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: steps.asMap().entries.map((e) {
              return Padding(
                padding: EdgeInsets.only(bottom: e.key < steps.length - 1 ? 14 : 0),
                child: SizedBox(
                  width: double.infinity,
                  child: _StepCard(
                    step: e.value,
                    index: e.key,
                    total: steps.length,
                  ),
                ),
              );
            }).toList(),
          );
        }

        if (cols == 4) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: steps.asMap().entries.map((e) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: e.key < steps.length - 1 ? spacing : 0,
                  ),
                  child: _StepCard(
                    step: e.value,
                    index: e.key,
                    total: steps.length,
                  ),
                ),
              );
            }).toList(),
          );
        }

        // cols == 2 (mobile & tablet 2x2)
        const double gridGap = 12.0;
        return Column(
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _StepCard(step: steps[0], index: 0, total: 4)),
                  const SizedBox(width: gridGap),
                  Expanded(child: _StepCard(step: steps[1], index: 1, total: 4)),
                ],
              ),
            ),
            const SizedBox(height: gridGap),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _StepCard(step: steps[2], index: 2, total: 4)),
                  const SizedBox(width: gridGap),
                  Expanded(child: _StepCard(step: steps[3], index: 3, total: 4)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StepCard extends StatefulWidget {
  const _StepCard({
    required this.step,
    required this.index,
    required this.total,
  });

  final _HiringStep step;
  final int index;
  final int total;

  @override
  State<_StepCard> createState() => _StepCardState();
}

class _StepCardState extends State<_StepCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final isLast = widget.index == widget.total - 1;

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hov ? -4 : 0, 0),
        padding: const EdgeInsets.all(22),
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
                    color: AppTheme.orange.withValues(alpha: 0.10),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Row: Step Badge on Left, Modern Icon on Right
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Step Pill Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _hov
                        ? AppTheme.orange.withValues(alpha: 0.14)
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _hov
                          ? AppTheme.orange.withValues(alpha: 0.3)
                          : const Color(0xFFE2E8F0),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    'STEP ${widget.step.number}',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: AppTheme.isMobile(context) ? 11 : 12.5,
                      fontWeight: FontWeight.w800,
                      color: _hov ? AppTheme.orange : const Color(0xFF475569),
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                // Icon Container
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: AppTheme.isMobile(context) ? 44 : 54,
                  height: AppTheme.isMobile(context) ? 44 : 54,
                  decoration: BoxDecoration(
                    color: _hov
                        ? AppTheme.orange
                        : AppTheme.orange.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.step.icon,
                    color: _hov ? AppTheme.white : AppTheme.orange,
                    size: AppTheme.isMobile(context) ? 20 : 28,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Step Title
            Text(
              widget.step.title,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0A1628),
                letterSpacing: -0.2,
              ),
            ),

            const SizedBox(height: 8),

            // Step Description
            Text(
              widget.step.desc,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 13 : 15,
                color: const Color(0xFF5A6880),
                height: 1.55,
              ),
            ),

            const SizedBox(height: 20),

            // Subtle divider
            Container(
              height: 1,
              color: const Color(0xFFF1F5F9),
            ),

            const SizedBox(height: 14),

            // Bottom Flow Indicator
            Row(
              children: [
                Text(
                  isLast ? 'Final Offer' : 'Next Stage',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: AppTheme.isMobile(context) ? 11.5 : 13.5,
                    fontWeight: FontWeight.w600,
                    color: isLast
                        ? const Color(0xFF16A34A)
                        : (_hov ? AppTheme.orange : const Color(0xFF94A3B8)),
                  ),
                ),
                const Spacer(),
                Icon(
                  isLast ? Icons.check_circle_rounded : Icons.arrow_forward_rounded,
                  size: 15,
                  color: isLast
                      ? const Color(0xFF16A34A)
                      : (_hov ? AppTheme.orange : const Color(0xFFCBD5E1)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § G  CLOSING CTA
// ─────────────────────────────────────────────────────────────────────────────
class _CareersCTA extends StatelessWidget {
  const _CareersCTA();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              isMobile ? _kMobileCtaBg : _kCtaBg,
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
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.0, 0.5, 1.0],
                  colors: [
                    Color(0xCC060D1A),
                    Color(0xAA060D1A),
                    Color(0x88060D1A),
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
                  vertical: isMobile ? 48 : 60,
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
            'Ready to Create\nReal Impact?',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 38,
              fontWeight: FontWeight.w800,
              color: AppTheme.white,
              height: 1.2,
              letterSpacing: -0.3,
            ),
          ),
        ),
        const SizedBox(width: 40),
        const Expanded(
          flex: 36,
          child: Text(
            'Explore open positions and take the next step in your career with MCKTECHNICA.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: Color(0xFFD0D8E4),
              height: 1.65,
            ),
          ),
        ),
        const SizedBox(width: 32),
        _OrangeButton(
          label: 'View Open Positions',
          onTap: () => CareersPage._scrollTo(_positionsKey),
        ),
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
        const Text(
          'Ready to Create\nReal Impact?',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Explore open positions and take the next step in your career with MCKTECHNICA.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14,
            color: Color(0xFFD0D8E4),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 22),
        _OrangeButton(
          label: 'View Open Positions',
          fullWidth: false,
          onTap: () => CareersPage._scrollTo(_positionsKey),
        ),
      ],
    );
  }
}
