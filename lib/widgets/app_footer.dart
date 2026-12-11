import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset ──────────────────────────────────────────────────────────
const _kLogoAsset = 'assets/logos/mcktechnica_logo_4k.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// Corporate footer.
///
/// Desktop:  brand column (left) + 5 navigation columns (right).
/// Tablet:   brand column full-width + 3-column nav grid.
/// Mobile:   single column, all items stacked.
/// Bottom bar: copyright left, legal links right.
// ─────────────────────────────────────────────────────────────────────────────
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < 640;
    final isTablet = screenW >= 640 && screenW < 1200;

    return Container(
      width: double.infinity,
      color: AppTheme.navyDark,
      child: Column(
        children: [
          // ── Main content ────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 40,
              vertical:   isMobile ? 40 : 56,
            ),
            child: isMobile
                ? _MobileFooter()
                : isTablet
                    ? _TabletFooter()
                    : _DesktopFooter(),
          ),

          // ── Divider ─────────────────────────────────────────────────
          Container(
            height: 1,
            color: const Color(0xFF1A2A40),
          ),

          // ── Bottom bar ───────────────────────────────────────────────
          _BottomBar(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop — brand (left 28 %) + 5 nav columns (right 72 %)
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopFooter extends StatelessWidget {
  const _DesktopFooter();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand column
        SizedBox(width: 260, child: _BrandColumn()),
        const SizedBox(width: 48),
        // Nav columns
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(child: _NavColumn(title: 'Company',              links: _companyLinks)),
              SizedBox(width: 16),
              Expanded(child: _NavColumn(title: 'Our Portfolio',        links: _portfolioLinks)),
              SizedBox(width: 16),
              Expanded(child: _NavColumn(title: 'Associated Companies', links: _associatedLinks)),
              SizedBox(width: 16),
              Expanded(child: _NavColumn(title: 'Invest & Partner',     links: _investLinks)),
              SizedBox(width: 16),
              Expanded(child: _NavColumn(title: 'Careers',              links: _careersLinks)),
              SizedBox(width: 16),
              Expanded(child: _NavColumn(title: 'Contact',              links: _contactLinks)),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tablet — brand on top, 3-column nav grid
// ─────────────────────────────────────────────────────────────────────────────
class _TabletFooter extends StatelessWidget {
  const _TabletFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BrandColumn(),
        const SizedBox(height: 40),
        // 3 columns top row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Expanded(child: _NavColumn(title: 'Company',              links: _companyLinks)),
            SizedBox(width: 24),
            Expanded(child: _NavColumn(title: 'Our Portfolio',        links: _portfolioLinks)),
            SizedBox(width: 24),
            Expanded(child: _NavColumn(title: 'Associated Companies', links: _associatedLinks)),
          ],
        ),
        const SizedBox(height: 32),
        // 3 columns bottom row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Expanded(child: _NavColumn(title: 'Invest & Partner', links: _investLinks)),
            SizedBox(width: 24),
            Expanded(child: _NavColumn(title: 'Careers',          links: _careersLinks)),
            SizedBox(width: 24),
            Expanded(child: _NavColumn(title: 'Contact',          links: _contactLinks)),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile — brand on top + balanced 2-column × 3-row navigation grid
// ─────────────────────────────────────────────────────────────────────────────
class _MobileFooter extends StatelessWidget {
  const _MobileFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _BrandColumn(),
        SizedBox(height: 32),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _NavColumn(title: 'Company', links: _companyLinks)),
            SizedBox(width: 20),
            Expanded(child: _NavColumn(title: 'Our Portfolio', links: _portfolioLinks)),
          ],
        ),
        SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _NavColumn(title: 'Associated Companies', links: _associatedLinks)),
            SizedBox(width: 20),
            Expanded(child: _NavColumn(title: 'Invest & Partner', links: _investLinks)),
          ],
        ),
        SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _NavColumn(title: 'Careers', links: _careersLinks)),
            SizedBox(width: 20),
            Expanded(child: _NavColumn(title: 'Contact', links: _contactLinks)),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Navigation link data
// ─────────────────────────────────────────────────────────────────────────────
class _Link {
  const _Link(this.label, {this.route});
  final String  label;
  final String? route;
}

const _companyLinks = [
  _Link('About Us',              route: '/about'),
  _Link('Business Strategy',     route: '/business-strategy'),
  _Link('Corporate Approach',    route: '/corporate-approach'),
  _Link('Leadership',            route: '/leadership'),
  _Link('Corporate Information', route: '/corporate-information'),
];

const _portfolioLinks = [
  _Link('Products Under Development', route: '/portfolio'),
  _Link('Upcoming Initiatives',       route: '/portfolio'),
  _Link('Technology & Innovation',    route: '/technology-innovation'),
];

const _associatedLinks = [
  _Link('CLOTREE',  route: '/associated-companies/clotree'),
  _Link('Assured',  route: '/associated-companies/assured'),
];

const _investLinks = [
  _Link('Investment Opportunities', route: '/investment-partnerships'),
  _Link('Strategic Partnerships',   route: '/investment-partnerships'),
  _Link('Enterprise Collaboration', route: '/investment-partnerships'),
];

const _contactLinks = [
  _Link('General Enquiries', route: '/contact'),
  _Link('Corporate Contact',  route: '/contact'),
];

const _careersLinks = [
  _Link('Current Openings',  route: '/careers'),
  _Link('Why MCKTECHNICA',   route: '/careers'),
  _Link('Apply Now',         route: '/careers'),
];

// ─────────────────────────────────────────────────────────────────────────────
// Brand column — logo + description + social icons
// ─────────────────────────────────────────────────────────────────────────────
class _BrandColumn extends StatelessWidget {
  const _BrandColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo — clickable link to home
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => context.go('/'),
            child: Image.asset(
              _kLogoAsset,
              height: 42,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              errorBuilder: (context, error, stackTrace) => const Text(
                'MCKTECHNICA',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        const Text(
          'A technology-led enterprise developing digital products and '
          'technology-enabled business initiatives across industries.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 15.5,
            fontWeight: FontWeight.w400,
            color: Color(0xFFB8C8DC),
            height: 1.65,
          ),
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            _SocialButton(
              icon: FontAwesomeIcons.linkedin,
              label: 'LinkedIn',
              url: 'https://www.linkedin.com/company/mcktechnica/',
            ),
            SizedBox(width: 12),
            _SocialButton(
              icon: FontAwesomeIcons.facebook,
              label: 'Facebook',
              url: 'https://www.facebook.com/share/1FcRzwD14i/',
            ),
            SizedBox(width: 12),
            _SocialButton(
              icon: FontAwesomeIcons.instagram,
              label: 'Instagram',
              url: 'https://www.instagram.com/mcktechnica?gwpx=MW5oa2FxZ21kdXlwdA==',
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatefulWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.url,
  });
  final FaIconData icon;
  final String label;
  final String url;

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(widget.url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
        child: Tooltip(
          message: widget.label,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: _hov ? 1.0 : 0.72,
            child: FaIcon(
              widget.icon,
              size: 22,
              color: _hov ? AppTheme.orange : const Color(0xFF94A3B8),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Navigation column
// ─────────────────────────────────────────────────────────────────────────────
class _NavColumn extends StatelessWidget {
  const _NavColumn({required this.title, required this.links});
  final String       title;
  final List<_Link>  links;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.white,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 14),
        ...links.map((l) => _NavLink(link: l)),
      ],
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.link});
  final _Link link;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hov = true),
        onExit:  (_) => setState(() => _hov = false),
        child: GestureDetector(
          onTap: () {
            if (widget.link.route != null) {
              context.go(widget.link.route!);
            }
          },
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 140),
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: _hov ? AppTheme.orange : const Color(0xFFB8C8DC),
              height: 1.45,
            ),
            child: Text(widget.link.label),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Bottom bar
// ─────────────────────────────────────────────────────────────────────────────
class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical:   14,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                _Copyright(),
                SizedBox(height: 10),
                _LegalLinks(),
              ],
            )
          : const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Copyright(),
                _LegalLinks(),
              ],
            ),
    );
  }
}

class _Copyright extends StatelessWidget {
  const _Copyright();
  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Text(
      '© 2025 MCKTECHNICA PRIVATE LIMITED. All Rights Reserved.',
      textAlign: isMobile ? TextAlign.center : TextAlign.left,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 13.5,
        color: Color(0xFF8AA0B8),
      ),
    );
  }
}

class _LegalLinks extends StatelessWidget {
  const _LegalLinks();

  static const _items = [
    'Privacy Policy',
    'Terms of Use',
    'Cookie Policy',
    'Website Disclaimer',
    'Corporate Information',
    'Data Protection',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    if (isMobile) {
      return Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 14,
        runSpacing: 8,
        children: _items.map((label) => _LegalLink(label: label)).toList(),
      );
    }

    final children = <Widget>[];
    for (int i = 0; i < _items.length; i++) {
      if (i > 0) {
        children.add(Container(
          width: 1, height: 12,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          color: const Color(0xFF2A3D55),
        ));
      }
      children.add(_LegalLink(label: _items[i]));
    }
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      runSpacing: 6,
      children: children,
    );
  }
}

class _LegalLink extends StatefulWidget {
  const _LegalLink({required this.label});
  final String label;
  @override
  State<_LegalLink> createState() => _LegalLinkState();
}

class _LegalLinkState extends State<_LegalLink> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () {
          switch (widget.label) {
            case 'Privacy Policy':
              context.go('/privacy-policy');
              break;
            case 'Terms of Use':
              context.go('/terms-of-use');
              break;
            case 'Cookie Policy':
              context.go('/cookie-policy');
              break;
            case 'Website Disclaimer':
            case 'Legal Disclaimer':
              context.go('/website-disclaimer');
              break;
            case 'Corporate Information':
              context.go('/corporate-information');
              break;
            case 'Data Protection':
              context.go('/data-protection');
              break;
            default:
              context.go('/privacy-policy');
              break;
          }
        },
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 140),
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 13.5,
            color: _hov ? AppTheme.orange : const Color(0xFF8AA0B8),
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
