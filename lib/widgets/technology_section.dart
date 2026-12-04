import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset ──────────────────────────────────────────────────────────
const _kTechBg = 'assets/images/Futuristic AI Microchip Circuitboard.webp';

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

        // Desktop/Tablet use responsive proportional height; Mobile expands naturally to never clip/overflow
        if (isMobile) {
          return ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 540),
            child: SizedBox(
              width: double.infinity,
              child: Stack(
                fit: StackFit.loose,
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      _kTechBg,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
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
                          stops: [0.0, 0.45, 1.0],
                          colors: [
                            Color(0xBB060D1A),
                            Color(0xCC060D1A),
                            Color(0xEE060D1A),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 44,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                            maxWidth: AppTheme.maxContentWidth),
                        child: _TechContent(techs: _techs),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Responsive section height for Tablet & Desktop
        final double sectionH = (w * 0.40).clamp(420.0, 560.0);

        return SizedBox(
          width:  double.infinity,
          height: sectionH,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ── 1. Full-width AI chip image — entire background ─────
              Image.asset(
                _kTechBg,
                fit: BoxFit.cover,
                // Centre on the chip for best visual on all widths
                alignment: Alignment.center,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: const Color(0xFF060D1A)),
              ),

              // ── 2. Dark overlay — reduced opacity so image shows through ──
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end:   Alignment.centerRight,
                    stops: [0.0, 0.42, 1.0],
                    colors: [
                      Color(0x88060D1A), // lighter left — chip art visible
                      Color(0x77060D1A), // mid
                      Color(0xBB060D1A), // slightly darker right — text readable
                    ],
                  ),
                ),
              ),

              // ── 3. Content — right-aligned column over the image ────
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                      maxWidth: AppTheme.maxContentWidth),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical:   0,
                    ),
                    child: _DesktopRow(techs: _techs),
                  ),
                ),
              ),
            ],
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
        // Left spacer — lets the chip art breathe
        const Expanded(flex: 42, child: SizedBox()),
        // Right content column
        Expanded(
          flex: 58,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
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
            const Text(
              'TECHNOLOGY & INNOVATION',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppTheme.orange,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Text(
          'Exploring Technologies That\nShape What Comes Next.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: isMobile ? 26 : 36,
            fontWeight: FontWeight.w800,
            color: AppTheme.white,
            height: 1.2,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 14),

        const Text(
          'Present the technology domains that inform MCKTECHNICA\'s '
          'interests and future direction.',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: Color(0xFF8898B2),
            height: 1.6,
          ),
        ),

        const SizedBox(height: 28),

        _TechItemsRow(techs: techs, isMobile: isMobile),

        const SizedBox(height: 28),

        const _ExploreCTA(),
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
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: techs
            .map((t) => SizedBox(width: 90, child: _TechItem(tech: t)))
            .toList(),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: techs.asMap().entries.map((e) {
        final isLast = e.key == techs.length - 1;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _TechItem(tech: e.value),
            if (!isLast) const SizedBox(width: 32),
          ],
        );
      }).toList(),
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
        const SizedBox(height: 10),
        Text(
          tech.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppTheme.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          tech.label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFF7888AA),
            height: 1.3,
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
  const _ExploreCTA();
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
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orange : Colors.transparent,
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
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _hov ? AppTheme.white : AppTheme.orange,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded,
                  color: _hov ? AppTheme.white : AppTheme.orange, size: 15),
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
