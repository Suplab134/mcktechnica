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
          vertical:   isMobile ? 10 : 36,
          horizontal: isMobile ? 0  : 40,
        ),
        child: isMobile
            ? _MobileStrip(stats: _stats)
            : _DesktopStrip(stats: _stats),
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
// Mobile — compact 5-column horizontal divider strip (matches CapabilityStrip)
// ─────────────────────────────────────────────────────────────────────────────
class _MobileStrip extends StatelessWidget {
  const _MobileStrip({required this.stats});
  final List<_Stat> stats;

  bool _isNumeric(String v) =>
      v.isNotEmpty && v.codeUnitAt(0) >= 48 && v.codeUnitAt(0) <= 57;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (int i = 0; i < stats.length; i++) {
      if (i > 0) {
        children.add(
          Container(
            width: 1,
            height: 52,
            color: const Color(0xFF1E3050),
          ),
        );
      }
      final s = stats[i];
      final numeric = _isNumeric(s.value);
      children.add(
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(s.icon, color: AppTheme.orange, size: 22),
                const SizedBox(height: 5),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    s.value,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: numeric ? 14 : 11.5,
                      fontWeight: FontWeight.w800,
                      color: numeric ? AppTheme.white : AppTheme.orange,
                      height: 1.15,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${s.line1}\n${s.line2}',
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 8.8,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFAABBD2),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Individual stat cell: icon | value + labels
// Matches the reference: large orange icon on the left, text on the right
// ─────────────────────────────────────────────────────────────────────────────
class _StatCell extends StatelessWidget {
  const _StatCell({required this.stat});
  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Large orange icon — no background container
          Icon(
            stat.icon,
            color: AppTheme.orange,
            size: 44,
          ),

          const SizedBox(width: 12),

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
                    fontSize: _isNumeric(stat.value) ? 30 : 23,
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
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFAABBD2),
                    height: 1.35,
                  ),
                ),
                Text(
                  stat.line2,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFAABBD2),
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
