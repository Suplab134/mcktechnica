import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:web/web.dart' as web;
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

// ─── Configurable contact details ─────────────────────────────────────────────
// TODO: Verify and update all values below before go-live.
const _kEmail       = 'info@mcktechnica.com';
const _kPhone       = '+91 91270 88888';
const _kWhatsApp    = '+919127088888'; // digits only for wa.me URL
const _kMapsUrl     = 'https://maps.app.goo.gl/H7MazsT9qXf2HQtW7';
const _kDirections  = 'https://maps.app.goo.gl/H7MazsT9qXf2HQtW7';

// ─── Background images ────────────────────────────────────────────────────────
// MISSING IMAGE: 'assets/images/MCK Corporate Office Building.png'
// Recommended: a high-resolution photo of the MCKTECHNICA office/corporate
// building exterior. Place at assets/images/MCK Corporate Office Building.png
// Fallback used: 'Modern Glass Office with Metallic Emblem.png' (already present)
const _kHeroBg       = 'assets/images/Modern Glass Office with Metallic Emblem.webp';
const _kMobileHeroBg = 'assets/images/Midnight Glass Tower Logo.webp';
const _kCtaBg        = 'assets/images/India Futuristic Skyline at Sunset.webp';
const _kMobileCtaBg  = 'assets/images/Neon India Over a Futuristic Skyline.webp';

// ─── Enquiry categories ───────────────────────────────────────────────────────
enum _EnquiryType {
  partnership,
  investment,
  collaboration,
  career,
  general,
}

extension _EnquiryTypeLabel on _EnquiryType {
  String get label {
    switch (this) {
      case _EnquiryType.partnership:   return 'Partnership Enquiry';
      case _EnquiryType.investment:    return 'Investment Enquiry';
      case _EnquiryType.collaboration: return 'Business Collaboration';
      case _EnquiryType.career:        return 'Career Enquiry';
      case _EnquiryType.general:       return 'General Enquiry';
    }
  }

  String get description {
    switch (this) {
      case _EnquiryType.partnership:   return 'Collaborate and\nbuild together';
      case _EnquiryType.investment:    return 'Explore investment\nopportunities';
      case _EnquiryType.collaboration: return 'Discuss business\nand industry solutions';
      case _EnquiryType.career:        return 'Know more about\njob opportunities';
      case _EnquiryType.general:       return 'Any other questions\nor information';
    }
  }

  IconData get icon {
    switch (this) {
      case _EnquiryType.partnership:   return Icons.handshake_outlined;
      case _EnquiryType.investment:    return Icons.trending_up_rounded;
      case _EnquiryType.collaboration: return Icons.business_center_outlined;
      case _EnquiryType.career:        return Icons.work_outline_rounded;
      case _EnquiryType.general:       return Icons.info_outline_rounded;
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// Contact page root
// ─────────────────────────────────────────────────────────────────────────────
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  _EnquiryType? _selectedEnquiry;

  void _selectEnquiry(_EnquiryType t) {
    setState(() => _selectedEnquiry = t);
    // Scroll to form — handled by GlobalKey
    _formKey.currentContext?.let((ctx) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
    });
  }

  final _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'contact'),
            ),
          ),
          SliverToBoxAdapter(
            child: _ContactHero(
              onEnquiry: () => _formKey.currentContext?.let((ctx) {
                Scrollable.ensureVisible(ctx,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut);
              }),
            ),
          ),
          SliverToBoxAdapter(
            child: _QuickContactBar(
              onSchedule: () => _formKey.currentContext?.let((ctx) {
                Scrollable.ensureVisible(ctx,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut);
              }),
            ),
          ),
          SliverToBoxAdapter(
            child: _EnquiryCategories(onSelect: _selectEnquiry),
          ),
          SliverToBoxAdapter(
            child: _OfficeAndForm(
              key: _formKey,
              selectedEnquiry: _selectedEnquiry,
            ),
          ),
          SliverToBoxAdapter(
            child: _ContactCTA(
              onEnquiry: () => _formKey.currentContext?.let((ctx) {
                Scrollable.ensureVisible(ctx,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut);
              }),
            ),
          ),
          const SliverToBoxAdapter(child: AppFooter()),
        ],
      ),
    );
  }
}

// ─── SliverPersistentHeader delegate (same pattern as HomePage) ───────────────
class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;

  @override double get minExtent => AppTheme.headerHeight;
  @override double get maxExtent => AppTheme.headerHeight;

  @override
  Widget build(BuildContext ctx, double shrinkOffset, bool overlapsContent) =>
      child;

  @override
  bool shouldRebuild(_HeaderDelegate old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// § A  HERO SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _ContactHero extends StatelessWidget {
  const _ContactHero({required this.onEnquiry});
  final VoidCallback onEnquiry;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    if (isMobile) {
      final w = MediaQuery.of(context).size.width;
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
              child: _HeroText(onEnquiry: onEnquiry),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 500,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image — anchor building on the left so text sits over dark sky on right
          Image.asset(
            _kHeroBg,
            fit: BoxFit.cover,
            alignment: Alignment.centerLeft,
            errorBuilder: (ctx, err, stack) =>
                Container(color: AppTheme.navyDark),
          ),
          // Content aligned to right side inside maxContentWidth
          Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 56,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 580),
                    child: _HeroContentDesktop(onEnquiry: onEnquiry),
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

class _HeroContentDesktop extends StatelessWidget {
  const _HeroContentDesktop({required this.onEnquiry});
  final VoidCallback onEnquiry;

  @override
  Widget build(BuildContext context) {
    return _HeroText(onEnquiry: onEnquiry);
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.onEnquiry});
  final VoidCallback onEnquiry;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Eyebrow
        Row(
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
              'CONTACT US',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: isMobile ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Headline
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: isMobile ? 29 : 56,
              fontWeight: FontWeight.w800,
              height: 1.15,
              letterSpacing: -0.5,
            ),
            children: const [
              TextSpan(
                text: 'Get in Touch with\n',
                style: TextStyle(color: AppTheme.white),
              ),
              TextSpan(
                text: 'MCKTECHNICA',
                style: TextStyle(color: AppTheme.orange),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'We are here to answer your questions, explore opportunities '
          'and discuss how we can work together to create real impact.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 19.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFFC4D2E4),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 22),
        if (isMobile)
          Row(
            children: [
              Expanded(
                child: _HeroButton(
                  label: 'Send an Enquiry',
                  filled: true,
                  expand: true,
                  onTap: onEnquiry,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _HeroButton(
                  label: 'Explore Partnerships',
                  filled: false,
                  expand: true,
                  onTap: () => context.go('/investment-partnerships'),
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: 14,
            runSpacing: 10,
            children: [
              _HeroButton(
                label: 'Send an Enquiry',
                filled: true,
                onTap: onEnquiry,
              ),
              _HeroButton(
                label: 'Explore Partnerships',
                filled: false,
                onTap: () => context.go('/investment-partnerships'),
              ),
            ],
          ),
      ],
    );
  }
}

class _HeroButton extends StatefulWidget {
  const _HeroButton({
    required this.label,
    required this.filled,
    required this.onTap,
    this.expand = false,
  });
  final String label;
  final bool filled;
  final VoidCallback onTap;
  final bool expand;

  @override
  State<_HeroButton> createState() => _HeroButtonState();
}

class _HeroButtonState extends State<_HeroButton> {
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
          duration: const Duration(milliseconds: 150),
          padding: EdgeInsets.symmetric(
            horizontal: widget.expand ? 10 : (isMobile ? 16 : 24),
            vertical: isMobile ? 10.5 : 13,
          ),
          decoration: BoxDecoration(
            color: widget.filled
                ? (_hov ? AppTheme.orangeLight : AppTheme.orange)
                : const Color(0x66060F1E),
            border: Border.all(
              color: widget.filled
                  ? Colors.transparent
                  : (_hov ? AppTheme.orangeLight : AppTheme.white),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: widget.expand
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
                    fontSize: widget.expand ? 12 : (isMobile ? 13 : 15.5),
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white,
                    letterSpacing: widget.expand ? 0.1 : 0.2,
                  ),
                ),
              ),
              SizedBox(width: widget.expand ? 5 : 6),
              Icon(Icons.arrow_forward_rounded,
                  color: AppTheme.white, size: widget.expand ? 13 : (isMobile ? 14 : 15)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § B  QUICK CONTACT BAR
// ─────────────────────────────────────────────────────────────────────────────
class _QuickContactBar extends StatelessWidget {
  const _QuickContactBar({required this.onSchedule});
  final VoidCallback onSchedule;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final isTablet = AppTheme.isTablet(context);

    final options = [
      _QuickOption(
        faIcon: FontAwesomeIcons.envelope,
        title: 'Email Us',
        value: _kEmail,
        onTap: () => _launch('mailto:$_kEmail'),
      ),
      _QuickOption(
        faIcon: FontAwesomeIcons.phone,
        title: 'Call Us',
        value: _kPhone,
        onTap: () => _launch('tel:$_kPhone'),
      ),
      _QuickOption(
        faIcon: FontAwesomeIcons.whatsapp,
        title: 'WhatsApp',
        value: _kPhone,
        onTap: () => _launch('https://wa.me/$_kWhatsApp'),
      ),
      _QuickOption(
        faIcon: FontAwesomeIcons.calendarCheck,
        title: 'Book a Meeting',
        value: 'Schedule a discussion\nwith our team',
        onTap: onSchedule,
      ),
    ];

    return Container(
      width: double.infinity,
      color: AppTheme.white,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFFE2E8F0), width: 1),
            bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 48,
                vertical: isMobile ? 24 : 28,
              ),
              child: isMobile
                  ? _QuickBarMobile(options: options)
                  : _QuickBarDesktop(options: options, isTablet: isTablet),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickBarDesktop extends StatelessWidget {
  const _QuickBarDesktop({required this.options, required this.isTablet});
  final List<_QuickOption> options;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left label
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 3, height: 28,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'Quick',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0A1628),
              ),
            ),
            Text(
              'Contact Options',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0A1628),
              ),
            ),
          ],
        ),
        const SizedBox(width: 32),
        Container(width: 1, height: 48, color: const Color(0xFFE2E8F0)),
        const SizedBox(width: 32),
        Expanded(
          child: isTablet
              ? Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _QuickTile(option: options[0])),
                        const SizedBox(width: 16),
                        Expanded(child: _QuickTile(option: options[1])),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(child: _QuickTile(option: options[2])),
                        const SizedBox(width: 16),
                        Expanded(child: _QuickTile(option: options[3])),
                      ],
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: options
                      .map((o) => Expanded(child: _QuickTile(option: o)))
                      .toList(),
                ),
        ),
      ],
    );
  }
}

class _QuickBarMobile extends StatelessWidget {
  const _QuickBarMobile({required this.options});
  final List<_QuickOption> options;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Quick Contact Options',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0A1628),
          ),
        ),
        const SizedBox(height: 14),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _QuickMobileCard(option: options[0])),
              const SizedBox(width: 10),
              Expanded(child: _QuickMobileCard(option: options[1])),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _QuickMobileCard(option: options[2])),
              const SizedBox(width: 10),
              Expanded(child: _QuickMobileCard(option: options[3])),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickMobileCard extends StatelessWidget {
  const _QuickMobileCard({required this.option});
  final _QuickOption option;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: option.onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppTheme.orange.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: FaIcon(
                  option.faIcon,
                  color: AppTheme.orange,
                  size: 15,
                ),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    option.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0A1628),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11,
                      color: Color(0xFF5A6880),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickOption {
  const _QuickOption({
    required this.faIcon,
    required this.title,
    required this.value,
    required this.onTap,
  });
  final FaIconData    faIcon;
  final String        title;
  final String        value;
  final VoidCallback  onTap;
}

class _QuickTile extends StatefulWidget {
  const _QuickTile({required this.option});
  final _QuickOption option;

  @override
  State<_QuickTile> createState() => _QuickTileState();
}

class _QuickTileState extends State<_QuickTile> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.option.onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: AppTheme.isMobile(context) ? 40 : 48,
              height: AppTheme.isMobile(context) ? 40 : 48,
              decoration: BoxDecoration(
                color: _hov
                    ? AppTheme.orange.withValues(alpha: 0.12)
                    : const Color(0xFFF4F5F7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: FaIcon(
                  widget.option.faIcon,
                  color: _hov ? AppTheme.orange : const Color(0xFF5A6880),
                  size: AppTheme.isMobile(context) ? 17 : 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.option.title,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: AppTheme.isMobile(context) ? 13 : 15,
                      fontWeight: FontWeight.w700,
                      color: _hov ? AppTheme.orange : const Color(0xFF0A1628),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.option.value,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: AppTheme.isMobile(context) ? 12 : 14,
                      color: const Color(0xFF5A6880),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _launch(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § C  CORPORATE OFFICE + ENQUIRY FORM
// ─────────────────────────────────────────────────────────────────────────────
class _OfficeAndForm extends StatelessWidget {
  const _OfficeAndForm({super.key, required this.selectedEnquiry});
  final _EnquiryType? selectedEnquiry;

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
              vertical: isMobile ? 40 : 56,
            ),
            child: isMobile
                ? Column(
                    children: [
                      const _OfficePanel(),
                      const SizedBox(height: 32),
                      _EnquiryForm(selectedEnquiry: selectedEnquiry),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(flex: 42, child: _OfficePanel()),
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 58,
                        child: _EnquiryForm(selectedEnquiry: selectedEnquiry),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ── Left: Corporate Office panel ──────────────────────────────────────────────
class _OfficePanel extends StatelessWidget {
  const _OfficePanel();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Eyebrow
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20, height: 3,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'OUR OFFICE',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: AppTheme.isMobile(context) ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Corporate Office',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 28 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0A1628),
            letterSpacing: -0.3,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Connect with us at our registered office or corporate location in Guwahati, Assam.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 14 : 17.5,
            color: const Color(0xFF5A6880),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 28),

        // Office details cards
        _OfficeDetailRow(
          icon: Icons.location_on_outlined,
          title: 'Registered Office',
          lines: const [
            'MCKTECHNICA Private Limited',
            'Guwahati, Assam – 781014, India',
          ],
        ),
        const SizedBox(height: 16),
        _OfficeDetailRow(
          icon: Icons.business_outlined,
          title: 'Corporate Office',
          lines: const ['Guwahati, Assam – 781014, India'],
        ),
        const SizedBox(height: 16),
        _OfficeDetailRow(
          icon: Icons.access_time_outlined,
          title: 'Office Hours',
          lines: const [
            'Mon – Fri: 10:00 AM – 6:00 PM',
            '(Saturday, Sunday & Public Holidays: Closed)',
          ],
        ),

        const SizedBox(height: 24),

        // Map embed — Google Maps iframe via HtmlElementView (web only)
        // Real location: MCKTECHNICA PRIVATE LIMITED, Guwahati
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 200,
            child: _GoogleMapEmbed(),
          ),
        ),

        const SizedBox(height: 16),

        // Map action buttons
        Row(
          children: [
            _MapButton(
              icon: Icons.map_outlined,
              label: 'View on Google Maps',
              onTap: () => _launch(_kMapsUrl),
            ),
            const SizedBox(width: 12),
            _MapButton(
              icon: Icons.directions_rounded,
              label: 'Get Directions',
              onTap: () => _launch(_kDirections),
            ),
          ],
        ),
      ],
    );
  }
}

class _OfficeDetailRow extends StatelessWidget {
  const _OfficeDetailRow({
    required this.icon,
    required this.title,
    required this.lines,
  });
  final IconData icon;
  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppTheme.isMobile(context) ? 36 : 44,
          height: AppTheme.isMobile(context) ? 36 : 44,
          decoration: BoxDecoration(
            color: AppTheme.orange.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.orange, size: AppTheme.isMobile(context) ? 18 : 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 13.5 : 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0A1628),
                ),
              ),
              const SizedBox(height: 2),
              ...lines.map(
                (l) => Text(
                  l,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: AppTheme.isMobile(context) ? 13 : 15,
                    color: const Color(0xFF5A6880),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MapButton extends StatefulWidget {
  const _MapButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  State<_MapButton> createState() => _MapButtonState();
}

class _MapButtonState extends State<_MapButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orange : AppTheme.white,
            border: Border.all(
              color: _hov ? AppTheme.orange : const Color(0xFFD0D8E4),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon,
                  size: 15,
                  color: _hov ? AppTheme.white : const Color(0xFF5A6880)),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _hov ? AppTheme.white : const Color(0xFF0A1628),
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.open_in_new_rounded,
                  size: 12,
                  color: _hov ? AppTheme.white : const Color(0xFF8898AA)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Right: Enquiry Form ───────────────────────────────────────────────────────
class _EnquiryForm extends StatefulWidget {
  const _EnquiryForm({required this.selectedEnquiry});
  final _EnquiryType? selectedEnquiry;

  @override
  State<_EnquiryForm> createState() => _EnquiryFormState();
}

class _EnquiryFormState extends State<_EnquiryForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl    = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl     = TextEditingController();

  _EnquiryType? _enquiryType;
  int _msgLen = 0;
  bool _submitting = false;
  bool _submitted  = false;
  String? _errorMsg;
  final List<_AttachedPdf> _attachments = [];

  static const int _msgMax = 1000;
  static const int _maxFileBytes = 10 * 1024 * 1024; // 10 MB
  static const int _maxFiles = 5;

  @override
  void initState() {
    super.initState();
    _enquiryType = widget.selectedEnquiry;
    _msgCtrl.addListener(() {
      setState(() => _msgLen = _msgCtrl.text.length);
    });
  }

  @override
  void didUpdateWidget(_EnquiryForm old) {
    super.didUpdateWidget(old);
    if (widget.selectedEnquiry != old.selectedEnquiry &&
        widget.selectedEnquiry != null) {
      setState(() => _enquiryType = widget.selectedEnquiry);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  void _pickPdfFiles() {
    if (!kIsWeb) return;
    final input = web.HTMLInputElement()
      ..type = 'file'
      ..accept = '.pdf,application/pdf'
      ..multiple = true;

    input.onChange.listen((_) {
      final files = input.files;
      if (files == null || files.length == 0) return;

      String? validationError;
      final added = <_AttachedPdf>[];

      for (int i = 0; i < files.length; i++) {
        final f = files.item(i);
        if (f == null) continue;
        final isPdf = f.name.toLowerCase().endsWith('.pdf') ||
            f.type == 'application/pdf';
        if (!isPdf) {
          validationError = 'Only PDF files are supported.';
          continue;
        }
        if (f.size > _maxFileBytes) {
          validationError = '${f.name} exceeds the 10 MB limit.';
          continue;
        }
        if (_attachments.length + added.length >= _maxFiles) {
          validationError = 'You can attach up to $_maxFiles PDF files.';
          break;
        }
        final alreadyAdded = _attachments.any(
              (a) => a.name == f.name && a.sizeBytes == f.size,
            ) ||
            added.any((a) => a.name == f.name && a.sizeBytes == f.size);
        if (!alreadyAdded) {
          added.add(_AttachedPdf(name: f.name, sizeBytes: f.size));
        }
      }

      if (mounted) {
        setState(() {
          _attachments.addAll(added);
          _errorMsg = validationError;
        });
      }
    });

    input.click();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _submitting = true;
      _errorMsg   = null;
    });

    // ── BACKEND INTEGRATION REQUIRED ────────────────────────────────────────
    // Replace the simulated delay below with an actual HTTP POST to your
    // backend endpoint or a Firebase / Supabase call.
    //
    // Payload:
    //   {
    //     "name":       _nameCtrl.text,
    //     "email":      _emailCtrl.text,
    //     "phone":      _phoneCtrl.text,
    //     "enquiryType": _enquiryType?.label,
    //     "subject":    _subjectCtrl.text,
    //     "message":    _msgCtrl.text,
    //   }
    //
    // On success → setState(() { _submitted = true; _submitting = false; });
    // On failure → setState(() { _errorMsg = 'Server error...'; _submitting = false; });
    // ─────────────────────────────────────────────────────────────────────────
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() {
        _submitting = false;
        _submitted  = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.navyDark,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(28),
      child: _submitted ? _buildSuccessView() : _buildFormView(),
    );
  }

  Widget _buildSuccessView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            color: AppTheme.orange.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_rounded,
              color: AppTheme.orange, size: 32),
        ),
        const SizedBox(height: 20),
        const Text(
          'Enquiry Submitted!',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _attachments.isEmpty
              ? 'Thank you for reaching out. Our team will review your enquiry and get back to you within 1–2 business days.'
              : 'Thank you for reaching out with ${_attachments.length} attached PDF${_attachments.length == 1 ? '' : 's'}. Our team will review your enquiry and get back to you within 1–2 business days.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14,
            color: Color(0xFF8898B2),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 28),
        _SubmitButton(
          label: 'Submit Another Enquiry',
          loading: false,
          onTap: () => setState(() {
            _submitted = false;
            _nameCtrl.clear();
            _emailCtrl.clear();
            _phoneCtrl.clear();
            _subjectCtrl.clear();
            _msgCtrl.clear();
            _enquiryType = null;
            _attachments.clear();
          }),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildFormView() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 18, height: 3,
                decoration: BoxDecoration(
                  color: AppTheme.orange,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'SEND US A MESSAGE',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 11 : 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.orange,
                  letterSpacing: 1.6,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Enquiry Form',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: AppTheme.isMobile(context) ? 24 : 32,
              fontWeight: FontWeight.w800,
              color: AppTheme.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Share your details and our team will get back to you shortly.',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: AppTheme.isMobile(context) ? 13.5 : 16,
              color: const Color(0xFF8898B2),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // Row 1: Full Name + Email
          _FormRow(children: [
            _FormField(
              controller: _nameCtrl,
              label: 'Full Name',
              hint: 'Full Name',
              icon: Icons.person_outline_rounded,
              required: true,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Name is required';
                if (v.trim().length < 2) return 'Enter a valid name';
                return null;
              },
            ),
            _FormField(
              controller: _emailCtrl,
              label: 'Email Address',
              hint: 'Email Address',
              icon: Icons.email_outlined,
              required: true,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Email is required';
                final emailRe = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                if (!emailRe.hasMatch(v.trim())) return 'Enter a valid email';
                return null;
              },
            ),
          ]),
          const SizedBox(height: 14),

          // Row 2: Phone + Enquiry Type
          _FormRow(children: [
            _FormField(
              controller: _phoneCtrl,
              label: 'Phone Number',
              hint: 'Phone Number',
              icon: Icons.phone_outlined,
              required: true,
              keyboardType: TextInputType.phone,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Phone is required';
                if (v.trim().length < 7) return 'Enter a valid phone number';
                return null;
              },
            ),
            _EnquiryDropdown(
              value: _enquiryType,
              onChanged: (t) => setState(() => _enquiryType = t),
            ),
          ]),
          const SizedBox(height: 14),

          // Subject — full width
          _FormField(
            controller: _subjectCtrl,
            label: 'Subject',
            hint: 'Subject',
            icon: Icons.subject_rounded,
            required: true,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Subject is required';
              return null;
            },
          ),
          const SizedBox(height: 14),

          // Message — full width, multiline
          _MessageField(
            controller: _msgCtrl,
            length: _msgLen,
            max: _msgMax,
          ),

          const SizedBox(height: 14),

          // Attachments — resume / required PDFs
          _AttachmentField(
            attachments: _attachments,
            onAdd: _pickPdfFiles,
            onRemove: (idx) => setState(() {
              _attachments.removeAt(idx);
              _errorMsg = null;
            }),
          ),

          const SizedBox(height: 20),

          if (_errorMsg != null) ...[
            Text(
              _errorMsg!,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                color: Color(0xFFFF6B6B),
              ),
            ),
            const SizedBox(height: 10),
          ],

          _SubmitButton(
            label: 'Submit Enquiry',
            loading: _submitting,
            onTap: _submit,
          ),

          const SizedBox(height: 14),

          // Privacy note
          Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.lock_outline_rounded,
                  color: Color(0xFF5A6880), size: 13),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Your information is secure and will be used only to respond to your enquiry.',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 11.5,
                    color: Color(0xFF5A6880),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Form helpers ──────────────────────────────────────────────────────────────
class _FormRow extends StatelessWidget {
  const _FormRow({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    if (isMobile) {
      return Column(
        children: [
          children[0],
          const SizedBox(height: 14),
          children[1],
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: children[0]),
        const SizedBox(width: 14),
        Expanded(child: children[1]),
      ],
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.required = false,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool required;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 15,
        color: AppTheme.white,
      ),
      validator: validator,
      decoration: _inputDeco(hint, icon, required),
    );
  }
}

class _EnquiryDropdown extends StatelessWidget {
  const _EnquiryDropdown({required this.value, required this.onChanged});
  final _EnquiryType? value;
  final ValueChanged<_EnquiryType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<_EnquiryType>(
      initialValue: value,
      dropdownColor: AppTheme.navyMid,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 15,
        color: AppTheme.white,
      ),
      icon: const Icon(Icons.keyboard_arrow_down_rounded,
          color: Color(0xFF5A6880)),
      decoration: _inputDeco('Enquiry Type', Icons.tune_rounded, true),
      validator: (v) => v == null ? 'Select an enquiry type' : null,
      items: _EnquiryType.values
          .map((t) => DropdownMenuItem(
                value: t,
                child: Text(t.label),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _MessageField extends StatelessWidget {
  const _MessageField({
    required this.controller,
    required this.length,
    required this.max,
  });
  final TextEditingController controller;
  final int length;
  final int max;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextFormField(
          controller: controller,
          maxLines: 5,
          maxLength: max,
          buildCounter: (_, {required currentLength, required isFocused, maxLength}) =>
              const SizedBox.shrink(),
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 15,
            color: AppTheme.white,
          ),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'Message is required';
            if (v.trim().length < 10) return 'Please provide more detail';
            return null;
          },
          decoration: _inputDeco('Your Message', Icons.chat_bubble_outline_rounded, true, multiline: true),
        ),
        const SizedBox(height: 4),
        Text(
          '$length / $max',
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 11,
            color: Color(0xFF5A6880),
          ),
        ),
      ],
    );
  }
}

InputDecoration _inputDeco(String hint, IconData icon, bool required, {bool multiline = false}) {
  return InputDecoration(
    hintText: required ? '$hint *' : hint,
    hintStyle: const TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: 14.5,
      color: Color(0xFF5A6880),
    ),
    prefixIcon: Padding(
      padding: EdgeInsets.only(
        left: 14,
        right: 10,
        top: multiline ? 14 : 0,
        bottom: 0,
      ),
      child: Icon(icon, color: const Color(0xFF5A6880), size: 18),
    ),
    prefixIconConstraints: multiline
        ? const BoxConstraints(minWidth: 0, minHeight: 0)
        : null,
    alignLabelWithHint: multiline,
    filled: true,
    fillColor: const Color(0xFF0D1E35),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFF1E3050), width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFF1E3050), width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppTheme.orange, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFFF6B6B), width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFFF6B6B), width: 1.5),
    ),
    errorStyle: const TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: 11,
      color: Color(0xFFFF6B6B),
    ),
  );
}

class _AttachedPdf {
  const _AttachedPdf({required this.name, required this.sizeBytes});
  final String name;
  final int sizeBytes;

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(0)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class _AttachmentField extends StatefulWidget {
  const _AttachmentField({
    required this.attachments,
    required this.onAdd,
    required this.onRemove,
  });

  final List<_AttachedPdf> attachments;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;

  @override
  State<_AttachmentField> createState() => _AttachmentFieldState();
}

class _AttachmentFieldState extends State<_AttachmentField> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 12 : 14),
      decoration: BoxDecoration(
        color: const Color(0xFF10203A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _hov
              ? AppTheme.orange.withValues(alpha: 0.65)
              : const Color(0xFF1E3554),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Attach Resume / Required PDFs',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 13 : 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Optional • PDF only, max 10 MB each (up to 5 files)',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 11 : 12,
                        color: const Color(0xFF8898B2),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hov = true),
                onExit: (_) => setState(() => _hov = false),
                child: GestureDetector(
                  onTap: widget.onAdd,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: _hov
                          ? AppTheme.orange
                          : AppTheme.orange.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.orange.withValues(alpha: 0.7),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.attach_file_rounded,
                          size: 15,
                          color: _hov ? AppTheme.white : AppTheme.orange,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Add PDF',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _hov ? AppTheme.white : AppTheme.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (widget.attachments.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.attachments.asMap().entries.map((e) {
                final file = e.value;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1628),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFF233B5E),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.picture_as_pdf_outlined,
                        color: AppTheme.orange,
                        size: 16,
                      ),
                      const SizedBox(width: 7),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isMobile ? 160 : 220,
                        ),
                        child: Text(
                          file.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        file.formattedSize,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11,
                          color: Color(0xFF8898B2),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: () => widget.onRemove(e.key),
                        child: const MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: Icon(
                            Icons.close_rounded,
                            size: 15,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _SubmitButton extends StatefulWidget {
  const _SubmitButton({
    required this.label,
    required this.loading,
    required this.onTap,
  });
  final String label;
  final bool loading;
  final VoidCallback onTap;

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.loading
          ? SystemMouseCursors.basic
          : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.loading ? null : widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color: widget.loading
                ? AppTheme.orange.withValues(alpha: 0.6)
                : (_hov ? AppTheme.orangeLight : AppTheme.orange),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: widget.loading
                ? const SizedBox(
                    width: 20, height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(AppTheme.white),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.send_rounded,
                          color: AppTheme.white, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        widget.label,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded,
                          color: AppTheme.white, size: 15),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § D  ENQUIRY CATEGORIES
// ─────────────────────────────────────────────────────────────────────────────
class _EnquiryCategories extends StatelessWidget {
  const _EnquiryCategories({required this.onSelect});
  final ValueChanged<_EnquiryType> onSelect;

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
              vertical: isMobile ? 36 : 56,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _CatEyebrow(),
                          SizedBox(height: 8),
                          _CatHeading(),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          _CatEyebrow(),
                          SizedBox(width: 24),
                          _CatHeading(),
                        ],
                      ),
                const SizedBox(height: 28),
                // Cards grid
                LayoutBuilder(
                  builder: (ctx, constraints) {
                    if (isMobile) {
                      final cardW = (constraints.maxWidth - 12) / 2;
                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: _EnquiryType.values
                            .map((t) => SizedBox(
                                  width: cardW,
                                  height: 146,
                                  child: _CategoryCard(
                                    type: t,
                                    onTap: () => onSelect(t),
                                  ),
                                ))
                            .toList(),
                      );
                    }
                    if (constraints.maxWidth < 900) {
                      final cardW = (constraints.maxWidth - 24) / 3;
                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: _EnquiryType.values
                            .map((t) => SizedBox(
                                  width: cardW,
                                  child: _CategoryCard(
                                    type: t,
                                    onTap: () => onSelect(t),
                                  ),
                                ))
                            .toList(),
                      );
                    }
                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _EnquiryType.values
                            .map((t) => Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: t == _EnquiryType.general
                                          ? 0
                                          : 12,
                                    ),
                                    child: _CategoryCard(
                                      type: t,
                                      onTap: () => onSelect(t),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CatEyebrow extends StatelessWidget {
  const _CatEyebrow();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20, height: 3,
          decoration: BoxDecoration(
            color: AppTheme.orange,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'ENQUIRY CATEGORIES',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: AppTheme.isMobile(context) ? 11.5 : 14.5,
            fontWeight: FontWeight.w700,
            color: AppTheme.orange,
            letterSpacing: 1.8,
          ),
        ),
      ],
    );
  }
}

class _CatHeading extends StatelessWidget {
  const _CatHeading();
  @override
  Widget build(BuildContext context) {
    return Text(
      'How We Can Help You?',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: AppTheme.isMobile(context) ? 26 : 38,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF0A1628),
        letterSpacing: -0.3,
        height: 1.2,
      ),
    );
  }
}

class _CategoryCard extends StatefulWidget {
  const _CategoryCard({required this.type, required this.onTap});
  final _EnquiryType type;
  final VoidCallback onTap;

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: double.infinity,
          padding: EdgeInsets.all(AppTheme.isMobile(context) ? 14 : 20),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orange : AppTheme.white,
            border: Border.all(
              color: _hov ? AppTheme.orange : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: _hov
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.20),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                widget.type.icon,
                size: AppTheme.isMobile(context) ? 28 : 36,
                color: _hov ? AppTheme.white : AppTheme.orange,
              ),
              const SizedBox(height: 10),
              Text(
                widget.type.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 13.5 : 16.5,
                  fontWeight: FontWeight.w700,
                  color: _hov ? AppTheme.white : const Color(0xFF0A1628),
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.type.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: AppTheme.isMobile(context) ? 12 : 14,
                  color: _hov ? AppTheme.white.withValues(alpha: 0.85) : const Color(0xFF5A6880),
                  height: 1.45,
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
// § E  CLOSING CTA
// ─────────────────────────────────────────────────────────────────────────────
class _ContactCTA extends StatelessWidget {
  const _ContactCTA({required this.onEnquiry});
  final VoidCallback onEnquiry;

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
                    ? _CTAMobile(onEnquiry: onEnquiry)
                    : _CTADesktop(onEnquiry: onEnquiry),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CTADesktop extends StatelessWidget {
  const _CTADesktop({required this.onEnquiry});
  final VoidCallback onEnquiry;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          flex: 40,
          child: Text(
            "Let's Connect\nand Create Impact",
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
            "Whether you're an investor, partner, business collaborator, potential team member or simply want to know more about our work, we'd be happy to hear from you.",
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
        _CTAButton(onTap: onEnquiry),
      ],
    );
  }
}

class _CTAMobile extends StatelessWidget {
  const _CTAMobile({required this.onEnquiry});
  final VoidCallback onEnquiry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Let's Connect\nand Create Impact",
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
          "Whether you're an investor, partner or simply want to know more, we'd be happy to hear from you.",
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14,
            color: Color(0xFFD6E2F0),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        _CTAButton(onTap: onEnquiry),
      ],
    );
  }
}

class _CTAButton extends StatefulWidget {
  const _CTAButton({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_CTAButton> createState() => _CTAButtonState();
}

class _CTAButtonState extends State<_CTAButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'Get in Touch Today',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white,
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, color: AppTheme.white, size: 15),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Google Maps Embed ────────────────────────────────────────────────────────
// Uses HtmlElementView on web; falls back to a tappable placeholder on other
// platforms (desktop, mobile native — not expected for this web-only project).
const _kMapIframeSrc =
    'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d14325.728036334614'
    '!2d91.64446167349853!3d26.150056445189076!2m3!1f0!2f0!3f0!3m2!1i1024'
    '!2i768!4f13.1!3m3!1m2!1s0x375a5b007fe2cd15%3A0x476d482c3b9884c8'
    '!2sMCKTECHNICA%20PRIVATE%20LIMITED!5e0!3m2!1sen!2sin!4v1795429874733'
    '!5m2!1sen!2sin';

class _GoogleMapEmbed extends StatefulWidget {
  const _GoogleMapEmbed();

  @override
  State<_GoogleMapEmbed> createState() => _GoogleMapEmbedState();
}

class _GoogleMapEmbedState extends State<_GoogleMapEmbed> {
  late final String _viewId;

  @override
  void initState() {
    super.initState();
    _viewId = 'mck-map-${DateTime.now().millisecondsSinceEpoch}';

    if (kIsWeb) {
      // Register an iframe element with the platform view factory
      // ignore: undefined_prefixed_name
      ui_web.platformViewRegistry.registerViewFactory(_viewId, (int viewId) {
        final iframe = web.HTMLIFrameElement()
          ..src = _kMapIframeSrc
          ..style.border = 'none'
          ..style.width  = '100%'
          ..style.height = '100%'
          ..allowFullscreen = true
          ..setAttribute('loading', 'lazy')
          ..setAttribute(
              'referrerpolicy', 'strict-origin-when-cross-origin');
        return iframe;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return HtmlElementView(viewType: _viewId);
    }
    // Non-web fallback (not expected for this project)
    return GestureDetector(
      onTap: () => _launch(_kMapsUrl),
      child: Container(
        color: const Color(0xFFE8ECF0),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.map_outlined, color: Color(0xFFB0BEC8), size: 40),
              SizedBox(height: 8),
              Text(
                'MCKTECHNICA Corporate Office\nGuwahati, Assam – 781014',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12,
                  color: Color(0xFF8898AA),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Dart extension helper ────────────────────────────────────────────────────
extension _Let<T> on T {
  R let<R>(R Function(T) block) => block(this);
}
