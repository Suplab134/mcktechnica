import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kPortfolioBg =
    'assets/images/Neon Earth Horizon with Orbital Arcs.webp';

// ─── Card geometry ─────────────────────────────────────────────────────────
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
            isMobile
                ? 'assets/images/Global Connections Above Earth.png'
                : _kPortfolioBg,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: AppTheme.primaryDark),
          ),
        ),

        // ── 2. Dark overlay ─────────────────────────────────────────────
        Positioned.fill(
          child: Container(
            color: isMobile
                ? const Color(0x88060F1E)
                : const Color(0xB8060F1E),
          ),
        ),

        // ── 3. Content ──────────────────────────────────────────────────
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 40,
            vertical:   isMobile ? 44 : 76,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PortfolioHeader(isMobile: isMobile),
              SizedBox(height: isMobile ? 28 : 44),
              _PortfolioCardsGrid(
                projects: _projects,
                isMobile: isMobile,
              ),
            ],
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
          _eyebrow(true),
          const SizedBox(height: 12),
          _title(true),
          const SizedBox(height: 12),
          _description(true),
          const SizedBox(height: 18),
          const _ViewFullPortfolioButton(compact: true),
        ],
      );
    }

    // Desktop — button sits on the same row as the title
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Row 1 — eyebrow
        _eyebrow(false),
        const SizedBox(height: 14),

        // Row 2 — title left, spacer, button far-right
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _title(false),
            const Spacer(),
            const _ViewFullPortfolioButton(compact: false),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3 — description
        _description(false),
      ],
    );
  }

  Widget _eyebrow(bool isMobile) => Row(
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
          Text(
            'OUR PORTFOLIO',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 11.5 : 14.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.orange,
              letterSpacing: 2.0,
            ),
          ),
        ],
      );

  Widget _title(bool isMobile) => Text(
        'Our Business Portfolio',
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: isMobile ? 25 : 42,
          fontWeight: FontWeight.w800,
          color: AppTheme.white,
          height: 1.2,
          letterSpacing: -0.3,
        ),
      );

  Widget _description(bool isMobile) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Text(
          'Our portfolio includes selected digital products and technology-enabled '
          'initiatives at different stages of development. We present each project '
          'according to its current approved status.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFFBAC8DC),
            height: 1.65,
          ),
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
      // Desktop — five equal-height cards with breathing room for larger typography
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: projects
              .map((p) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 280),
                        child: _PortfolioCard(project: p),
                      ),
                    ),
                  ))
              .toList(),
        ),
      );
    }

    if (isMobile) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardW = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: projects.map((p) {
              return SizedBox(
                width: cardW,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: cardW),
                  child: _PortfolioCard(project: p, isMobileGrid: true),
                ),
              );
            }).toList(),
          );
        },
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
  const _PortfolioCard({
    required this.project,
    this.isMobileList = false,
    this.isMobileGrid = false,
  });
  final _Project project;
  final bool isMobileList;
  final bool isMobileGrid;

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
        padding: EdgeInsets.all(
          widget.isMobileGrid ? 12 : (widget.isMobileList ? 14 : 18),
        ),
        child: widget.isMobileGrid
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        widget.project.icon,
                        color: AppTheme.orange,
                        size: 28,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A1830),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: const Color(0xFF2A4060),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          widget.project.status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF9DBAD8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.project.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.project.description,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFF1F5F9),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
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
                          color: _hov ? AppTheme.orange : const Color(0xFF8AA8CE),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 13,
                        color: _hov ? AppTheme.orange : const Color(0xFF8AA8CE),
                      ),
                    ],
                  ),
                ],
              )
            : widget.isMobileList
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppTheme.orange.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppTheme.orange.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Icon(
                      widget.project.icon,
                      color: AppTheme.orange,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              widget.project.title,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.white,
                                height: 1.2,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A1830),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: const Color(0xFF2A4060),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                widget.project.status,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF8FB0D0),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          widget.project.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF93A5C0),
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.orange,
                    size: 22,
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    widget.project.icon,
                    color: AppTheme.orange,
                    size: 40,
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A1830),
                      borderRadius: BorderRadius.circular(4),
                      border:
                          Border.all(color: const Color(0xFF2A4060), width: 1),
                    ),
                    child: Text(
                      widget.project.status,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF9DBAD8),
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    widget.project.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.white,
                      height: 1.25,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: Text(
                      widget.project.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFE2E8F0),
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'More Info',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _hov ? AppTheme.orange : const Color(0xFF8AA8CE),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: _hov ? AppTheme.orange : const Color(0xFF8AA8CE),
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
  const _ViewFullPortfolioButton({this.compact = false});
  final bool compact;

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
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 28,
            vertical: widget.compact ? 10 : 15,
          ),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View Full Portfolio',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 13 : 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: widget.compact ? 14 : 17,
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
