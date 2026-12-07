import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// ─── Confirmed asset ──────────────────────────────────────────────────────────
const _kInvestBg = 'assets/images/Futuristic Amber Lightwave Horizon.webp';

// ─────────────────────────────────────────────────────────────────────────────
/// Investment & Strategic Partnerships CTA section.
///
/// Background: Futuristic Amber Lightwave Horizon.png — full-width, BoxFit.cover.
/// A dark navy overlay keeps text readable while the amber wave shows through.
/// Desktop: heading left | description centre | button right.
/// Mobile:  stacked column.
// ─────────────────────────────────────────────────────────────────────────────
class InvestmentSection extends StatelessWidget {
  const InvestmentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          // ── 1. Background image — full width ───────────────────────────
          Positioned.fill(
            child: Image.asset(
              _kInvestBg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: const Color(0xFF060D1A)),
            ),
          ),

          // ── 2. Dark overlay — image visible, text readable ─────────────
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.0, 0.5, 1.0],
                  colors: [
                    Color(0xAA060D1A), // ~67% — behind heading
                    Color(0x88060D1A), // ~53% — mid, more image visible
                    Color(0x99060D1A), // ~60% — behind button
                  ],
                ),
              ),
            ),
          ),

          // ── 3. Content ─────────────────────────────────────────────────
          Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 48,
                  vertical:   isMobile ? 42 : 68,
                ),
                child: isMobile
                    ? const _MobileLayout()
                    : const _DesktopLayout(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop — heading | description | button in a Row
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Heading — 38 %
        const Expanded(
          flex: 38,
          child: _Heading(),
        ),
        const SizedBox(width: 40),
        // Description — 38 %
        const Expanded(
          flex: 38,
          child: _Description(),
        ),
        const SizedBox(width: 40),
        // Button — 24 %
        const _CTAButton(),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile — stacked
// ─────────────────────────────────────────────────────────────────────────────
class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(isMobile: true),
        SizedBox(height: 14),
        _Description(isMobile: true),
        SizedBox(height: 22),
        _CTAButton(compact: true),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({this.isMobile = false});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Building Opportunities Through\nStrategic Collaboration',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 24 : 34,
        fontWeight: FontWeight.w800,
        color: AppTheme.white,
        height: 1.2,
        letterSpacing: -0.3,
      ),
    );
  }
}

class _Description extends StatelessWidget {
  const _Description({this.isMobile = false});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Text(
      'MCKTECHNICA is open to engaging with suitable investors, funding partners, '
      'strategic collaborators and enterprise organisations interested in exploring '
      'technology-led business opportunities.',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: isMobile ? 14 : 16,
        fontWeight: FontWeight.w400,
        color: const Color(0xFFAAB8CE),
        height: 1.65,
      ),
    );
  }
}

class _CTAButton extends StatefulWidget {
  const _CTAButton({this.compact = false});
  final bool compact;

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
        onTap: () => context.go('/investment-partnerships'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 18 : 26,
            vertical: widget.compact ? 11 : 15,
          ),
          decoration: BoxDecoration(
            color: _hov ? AppTheme.orangeLight : AppTheme.orange,
            borderRadius: BorderRadius.circular(24),
            boxShadow: _hov
                ? [
                    BoxShadow(
                      color: AppTheme.orange.withValues(alpha: 0.45),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  'Explore Investment & Partnerships',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: widget.compact ? 13 : 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.white,
                size: widget.compact ? 14 : 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
