import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset path ─────────────────────────────────────────────────────
const _kLogoAsset = 'assets/logos/mcktechnica_logo_4k.webp';

// ─── Layout constants ─────────────────────────────────────────────────────────
const double _kLogoHeightDesktop = 46.0;
const double _kLogoHeightMobile  = 36.0;
const double _kLogoMaxWidth      = 240.0;
// Header height increased to give larger nav text proper breathing room
const double _kHeaderH           = 72.0;

// ─────────────────────────────────────────────────────────────────────────────
/// Sticky top navigation bar.
///
/// Layout:
///   Desktop:  logo (far-left of viewport) → divider → Spacer → nav links
///             → expandable search bar → search icon.
///   Mobile:   logo → Spacer → search → hamburger.
///
/// The logo is placed OUTSIDE the maxContentWidth constraint so it always
/// sits at the left edge of the viewport padding, not inside a centred column.
// ─────────────────────────────────────────────────────────────────────────────
class AppHeader extends StatefulWidget implements PreferredSizeWidget {
  const AppHeader({super.key, this.activePage = 'home'});

  /// Pass 'home' or 'about' to pre-highlight the correct nav item.
  final String activePage;

  @override
  Size get preferredSize => const Size.fromHeight(_kHeaderH);

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  String _resolveActiveKey(BuildContext context) {
    final path = GoRouter.maybeOf(context)
            ?.routeInformationProvider
            .value
            .uri
            .path ??
        '';
    if (path == '/') return 'home';
    if (path.startsWith('/about') ||
        path.startsWith('/business-strategy') ||
        path.startsWith('/corporate-approach') ||
        path.startsWith('/leadership')) {
      return 'about';
    }
    if (path.startsWith('/portfolio')) return 'portfolio';
    if (path.startsWith('/associated-companies')) return 'associated';
    if (path.startsWith('/technology')) return 'technology';
    if (path.startsWith('/investment-partnerships')) return 'investment';
    if (path.startsWith('/careers')) return 'careers';
    if (path.startsWith('/contact')) return 'contact';
    return widget.activePage;
  }

  void _navigateTo(_NavItem item) {
    context.go(item.route);
  }

  @override
  Widget build(BuildContext context) {
    final screenW   = MediaQuery.of(context).size.width;
    // Switch to clean mobile/tablet burger menu below 1160px so all 8 desktop links fit without crowding
    final isDesktop = screenW >= 1160.0;
    final activeKey = _resolveActiveKey(context);

    return Container(
      height: _kHeaderH,
      decoration: const BoxDecoration(
        color: AppTheme.navyDark,
        border: Border(
          bottom: BorderSide(color: Color(0xFF1A2A40), width: 1),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16),
        child: isDesktop
            ? _DesktopHeader(
                activeKey: activeKey,
                onNavTap: _navigateTo,
                screenW: screenW,
              )
            : _MobileHeader(
                activeKey: activeKey,
                onNavTap: _navigateTo,
              ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop layout
// Logo flush-left → divider → Expanded(nav links, scaleDown safety) → search
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopHeader extends StatelessWidget {
  const _DesktopHeader({
    required this.activeKey,
    required this.onNavTap,
    required this.screenW,
  });

  final String activeKey;
  final ValueChanged<_NavItem> onNavTap;
  final double screenW;

  @override
  Widget build(BuildContext context) {
    final canInlineSearch = screenW >= 1560;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Logo — far left
        _LogoImage(
          height: screenW < 1360 ? 40 : _kLogoHeightDesktop,
          maxWidth: screenW < 1360 ? 155 : (screenW < 1500 ? 185 : _kLogoMaxWidth),
        ),

        // Divider
        const _HeaderDivider(),

        // Expanded gives nav links 100% of remaining width; FittedBox prevents any sub-pixel clip
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: _NavLinks(
                activeKey: activeKey,
                onNavTap: onNavTap,
                screenW: screenW,
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        // Search trigger (opens modal directly when width < 1560 so links never squeeze)
        _SearchBar(compact: !canInlineSearch),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile layout
// ─────────────────────────────────────────────────────────────────────────────
class _MobileHeader extends StatelessWidget {
  const _MobileHeader({required this.activeKey, required this.onNavTap});
  final String activeKey;
  final ValueChanged<_NavItem> onNavTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _LogoImage(height: _kLogoHeightMobile, maxWidth: _kLogoMaxWidth * 0.8),
        const Spacer(),
        _SearchBar(compact: true),
        const SizedBox(width: 4),
        _MobileMenuButton(activeKey: activeKey, onNavTap: onNavTap),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Logo
// ─────────────────────────────────────────────────────────────────────────────
class _LogoImage extends StatelessWidget {
  const _LogoImage({required this.height, required this.maxWidth});
  final double height;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go('/'),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: height, maxWidth: maxWidth),
          child: Image.asset(
            _kLogoAsset,
            height: height,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
            errorBuilder: (context, error, stackTrace) => const _FallbackLogo(),
          ),
        ),
      ),
    );
  }
}

class _FallbackLogo extends StatelessWidget {
  const _FallbackLogo();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'MCKTECHNICA',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 15,
        fontWeight: FontWeight.w900,
        color: AppTheme.white,
        letterSpacing: 2,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Vertical divider
// ─────────────────────────────────────────────────────────────────────────────
class _HeaderDivider extends StatelessWidget {
  const _HeaderDivider();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 14),
      color: AppTheme.navDivider,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Nav items — Matching the Master Mockup
// Desktop: 7 clean navigation links (Investment & Partnerships accessible via footer, search & mobile)
// ─────────────────────────────────────────────────────────────────────────────
class _NavItem {
  const _NavItem({
    required this.keyId,
    required this.label,
    required this.route,
  });
  final String keyId;
  final String label;
  final String route;
}

const _desktopNavItems = [
  _NavItem(keyId: 'home',       label: 'Home',                      route: '/'),
  _NavItem(keyId: 'about',      label: 'About Us',                  route: '/about'),
  _NavItem(keyId: 'portfolio',  label: 'Our Portfolio',             route: '/portfolio'),
  _NavItem(keyId: 'associated', label: 'Associated Companies',      route: '/associated-companies'),
  _NavItem(keyId: 'technology', label: 'Technology & Innovation',   route: '/technology-innovation'),
  _NavItem(keyId: 'investment', label: 'Investment & Partnerships', route: '/investment-partnerships'),
  _NavItem(keyId: 'careers',    label: 'Careers',                   route: '/careers'),
  _NavItem(keyId: 'contact',    label: 'Contact',                   route: '/contact'),
];

const _mobileNavItems = _desktopNavItems;

// ─────────────────────────────────────────────────────────────────────────────
// Nav links row — calibrated across all desktop breakpoints so all 8 items fit
// ─────────────────────────────────────────────────────────────────────────────
class _NavLinks extends StatelessWidget {
  const _NavLinks({
    required this.activeKey,
    required this.onNavTap,
    required this.screenW,
  });

  final String activeKey;
  final ValueChanged<_NavItem> onNavTap;
  final double screenW;

  @override
  Widget build(BuildContext context) {
    final double fs;
    final double px;

    if (screenW >= 1560) {
      fs = 14.5;
      px = 11.0;
    } else if (screenW >= 1400) {
      fs = 14.0;
      px = 8.5;
    } else if (screenW >= 1260) {
      fs = 13.0;
      px = 6.5;
    } else {
      // 1160–1259 px
      fs = 12.5;
      px = 5.0;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _desktopNavItems.map((item) {
        return _NavLinkItem(
          item: item,
          isActive: item.keyId == activeKey,
          fontSize: fs,
          hPad: px,
          onTap: () => onNavTap(item),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Individual nav link
// ─────────────────────────────────────────────────────────────────────────────
class _NavLinkItem extends StatefulWidget {
  const _NavLinkItem({
    required this.item,
    required this.isActive,
    required this.fontSize,
    required this.hPad,
    required this.onTap,
  });

  final _NavItem item;
  final bool     isActive;
  final double   fontSize;
  final double   hPad;
  final VoidCallback onTap;

  @override
  State<_NavLinkItem> createState() => _NavLinkItemState();
}

class _NavLinkItemState extends State<_NavLinkItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lit = _hovered || widget.isActive;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: SizedBox(
          height: _kHeaderH,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: widget.hPad),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.item.label,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: widget.fontSize,
                    fontWeight: widget.isActive
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: lit
                        ? AppTheme.white
                        : const Color(0xFFB0BED2),
                    letterSpacing: 0.1,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  height: 2,
                  width: widget.isActive ? 22.0 : (_hovered ? 14.0 : 0.0),
                  decoration: BoxDecoration(
                    color: AppTheme.orange,
                    borderRadius: BorderRadius.circular(1),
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
// Expandable search bar — overflow-free, no LateInitializationError
//
// Uses AnimatedContainer for width animation + ClipRect to suppress any
// overflow during the transition. The TextField is only mounted after a
// short delay so it never tries to render inside a container too narrow.
// ─────────────────────────────────────────────────────────────────────────────
class _SearchBar extends StatefulWidget {
  const _SearchBar({this.compact = false});
  final bool compact;

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  bool _expanded  = false;
  bool _showField = false; // deferred — avoids overflow on expand

  final _textCtrl = TextEditingController();
  final _focus    = FocusNode();

  static const _duration = Duration(milliseconds: 240);

  @override
  void dispose() {
    _textCtrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _open() {
    setState(() => _expanded = true);
    // Mount the field only after the container has mostly finished expanding
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) {
        setState(() => _showField = true);
        _focus.requestFocus();
      }
    });
  }

  void _close() {
    _focus.unfocus();
    _textCtrl.clear();
    setState(() {
      _showField = false;
      _expanded  = false;
    });
  }

  void _submitSearch([String? rawQuery]) {
    final query = (rawQuery ?? _textCtrl.text).trim();
    _showSearchModal(context, query);
  }

  @override
  Widget build(BuildContext context) {
    final expandedW = widget.compact ? 160.0 : 220.0;

    return ClipRect(
      // Clips any child content that temporarily exceeds the animated width
      child: AnimatedContainer(
        duration: _duration,
        curve: Curves.easeInOut,
        width:  _expanded ? expandedW : 36,
        height: 36,
        decoration: BoxDecoration(
          color: _expanded ? const Color(0xFF0D1E35) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: _expanded
              ? Border.all(color: const Color(0xFF2A3D55), width: 1)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search icon — opens modal directly on compact/medium viewports so header never overflows
            GestureDetector(
              onTap: () {
                if (widget.compact) {
                  _showSearchModal(context);
                  return;
                }
                if (_expanded) {
                  if (_textCtrl.text.trim().isNotEmpty) {
                    _submitSearch();
                  } else {
                    _close();
                  }
                } else {
                  _open();
                }
              },
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: SizedBox(
                  width: 36, height: 36,
                  child: Icon(
                    Icons.search_rounded,
                    color: _expanded
                        ? AppTheme.orange
                        : const Color(0xFFB0BED2),
                    size: 20,
                  ),
                ),
              ),
            ),

            // Text field — only mounted after container is wide enough
            if (_showField) ...[
              Expanded(
                child: TextField(
                  controller: _textCtrl,
                  focusNode:  _focus,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13,
                    color: AppTheme.white,
                  ),
                  cursorColor: AppTheme.orange,
                  decoration: const InputDecoration(
                    hintText: 'Search…',
                    hintStyle: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13,
                      color: Color(0xFF5A7090),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onSubmitted: (val) => _submitSearch(val),
                ),
              ),

              // Close button
              GestureDetector(
                onTap: _close,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.close_rounded,
                      color: Color(0xFF5A7090),
                      size: 16,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Search Modal & Index
// ─────────────────────────────────────────────────────────────────────────────
class _SearchIndexItem {
  final String title;
  final String category;
  final String description;
  final String route;
  final IconData icon;

  const _SearchIndexItem({
    required this.title,
    required this.category,
    required this.description,
    required this.route,
    required this.icon,
  });
}

const List<_SearchIndexItem> _kSearchCatalog = [
  _SearchIndexItem(
    title: 'Home',
    category: 'Pages',
    description: 'MCK Technica main landing page, overview, vision and ecosystems',
    route: '/',
    icon: Icons.home_outlined,
  ),
  _SearchIndexItem(
    title: 'About Us',
    category: 'Pages',
    description: 'Our story, corporate mission, leadership team and corporate values',
    route: '/about',
    icon: Icons.corporate_fare_outlined,
  ),
  _SearchIndexItem(
    title: 'Our Portfolio',
    category: 'Portfolio',
    description: 'Explore products under development, platforms and upcoming initiatives',
    route: '/portfolio',
    icon: Icons.grid_view_outlined,
  ),
  _SearchIndexItem(
    title: 'MCK Pay',
    category: 'Products',
    description: 'Digital payments and comprehensive financial ecosystem',
    route: '/portfolio/mck-pay',
    icon: Icons.account_balance_wallet_outlined,
  ),
  _SearchIndexItem(
    title: 'MAVION',
    category: 'Products',
    description: 'On-demand service & verified appointment marketplace',
    route: '/portfolio/mavion',
    icon: Icons.calendar_month_outlined,
  ),
  _SearchIndexItem(
    title: 'DTAXIFI',
    category: 'Products',
    description: 'Digital tax filing, compliance, corporate filing & business services',
    route: '/portfolio/dtaxifi',
    icon: Icons.receipt_long_outlined,
  ),
  _SearchIndexItem(
    title: 'Associated Companies',
    category: 'Companies',
    description: 'Independent partner companies: CLOTREE and ADI SESHA (Assured)',
    route: '/associated-companies',
    icon: Icons.business_outlined,
  ),
  _SearchIndexItem(
    title: 'CLOTREE Private Limited',
    category: 'Companies',
    description: 'Fashion, apparel and digital lifestyle commerce platform',
    route: '/associated-companies/clotree',
    icon: Icons.shopping_bag_outlined,
  ),
  _SearchIndexItem(
    title: 'ADI SESHA (Assured Real Estate)',
    category: 'Companies',
    description: 'Residential, commercial and mixed-use property developments',
    route: '/associated-companies/assured',
    icon: Icons.apartment_outlined,
  ),
  _SearchIndexItem(
    title: 'Technology & Innovation',
    category: 'Pages',
    description: 'Engineering Ideas Into Impact — AI/ML, FinTech, Blockchain, Cybersecurity, Quantum Computing',
    route: '/technology-innovation',
    icon: Icons.biotech_outlined,
  ),
  _SearchIndexItem(
    title: 'Investment & Partnerships',
    category: 'Partnership',
    description: 'Investment opportunities, strategic alliances & enterprise co-creation',
    route: '/investment-partnerships',
    icon: Icons.handshake_outlined,
  ),
  _SearchIndexItem(
    title: 'Submit Investment Enquiry',
    category: 'Partnership',
    description: 'Connect with our leadership for strategic capital and joint ventures',
    route: '/contact',
    icon: Icons.send_rounded,
  ),
  _SearchIndexItem(
    title: 'Careers at MCKTECHNICA',
    category: 'Careers',
    description: 'Explore open positions, culture, transparent hiring process and benefits',
    route: '/careers',
    icon: Icons.work_outline,
  ),
  _SearchIndexItem(
    title: 'Why Join Us',
    category: 'Careers',
    description: 'Meaningful work, career growth, competitive rewards and culture',
    route: '/careers',
    icon: Icons.groups_outlined,
  ),
  _SearchIndexItem(
    title: 'Contact Us',
    category: 'Contact',
    description: 'General enquiries, corporate office location and partnership outreach',
    route: '/contact',
    icon: Icons.mail_outline,
  ),
];

void _showSearchModal(BuildContext context, [String initialQuery = '']) {
  showDialog(
    context: context,
    barrierColor: const Color(0x99000000),
    builder: (ctx) => _SearchModalDialog(initialQuery: initialQuery),
  );
}

class _SearchModalDialog extends StatefulWidget {
  const _SearchModalDialog({this.initialQuery = ''});
  final String initialQuery;

  @override
  State<_SearchModalDialog> createState() => _SearchModalDialogState();
}

class _SearchModalDialogState extends State<_SearchModalDialog> {
  late final TextEditingController _ctrl;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _ctrl = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cleanQ = _query.trim().toLowerCase();
    final results = cleanQ.isEmpty
        ? _kSearchCatalog
        : _kSearchCatalog.where((item) {
            return item.title.toLowerCase().contains(cleanQ) ||
                item.category.toLowerCase().contains(cleanQ) ||
                item.description.toLowerCase().contains(cleanQ);
          }).toList();

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 580,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          constraints: const BoxConstraints(maxHeight: 520),
          decoration: BoxDecoration(
            color: const Color(0xFF091424),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF22354F), width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x77000000),
                blurRadius: 36,
                offset: Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Search Input Header
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 12, 14),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded,
                        color: AppTheme.orange, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        autofocus: true,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          color: AppTheme.white,
                          fontSize: 15,
                        ),
                        cursorColor: AppTheme.orange,
                        decoration: const InputDecoration(
                          hintText: 'Search pages, platforms, careers...',
                          hintStyle: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            color: Color(0xFF5A7090),
                            fontSize: 14.5,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (val) {
                          setState(() => _query = val);
                        },
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Color(0xFF7A8DAB), size: 20),
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'Close',
                    ),
                  ],
                ),
              ),

              const Divider(color: Color(0xFF1B2A3E), height: 1),

              // Results or Empty State
              Flexible(
                child: results.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 48),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search_off_rounded,
                                color: Color(0xFF4A5D78), size: 40),
                            const SizedBox(height: 12),
                            Text(
                              'No matching results found for "$_query"',
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                color: Color(0xFF8B9DB5),
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        itemCount: results.length,
                        separatorBuilder: (_, index) =>
                            const Divider(color: Color(0xFF132030), height: 1),
                        itemBuilder: (ctx, i) {
                          final item = results[i];
                          return InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                              context.go(item.route);
                            },
                            borderRadius: BorderRadius.circular(10),
                            hoverColor: const Color(0xFF132338),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF101F33),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: const Color(0xFF1E324D)),
                                    ),
                                    child: Icon(item.icon,
                                        color: AppTheme.orange, size: 18),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              item.title,
                                              style: const TextStyle(
                                                fontFamily: AppTheme.fontFamily,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: AppTheme.white,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF15263D),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                item.category,
                                                style: const TextStyle(
                                                  fontFamily:
                                                      AppTheme.fontFamily,
                                                  fontSize: 10.5,
                                                  color: Color(0xFF8B9DB5),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          item.description,
                                          style: const TextStyle(
                                            fontFamily: AppTheme.fontFamily,
                                            fontSize: 12,
                                            color: Color(0xFF8294A9),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(Icons.arrow_forward_ios_rounded,
                                      size: 13, color: Color(0xFF4A5D78)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),

              // Footer tip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFF060F1A),
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(15)),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline_rounded,
                        color: Color(0xFF5A7090), size: 14),
                    SizedBox(width: 8),
                    Text(
                      'Press click on any result to jump to that page',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        color: Color(0xFF5A7090),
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
// Mobile hamburger → bottom-sheet nav drawer
// ─────────────────────────────────────────────────────────────────────────────
class _MobileMenuButton extends StatelessWidget {
  const _MobileMenuButton({required this.activeKey, required this.onNavTap});
  final String activeKey;
  final ValueChanged<_NavItem> onNavTap;

  void _open(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: AppTheme.navyDark,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetCtx) => _MobileNavSheet(
        activeKey: activeKey,
        onNavTap: (item) {
          // Close the drawer first, then navigate so GoRouter transitions cleanly
          Navigator.of(sheetCtx).pop();
          onNavTap(item);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu_rounded, color: AppTheme.white, size: 24),
      onPressed: () => _open(context),
    );
  }
}

class _MobileNavSheet extends StatelessWidget {
  const _MobileNavSheet({required this.activeKey, required this.onNavTap});
  final String activeKey;
  final ValueChanged<_NavItem> onNavTap;

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.85;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxH),
      child: SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: _LogoImage(
                  height: _kLogoHeightMobile, maxWidth: _kLogoMaxWidth),
            ),
            const Divider(
                color: AppTheme.navDivider, thickness: 1, height: 20),
            ..._mobileNavItems.map((item) {
              final isActive = item.keyId == activeKey;
              return _MobileNavTile(
                item: item,
                isActive: isActive,
                onTap: () => onNavTap(item),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _MobileNavTile extends StatefulWidget {
  const _MobileNavTile({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  final _NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_MobileNavTile> createState() => _MobileNavTileState();
}

class _MobileNavTileState extends State<_MobileNavTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isActive = widget.isActive;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: isActive
                ? AppTheme.orange.withValues(alpha: 0.10)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: isActive
                ? Border.all(
                    color: AppTheme.orange.withValues(alpha: 0.28),
                    width: 1,
                  )
                : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.item.label,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive
                        ? AppTheme.orange
                        : (_hovered ? AppTheme.white : AppTheme.silver),
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_right_rounded,
                color: isActive
                    ? AppTheme.orange
                    : (_hovered ? AppTheme.white : const Color(0xFF5A7090)),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
