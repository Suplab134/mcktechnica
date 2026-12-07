import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
/// Capability strip — displayed directly below the hero section.
///
/// Desktop / Tablet: five equal columns separated by thin vertical lines.
/// Each cell shows a prominent icon (28–36 px) next to bold action text
/// and a lighter subject label.
///
/// Mobile: horizontally scrollable row, same cell design.
///
/// Sizing is driven by [LayoutBuilder] so cells never overflow at any
/// desktop resolution from 1024 px to ultrawide.
// ─────────────────────────────────────────────────────────────────────────────
class CapabilityStrip extends StatelessWidget {
  const CapabilityStrip({super.key});

  static const _items = [
    _CapItem(icon: Icons.layers_outlined,         action: 'Build',   subject: 'Digital Products'),
    _CapItem(icon: Icons.show_chart_outlined,     action: 'Develop', subject: 'Business Ventures'),
    _CapItem(icon: Icons.device_hub_outlined,     action: 'Create',  subject: 'Technology Ecosystems'),
    _CapItem(icon: Icons.handshake_outlined,      action: 'Drive',   subject: 'Strategic Partnerships'),
    _CapItem(icon: Icons.emoji_events_outlined,   action: 'Deliver', subject: 'Long-Term Value'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF071120),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final isMobile = w < AppTheme.mobileBreakpoint;
              return isMobile
                  ? _MobileStrip(items: _items)
                  : _DesktopStrip(items: _items, availableW: w);
            },
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop strip — five Expanded cells with separators
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopStrip extends StatelessWidget {
  const _DesktopStrip({
    required this.items,
    required this.availableW,
  });

  final List<_CapItem> items;
  final double availableW;

  /// Pick sizes based on the available content width (after padding).
  _StripScale _scale() {
    if (availableW >= 1500) {
      return const _StripScale(
          iconSize: 36, containerSize: 60, fontSize: 17.5, subFontSize: 15,
          vPad: 30, hPad: 12, gap: 16);
    } else if (availableW >= 1200) {
      return const _StripScale(
          iconSize: 34, containerSize: 56, fontSize: 16.5, subFontSize: 14.5,
          vPad: 28, hPad: 10, gap: 14);
    } else if (availableW >= 1000) {
      return const _StripScale(
          iconSize: 30, containerSize: 50, fontSize: 15.5, subFontSize: 13.5,
          vPad: 26, hPad: 8, gap: 12);
    } else {
      // 768–999 px (tablet in desktop branch)
      return const _StripScale(
          iconSize: 26, containerSize: 44, fontSize: 14, subFontSize: 12.5,
          vPad: 22, hPad: 4, gap: 10);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _scale();
    final children = <Widget>[];

    for (int i = 0; i < items.length; i++) {
      if (i > 0) {
        children.add(Container(
          width: 1,
          height: s.containerSize,
          color: const Color(0xFF1E3050),
        ));
      }
      children.add(
        Expanded(
          child: _DesktopCell(item: items[i], scale: s),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Desktop cell
// ─────────────────────────────────────────────────────────────────────────────
class _DesktopCell extends StatelessWidget {
  const _DesktopCell({required this.item, required this.scale});

  final _CapItem    item;
  final _StripScale scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical:   scale.vPad,
        horizontal: scale.hPad,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            width:  scale.containerSize,
            height: scale.containerSize,
            decoration: BoxDecoration(
              color: const Color(0xFF0A1830),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              item.icon,
              color: AppTheme.white,
              size: scale.iconSize,
            ),
          ),

          SizedBox(width: scale.gap),

          // Text
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.action,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: scale.fontSize,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.subject,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: scale.subFontSize,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF9DB0C8),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile strip — clean 2-column capability tiles (no hidden offscreen scroll)
// ─────────────────────────────────────────────────────────────────────────────
class _MobileStrip extends StatelessWidget {
  const _MobileStrip({required this.items});
  final List<_CapItem> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = w >= 340 ? 2 : 1;
        final tileW = cols == 2 ? (w - 40 - 10) / 2 : (w - 40);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              return Container(
                width: tileW,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B192E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF1A2D48)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: AppTheme.orange.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item.icon, color: AppTheme.orange, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.action,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.white,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subject,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF94A3B8),
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Scale data class — avoids passing many individual doubles
// ─────────────────────────────────────────────────────────────────────────────
class _StripScale {
  const _StripScale({
    required this.iconSize,
    required this.containerSize,
    required this.fontSize,
    required this.subFontSize,
    required this.vPad,
    required this.hPad,
    required this.gap,
  });

  final double iconSize;
  final double containerSize;
  final double fontSize;
  final double subFontSize;
  final double vPad;
  final double hPad;
  final double gap;
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────
class _CapItem {
  const _CapItem({
    required this.icon,
    required this.action,
    required this.subject,
  });
  final IconData icon;
  final String action;
  final String subject;
}
