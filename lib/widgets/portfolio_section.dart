import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kPortfolioBg =
    'assets/images/Neon Earth Horizon with Orbital Arcs.webp';

// ─── Card geometry ─────────────────────────────────────────────────────────
const double _kCardPad    = 16.0;
const double _kCardRadius = 12.0;

// ─────────────────────────────────────────────────────────────────────────────
/// Our Business Portfolio section.
// ─────────────────────────────────────────────────────────────────────────────
class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  static const _projects = [
    _Project(
      slug: 'mck-pay',
      title: 'MCK Pay',
      icon: Icons.payment_outlined,
      status: 'Under Development',
      description:
          'Further project information will be published following corporate approval.',
    ),
    _Project(
      slug: 'mavion',
      title: 'MAVION',
      icon: Icons.rocket_launch_outlined,
      status: 'Under Development',
      description:
          'Further project information will be published following corporate approval.',
    ),
    _Project(
      slug: 'dtaxifi',
      title: 'DTAXIFI',
      icon: Icons.receipt_long_outlined,
      status: 'Under Development',
      description:
          'A tax and finance-focused digital platform initiative. Its services and '
          'capabilities will be communicated as they are confirmed.',
    ),
    _Project(
      slug: 'travel-tourism',
      title: 'Travel & Tourism Ecosystem',
      icon: Icons.travel_explore_outlined,
      status: 'Under Development',
      description:
          'A digital ecosystem initiative within the travel and tourism sector, '
          'currently under development.',
    ),
    _Project(
      slug: 'ngo-ecosystem',
      title: 'NGO Digital Ecosystem',
      icon: Icons.volunteer_activism_outlined,
      status: 'Under Development',
      description:
          'A digital ecosystem initiative focused on the NGO and social-impact '
          'sector, currently under development.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Stack(
      children: [
        // ── 1. Background image ─────────────────────────────────────────
        Positioned.fill(
          child: Image.asset(
            _kPortfolioBg,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: AppTheme.primaryDark),
          ),
        ),

        // ── 2. Dark overlay ─────────────────────────────────────────────
        Positioned.fill(
          child: Container(color: const Color(0xB8060F1E)),
        ),

        // ── 3. Content ──────────────────────────────────────────────────
        Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 48,
                vertical:   isMobile ? 48 : 64,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PortfolioHeader(isMobile: isMobile),
                  const SizedBox(height: 40),
                  _PortfolioCardsGrid(
                    projects: _projects,
                    isMobile: isMobile,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section header
//
// Desktop layout (3 rows):
//   Row 1: eyebrow label
//   Row 2: "Our Business Portfolio" title  |  "View Full Portfolio" button
//   Row 3: description text
//
// The button is intentionally beside the title, NOT aligned to the
// description row.
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioHeader extends StatelessWidget {
  const _PortfolioHeader({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _eyebrow(),
          const SizedBox(height: 14),
          _title(),
          const SizedBox(height: 14),
          _description(),
          const SizedBox(height: 20),
          const _ViewFullPortfolioButton(),
        ],
      );
    }

    // Desktop — button sits on the same row as the title
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Row 1 — eyebrow
        _eyebrow(),
        const SizedBox(height: 14),

        // Row 2 — title left, spacer, button far-right
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _title(),
            const Spacer(),
            const _ViewFullPortfolioButton(),
          ],
        ),
        const SizedBox(height: 14),

        // Row 3 — description
        _description(),
      ],
    );
  }

  Widget _eyebrow() => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24, height: 3,
            decoration: BoxDecoration(
              color: AppTheme.orange,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'OUR PORTFOLIO',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppTheme.orange,
              letterSpacing: 2.0,
            ),
          ),
        ],
      );

  Widget _title() => const Text(
        'Our Business Portfolio',
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppTheme.white,
          height: 1.2,
          letterSpacing: -0.3,
        ),
      );

  Widget _description() => const Text(
        'Our portfolio includes selected digital products and technology-enabled '
        'initiatives at different stages of development. We present each project '
        'according to its current approved status.',
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 14.5,
          fontWeight: FontWeight.w400,
          color: Color(0xFF9CA8BE),
          height: 1.6,
        ),
      );
}

// ─────────────────────────────────────────────────────────────────────────────
// Card grid
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioCardsGrid extends StatelessWidget {
  const _PortfolioCardsGrid({
    required this.projects,
    required this.isMobile,
  });
  final List<_Project> projects;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isTablet = AppTheme.isTablet(context);

    if (!isMobile && !isTablet) {
      // Desktop — five equal-width square cards in a single row.
      // AspectRatio(1) makes each card a perfect square regardless of width.
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: projects
            .map((p) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _PortfolioCard(project: p),
                    ),
                  ),
                ))
            .toList(),
      );
    }

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: projects.asMap().entries.map((e) {
          return Padding(
            padding: EdgeInsets.only(bottom: e.key == projects.length - 1 ? 0 : 12),
            child: _PortfolioCard(project: e.value, isMobileList: true),
          );
        }).toList(),
      );
    }

    // Tablet — paired rows of 2 equal-height cards
    final rows = <Widget>[];
    for (int i = 0; i < projects.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _PortfolioCard(project: projects[i], isMobileList: true)),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < projects.length
                    ? _PortfolioCard(project: projects[i + 1], isMobileList: true)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < projects.length) {
        rows.add(const SizedBox(height: 12));
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Portfolio card
//
// Icon: solid orange square with an orange outline border — the border IS the
// icon container's own border, no separate surrounding border element.
// ─────────────────────────────────────────────────────────────────────────────
class _PortfolioCard extends StatefulWidget {
  const _PortfolioCard({required this.project, this.isMobileList = false});
  final _Project project;
  final bool isMobileList;

  @override
  State<_PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<_PortfolioCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => context.go('/portfolio/${widget.project.slug}'),
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: _hov ? const Color(0xFF0D2244) : const Color(0xFF071525),
          borderRadius: BorderRadius.circular(_kCardRadius),
          border: Border.all(
            color: _hov
                ? AppTheme.orange.withValues(alpha: 0.65)
                : const Color(0xFF1E3356),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.40),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
            if (_hov)
              BoxShadow(
                color: AppTheme.orange.withValues(alpha: 0.14),
                blurRadius: 32,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        padding: const EdgeInsets.all(_kCardPad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // centre everything
          mainAxisSize: widget.isMobileList ? MainAxisSize.min : MainAxisSize.max,
          children: [
            // ── Icon — bare orange icon, no background, no border ────
            Icon(
              widget.project.icon,
              color: AppTheme.orange,
              size: 44,
            ),

            const SizedBox(height: 10),

            // ── Status badge ─────────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1830),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFF2A4060), width: 1),
              ),
              child: Text(
                widget.project.status,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF7A9AB8),
                  letterSpacing: 0.5,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // ── Title — centred ───────────────────────────────────────
            Text(
              widget.project.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.white,
                height: 1.25,
              ),
            ),

            const SizedBox(height: 6),

            // ── Description — centred, flexible on desktop square cards ──
            if (widget.isMobileList)
              Text(
                widget.project.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF7888AA),
                  height: 1.5,
                ),
              )
            else
              Expanded(
                child: Text(
                  widget.project.description,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.fade,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF7888AA),
                    height: 1.5,
                  ),
                ),
              ),

            const SizedBox(height: 10),

            // ── More Info link ───────────────────────────────────────
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'More Info',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: _hov ? AppTheme.orange : const Color(0xFF5A78A0),
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 13,
                  color: _hov ? AppTheme.orange : const Color(0xFF5A78A0),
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

// ─────────────────────────────────────────────────────────────────────────────
// "View Full Portfolio" — pill-shaped solid orange button
// ─────────────────────────────────────────────────────────────────────────────
class _ViewFullPortfolioButton extends StatefulWidget {
  const _ViewFullPortfolioButton();

  @override
  State<_ViewFullPortfolioButton> createState() =>
      _ViewFullPortfolioButtonState();
}

class _ViewFullPortfolioButtonState extends State<_ViewFullPortfolioButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () {
          context.go('/portfolio');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            // Pill-shaped
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.40),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View Full Portfolio',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(width: 8),
              Icon(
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

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────
class _Project {
  const _Project({
    required this.slug,
    required this.title,
    required this.icon,
    required this.status,
    required this.description,
  });
  final String   slug;
  final String   title;
  final IconData icon;
  final String   status;
  final String   description;
}
