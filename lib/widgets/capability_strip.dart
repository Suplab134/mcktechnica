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
          iconSize: 36, containerSize: 60, fontSize: 14, subFontSize: 12,
          vPad: 26, hPad: 12, gap: 16);
    } else if (availableW >= 1200) {
      return const _StripScale(
          iconSize: 32, containerSize: 54, fontSize: 13, subFontSize: 11.5,
          vPad: 24, hPad: 8, gap: 14);
    } else if (availableW >= 1000) {
      return const _StripScale(
          iconSize: 28, containerSize: 48, fontSize: 12.5, subFontSize: 11,
          vPad: 22, hPad: 6, gap: 12);
    } else {
      // 768–999 px (tablet in desktop branch)
      return const _StripScale(
          iconSize: 26, containerSize: 44, fontSize: 12, subFontSize: 10.5,
          vPad: 20, hPad: 4, gap: 10);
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
          Column(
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
              const SizedBox(height: 2),
              Text(
                item.subject,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: scale.subFontSize,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF8898B2),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mobile strip — horizontally scrollable
// ─────────────────────────────────────────────────────────────────────────────
class _MobileStrip extends StatelessWidget {
  const _MobileStrip({required this.items});
  final List<_CapItem> items;

  @override
  Widget build(BuildContext context) {
    // Fixed scale for mobile scroll
    const s = _StripScale(
        iconSize: 26, containerSize: 44, fontSize: 13, subFontSize: 11,
        vPad: 18, hPad: 0, gap: 12);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: items
            .map((item) => Padding(
                  padding: const EdgeInsets.only(right: 28),
                  child: _DesktopCell(item: item, scale: s),
                ))
            .toList(),
      ),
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
