import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
/// Statistics / metrics strip — sits immediately below the Technology section.
///
/// Matches the second reference image:
///   • Dark navy background (seamless with Technology section).
///   • Five items in a horizontal row separated by vertical dividers.
///   • Large bold orange icon on the left of each item.
///   • Bold value (white or orange) + two-line label.
///   • Mobile: horizontal scroll strip.
// ─────────────────────────────────────────────────────────────────────────────
class StatisticsSection extends StatelessWidget {
  const StatisticsSection({super.key});

  static const _stats = [
    _Stat(
      icon:  Icons.groups_outlined,
      value: '11+',
      line1: 'In-House Team',
      line2: '(Full-Time)',
    ),
    _Stat(
      icon:  Icons.code_outlined,
      value: '6',
      line1: 'IT & Software',
      line2: 'Development',
    ),
    _Stat(
      icon:  Icons.campaign_outlined,
      value: '5',
      line1: 'Marketing &',
      line2: 'Business Growth',
    ),
    _Stat(
      icon:  Icons.layers_outlined,
      value: 'Multiple',
      line1: 'Products & Initiatives',
      line2: 'Under Development',
    ),
    _Stat(
      icon:  Icons.bar_chart_outlined,
      value: 'India First',
      line1: 'With Long-Term',
      line2: 'Global Ambition',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Container(
      width: double.infinity,
      // Dark navy — blends seamlessly with the Technology section above
      color: const Color(0xFF060D1A),
      child: Container(
        // Thin top border to visually separate from Technology
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFF1A2A40), width: 1),
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical:   isMobile ? 24 : 36,
          horizontal: isMobile ? 0  : 48,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
            child: isMobile
                ? _MobileStrip(stats: _stats)
                : _DesktopStrip(stats: _stats),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop — single row, equal flex columns, vertical dividers between items
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopStrip extends StatelessWidget {
  const _DesktopStrip({required this.stats});
  final List<_Stat> stats;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (int i = 0; i < stats.length; i++) {
      if (i > 0) {
        children.add(Container(
          width: 1,
          height: 56,
          color: const Color(0xFF1E3050),
        ));
      }
      children.add(Expanded(child: _StatCell(stat: stats[i])));
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile — responsive 2-column grid (no fixed narrow widths, no text clipping)
// ─────────────────────────────────────────────────────────────────────────────
class _MobileStrip extends StatelessWidget {
  const _MobileStrip({required this.stats});
  final List<_Stat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = w >= 340 ? 2 : 1;
        final itemW = cols == 2 ? (w - 40 - 10) / 2 : (w - 40);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.start,
            children: stats
                .map((s) => Container(
                      width: itemW,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B192E),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF1A2D48)),
                      ),
                      child: _StatCell(stat: s, isMobile: true),
                    ))
                .toList(),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Individual stat cell: icon | value + labels
// Matches the reference: large orange icon on the left, text on the right
// ─────────────────────────────────────────────────────────────────────────────
class _StatCell extends StatelessWidget {
  const _StatCell({required this.stat, this.isMobile = false});
  final _Stat stat;
  final bool  isMobile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 2 : 12,
        horizontal: isMobile ? 0 : 8,
      ),
      child: Row(
        mainAxisAlignment:
            isMobile ? MainAxisAlignment.start : MainAxisAlignment.center,
        mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Large orange icon — no background container
          Icon(
            stat.icon,
            color: AppTheme.orange,
            size: isMobile ? 28 : 44,
          ),

          SizedBox(width: isMobile ? 10 : 12),

          // Value + two-line label (Flexible prevents any right overflow)
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bold value — white for numbers, orange for text values
                Text(
                  stat.value,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: _isNumeric(stat.value)
                        ? (isMobile ? 20 : 30)
                        : (isMobile ? 15 : 23),
                    fontWeight: FontWeight.w800,
                    color: _isNumeric(stat.value)
                        ? AppTheme.white
                        : AppTheme.orange,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat.line1,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 11.5 : 15,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFFAABBD2),
                    height: 1.35,
                  ),
                ),
                Text(
                  stat.line2,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 11.5 : 15,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFFAABBD2),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Returns true if the value starts with a digit (e.g. "11+", "6", "5")
  bool _isNumeric(String v) =>
      v.isNotEmpty && v.codeUnitAt(0) >= 48 && v.codeUnitAt(0) <= 57;
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────
class _Stat {
  const _Stat({
    required this.icon,
    required this.value,
    required this.line1,
    required this.line2,
  });
  final IconData icon;
  final String   value;
  final String   line1;
  final String   line2;
}
