import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class AssociatedCompanies extends StatelessWidget {
  const AssociatedCompanies({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      width: double.infinity,
      color: const Color(0xFFF8F9FA),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 40,
          vertical:   isMobile ? 44 : 64,
        ),
        child: isMobile
            ? const _MobileLayout()
            : const _DesktopLayout(),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop layout
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Header: Title & Subtitle on Left, Explore button at Top Right
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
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
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.orange,
                        letterSpacing: 1.8,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Our Associated Companies',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0A1628),
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Strategic businesses within the MCKTECHNICA ecosystem.',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 18.5,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
            const _ExploreAllButton(compact: false),
          ],
        ),

        const SizedBox(height: 32),

        // Cards Row with increased height
        Row(
          children: [
            Expanded(
              child: _CompanyCard(
                company: _clotree,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _CompanyCard(
                company: _assured,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile layout
// ─────────────────────────────────────────────────────────────────────────────
class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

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
            const Text(
              'ASSOCIATED COMPANIES',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Our Associated Companies',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0A1628),
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Strategic businesses within the MCKTECHNICA ecosystem.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: Color(0xFF5A6880),
          ),
        ),
        const SizedBox(height: 20),
        const _ExploreAllButton(compact: true),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardW = (constraints.maxWidth - 12) / 2;
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: cardW),
                      child: _CompanyCard(
                        company: _clotree,
                        isMobileSquare: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: cardW),
                      child: _CompanyCard(
                        company: _assured,
                        isMobileSquare: true,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Explore All Button
// ─────────────────────────────────────────────────────────────────────────────
class _ExploreAllButton extends StatefulWidget {
  const _ExploreAllButton({this.compact = false});
  final bool compact;

  @override
  State<_ExploreAllButton> createState() => _ExploreAllButtonState();
}

class _ExploreAllButtonState extends State<_ExploreAllButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => context.go('/associated-companies'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 16 : 22,
            vertical: widget.compact ? 9.5 : 12,
          ),
          decoration: BoxDecoration(
            color: _hovered ? AppTheme.orange : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppTheme.orange,
              width: 1.5,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Explore All Associated Companies',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: widget.compact ? 12.5 : 15,
                  fontWeight: FontWeight.w700,
                  color: _hovered ? AppTheme.white : AppTheme.orange,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: _hovered ? AppTheme.white : AppTheme.orange,
                size: widget.compact ? 14 : 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Company data model
// ─────────────────────────────────────────────────────────────────────────────
class _Company {
  const _Company({
    required this.name,
    required this.trademark,
    required this.badgeLabel,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.description,
    required this.logoAsset,
    required this.profileRoute,
    this.imageAsset,
  });

  final String  name;
  final bool    trademark;
  final String  badgeLabel;
  final Color   badgeColor;
  final Color   badgeTextColor;
  final String  description;
  final String  logoAsset;
  final String  profileRoute;
  final String? imageAsset;
}

final _clotree = _Company(
  name:           'CLOTREE',
  trademark:      true,
  badgeLabel:     'Under Development',
  badgeColor:     const Color(0xFFE8F0FE),
  badgeTextColor: const Color(0xFF1A56DB),
  description:    'Fashion and lifestyle retail business.',
  logoAsset:      'assets/images/Clotree.webp',
  profileRoute:   '/associated-companies/clotree',
  imageAsset:     'assets/images/Golden Hour Shopping Bags.webp',
);

final _assured = _Company(
  name:           'Assured',
  trademark:      true,
  badgeLabel:     'Operating Business',
  badgeColor:     const Color(0xFFE6F4EA),
  badgeTextColor: const Color(0xFF1E7E34),
  description:    'Real estate business involved in property-related activities '
                  'and development of a digital real estate marketplace.',
  logoAsset:      'assets/images/Assured.webp',
  profileRoute:   '/associated-companies/assured',
  imageAsset:     'assets/images/Sunlit Modern Residential Boulevard.webp',
);

// ─────────────────────────────────────────────────────────────────────────────
// Company card — links to /associated-companies/<key> profile page
// ─────────────────────────────────────────────────────────────────────────────
class _CompanyCard extends StatefulWidget {
  const _CompanyCard({
    required this.company,
    this.isMobileSquare = false,
  });
  final _Company company;
  final bool isMobileSquare;

  @override
  State<_CompanyCard> createState() => _CompanyCardState();
}

class _CompanyCardState extends State<_CompanyCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.company;

    return LayoutBuilder(
      builder: (context, constraints) {
        final useStacked = !widget.isMobileSquare && constraints.maxWidth < 460;

        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hov = true),
          onExit:  (_) => setState(() => _hov = false),
          child: GestureDetector(
            onTap: () => context.go(c.profileRoute),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              constraints: (useStacked || widget.isMobileSquare)
                  ? null
                  : const BoxConstraints(minHeight: 205),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _hov
                      ? AppTheme.orange.withValues(alpha: 0.6)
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
              child: widget.isMobileSquare
                  ? Padding(
                      padding: const EdgeInsets.all(12),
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
                                      color: const Color(0xFFF8FAFC),
                                      child: Image.asset(
                                        c.logoAsset,
                                        fit: BoxFit.contain,
                                        errorBuilder: (ctx, err, stack) => Container(
                                          color: AppTheme.orange.withValues(alpha: 0.12),
                                          child: const Icon(Icons.business, color: AppTheme.orange, size: 22),
                                        ),
                                      ),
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
                                              c.name,
                                              style: const TextStyle(
                                                fontFamily: AppTheme.fontFamily,
                                                fontSize: 14.5,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF0A1628),
                                              ),
                                            ),
                                          ),
                                        ),
                                        if (c.trademark)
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
                              _StatusBadge(
                                label: c.badgeLabel,
                                bgColor: c.badgeColor,
                                textColor: c.badgeTextColor,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                c.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF5A6880),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text(
                                'View Profile',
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
                    )
                  : useStacked
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  width: 56,
                                  height: 56,
                                  padding: const EdgeInsets.all(4),
                                  color: const Color(0xFFF8FAFC),
                                  child: Image.asset(
                                    c.logoAsset,
                                    fit: BoxFit.contain,
                                    errorBuilder: (ctx, err, stack) => Container(
                                      color: AppTheme.orange.withValues(alpha: 0.12),
                                      child: const Icon(Icons.business, color: AppTheme.orange, size: 26),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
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
                                            c.name,
                                            style: const TextStyle(
                                              fontFamily: AppTheme.fontFamily,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF0A1628),
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                        ),
                                        if (c.trademark)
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
                                    const SizedBox(height: 6),
                                    _StatusBadge(
                                      label: c.badgeLabel,
                                      bgColor: c.badgeColor,
                                      textColor: c.badgeTextColor,
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: AppTheme.orange,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1, color: Color(0xFFE2E8F0)),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                c.description,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF5A6880),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    'View Profile',
                                    style: TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.orange,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 14,
                                    color: AppTheme.orange,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // ── Left section: logo + name + badge (horizontal) ───────
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Logo — 88×110
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  width: 88,
                                  height: 110,
                                  color: const Color(0xFFF9FAFB),
                                  child: Image.asset(
                                    c.logoAsset,
                                    fit: BoxFit.contain,
                                    errorBuilder: (ctx, err, stack) => Container(
                                      color: AppTheme.orange.withValues(alpha: 0.12),
                                      child: const Icon(Icons.business, color: AppTheme.orange, size: 32),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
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
                                        c.name,
                                        style: const TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 21,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF0A1628),
                                          letterSpacing: 0.2,
                                        ),
                                      ),
                                      if (c.trademark)
                                        const Padding(
                                          padding: EdgeInsets.only(left: 1, bottom: 3),
                                          child: Text(
                                            '®',
                                            style: TextStyle(
                                              fontFamily: AppTheme.fontFamily,
                                              fontSize: 9,
                                              color: Color(0xFF8898B2),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  _StatusBadge(
                                    label: c.badgeLabel,
                                    bgColor: c.badgeColor,
                                    textColor: c.badgeTextColor,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // ── Divider ──────────────────────────────────────────────
                        Container(width: 1, height: 110, color: const Color(0xFFE2E8F0)),

                        // ── Centre column: description + View Profile CTA ──────
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  c.description,
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF475569),
                                    height: 1.55,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Text(
                                      'View Profile',
                                      style: TextStyle(
                                        fontFamily: AppTheme.fontFamily,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.orange,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 16,
                                      color: AppTheme.orange,
                                    ),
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
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Status badge
// ─────────────────────────────────────────────────────────────────────────────
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });
  final String label;
  final Color  bgColor;
  final Color  textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

