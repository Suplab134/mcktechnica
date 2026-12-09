import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset ──────────────────────────────────────────────────────────
const _kTechBg = 'assets/images/Futuristic AI Microchip Circuitboard.webp';
const _kMobileTechBg = 'assets/images/Glowing AI Chip Circuitry.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// Technology & Innovation section.
///
/// The AI processor image covers the ENTIRE section background (BoxFit.cover).
/// A dark navy overlay is placed on top so the text remains readable.
/// All text content is centred over the full-width image.
///
/// Desktop / Tablet: single content column centred on the image.
/// Mobile: same — image behind, text on top.
// ─────────────────────────────────────────────────────────────────────────────
class TechnologySection extends StatelessWidget {
  const TechnologySection({super.key});

  static const _techs = [
    _Tech(icon: Icons.psychology_outlined,     name: 'AI',           label: 'Artificial\nIntelligence'),
    _Tech(icon: Icons.hub_outlined,            name: 'Blockchain',   label: 'Distributed\nSystems'),
    _Tech(icon: Icons.blur_circular_outlined,  name: 'Quantum',      label: 'Computing'),
    _Tech(icon: Icons.verified_user_outlined,  name: 'Cybersecurity',label: 'Digital Trust &\nSecurity'),
    _Tech(icon: Icons.account_balance_outlined,name: 'FinTech',      label: 'Financial\nTechnology'),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w        = constraints.maxWidth;
        final isMobile = w < AppTheme.mobileBreakpoint;

        if (isMobile) {
          return SizedBox(
            width: double.infinity,
            child: Stack(
              fit: StackFit.loose,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    _kMobileTechBg,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0.0, 0.25),
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: const Color(0xFF060D1A)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.48, 1.0],
                        colors: [
                          Color(0x99060D1A),
                          Color(0xBA060D1A),
                          Color(0xDF060D1A),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 40, 18, 42),
                  child: _TechContent(techs: _techs),
                ),
              ],
            ),
          );
        }

        // Responsive minimum height for Tablet & Desktop so larger typography always breathes
        final double minH = (w * 0.42).clamp(460.0, 600.0);

        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: minH),
          child: SizedBox(
            width: double.infinity,
            child: Stack(
              fit: StackFit.loose,
              children: [
                // ── 1. Full-width AI chip image — entire background ─────
                Positioned.fill(
                  child: Image.asset(
                    _kTechBg,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: const Color(0xFF060D1A)),
                  ),
                ),

                // ── 2. Dark overlay — reduced opacity so image shows through ──
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0.0, 0.42, 1.0],
                        colors: [
                          Color(0x88060D1A),
                          Color(0x77060D1A),
                          Color(0xCC060D1A),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── 3. Content — right column over full-bleed background ──
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w < AppTheme.tabletBreakpoint ? 32 : 40,
                    vertical: 56,
                  ),
                  child: _DesktopRow(techs: _techs),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop — text in the right ~58 % so the chip image shows on the left
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopRow extends StatelessWidget {
  const _DesktopRow({required this.techs});
  final List<_Tech> techs;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left spacer — lets the chip art breathe on the left
        const Expanded(flex: 32, child: SizedBox()),
        // Right content column spanning cleanly to the right margin
        Expanded(
          flex: 68,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: _TechContent(techs: techs),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Content: eyebrow → heading → description → tech items → CTA
// ─────────────────────────────────────────────────────────────────────────────
class _TechContent extends StatelessWidget {
  const _TechContent({required this.techs});
  final List<_Tech> techs;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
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
              'TECHNOLOGY & INNOVATION',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: isMobile ? 11.5 : 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        if (isMobile)
          const Text(
            'Exploring Technologies That\nShape What Comes Next.',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: AppTheme.white,
              height: 1.18,
              letterSpacing: -0.3,
            ),
          )
        else
          const FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'Exploring Technologies That Shape What Comes Next.',
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: AppTheme.white,
                height: 1.18,
                letterSpacing: -0.3,
              ),
            ),
          ),

        const SizedBox(height: 16),

        Text(
          'Present the technology domains that inform MCKTECHNICA\'s '
          'interests and future direction.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 14 : 18.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFFBAC8DC),
            height: 1.6,
          ),
        ),

        const SizedBox(height: 28),

        _TechItemsRow(techs: techs, isMobile: isMobile),

        const SizedBox(height: 28),

        _ExploreCTA(compact: isMobile),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Five technology items
// ─────────────────────────────────────────────────────────────────────────────
class _TechItemsRow extends StatelessWidget {
  const _TechItemsRow({required this.techs, required this.isMobile});
  final List<_Tech> techs;
  final bool        isMobile;

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      final children = <Widget>[];
      for (int i = 0; i < techs.length; i++) {
        if (i > 0) {
          children.add(
            Container(
              width: 1,
              height: 54,
              color: const Color(0xFF263B59),
            ),
          );
        }
        final t = techs[i];
        children.add(
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(t.icon, color: AppTheme.orange, size: 28),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      t.name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.white,
                        height: 1.15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFB4C4DA),
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 560) {
          return Wrap(
            spacing: 24,
            runSpacing: 20,
            children: techs.map((t) => _TechItem(tech: t)).toList(),
          );
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: techs.map((t) => _TechItem(tech: t)).toList(),
        );
      },
    );
  }
}

class _TechItem extends StatelessWidget {
  const _TechItem({required this.tech});
  final _Tech tech;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(tech.icon, color: AppTheme.orange, size: 48),
        const SizedBox(height: 12),
        Text(
          tech.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 17.5,
            fontWeight: FontWeight.w700,
            color: AppTheme.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          tech.label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14.5,
            fontWeight: FontWeight.w400,
            color: Color(0xFFAABBD2),
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CTA
// ─────────────────────────────────────────────────────────────────────────────
class _ExploreCTA extends StatefulWidget {
  const _ExploreCTA({this.compact = false});
  final bool compact;

  @override
  State<_ExploreCTA> createState() => _ExploreCTAState();
}

class _ExploreCTAState extends State<_ExploreCTA> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => context.go('/technology-innovation'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 28,
            vertical: widget.compact ? 10 : 14,
          ),
          decoration: BoxDecoration(
            color: _hov
                ? AppTheme.orange
                : (widget.compact
                    ? const Color(0x73060F1E)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.orange, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  'Explore Technology & Innovation',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: widget.compact ? 13 : 15.5,
                    fontWeight: FontWeight.w700,
                    color: _hov ? AppTheme.white : AppTheme.orange,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded,
                  color: _hov ? AppTheme.white : AppTheme.orange,
                  size: widget.compact ? 14 : 17),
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
class _Tech {
  const _Tech({required this.icon, required this.name, required this.label});
  final IconData icon;
  final String   name;
  final String   label;
}
