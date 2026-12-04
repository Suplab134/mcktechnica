import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Shared visual tokens & clean non-purple UI widgets for the Admin Console.
class AdminColors {
  AdminColors._();

  static const Color canvasBg = Color(0xFFF3F6FA);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color sidebarBg = Color(0xFF060F1E);
  static const Color sidebarActiveBg = Color(0xFF10223C);
  static const Color border = Color(0xFFE2E8F0);
  static const Color darkBorder = Color(0xFF1B2D45);
  static const Color textPrimary = Color(0xFF0A1628);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  // Corporate status palette (strictly Navy, Orange, Blue, Green, Amber, Red — no purple)
  static const Color infoBlue = Color(0xFF1A6BB5);
  static const Color successGreen = Color(0xFF15803D);
  static const Color warningAmber = Color(0xFFB45309);
  static const Color dangerRed = Color(0xFFB91C1C);
  static const Color neutralSlate = Color(0xFF475569);
}

/// Crisp light ThemeData applied to the Admin Console & its dropdowns/dialogs
/// so global dark storefront theme tokens never bleed into admin popups.
ThemeData buildAdminLightTheme() {
  const colorScheme = ColorScheme.light(
    primary: AppTheme.orange,
    onPrimary: AppTheme.white,
    secondary: AdminColors.infoBlue,
    onSecondary: AppTheme.white,
    surface: AdminColors.cardBg,
    onSurface: AdminColors.textPrimary,
    error: AdminColors.dangerRed,
    onError: AppTheme.white,
    outline: AdminColors.border,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: AppTheme.fontFamily,
    colorScheme: colorScheme,
    canvasColor: AdminColors.cardBg,
    scaffoldBackgroundColor: AdminColors.canvasBg,
    cardColor: AdminColors.cardBg,
    dividerColor: AdminColors.border,
    dialogTheme: const DialogThemeData(
      backgroundColor: AdminColors.cardBg,
      surfaceTintColor: Colors.transparent,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AdminColors.cardBg,
      surfaceTintColor: Colors.transparent,
      textStyle: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 13,
        color: AdminColors.textPrimary,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: AdminColors.border),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(AdminColors.cardBg),
        surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ),
  );
}

class AdminStatCard extends StatelessWidget {
  const AdminStatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.subtext,
    this.accentColor = AppTheme.orange,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final String subtext;
  final Color accentColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AdminColors.cardBg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        hoverColor: const Color(0xFFF8FAFC),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AdminColors.border, width: 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: accentColor, size: 20),
                  ),
                  if (onTap != null)
                    const Icon(
                      Icons.arrow_outward_rounded,
                      color: AdminColors.textMuted,
                      size: 16,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AdminColors.textPrimary,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AdminColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtext,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 11.5,
                  color: AdminColors.textMuted,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminStatusChip extends StatelessWidget {
  const AdminStatusChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.30), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 5),
          ] else ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdminSectionCard extends StatelessWidget {
  const AdminSectionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AdminColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AdminColors.border, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AdminColors.textPrimary,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle!,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
                ?trailing,
              ],
            ),
          ),
          const Divider(height: 1, color: AdminColors.border),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

class AdminAccessRestrictedBanner extends StatelessWidget {
  const AdminAccessRestrictedBanner({
    super.key,
    required this.moduleName,
    required this.requiredRoles,
    required this.currentRoleLabel,
  });

  final String moduleName;
  final String requiredRoles;
  final String currentRoleLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AdminColors.cardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AdminColors.border, width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AdminColors.dangerRed.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  color: AdminColors.dangerRed,
                  size: 28,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'RBAC Access Boundary — $moduleName',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AdminColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Signed in as $currentRoleLabel. Under Blueprint Part 09 (Least Privilege), this module is restricted to: $requiredRoles.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  color: AdminColors.textSecondary,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Use the Role Switcher in the top utility bar to preview permissions across corporate roles.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12,
                  color: AdminColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminTableColumn {
  const AdminTableColumn({
    required this.label,
    this.flex = 1,
    this.fixedWidth,
    this.alignment = Alignment.centerLeft,
  });

  final String label;
  final int flex;
  final double? fixedWidth;
  final Alignment alignment;
}

/// Shared clean corporate table for desktop/tablet with horizontal overflow
/// guard and flush-left card rows on mobile viewports.
class AdminDataTable extends StatelessWidget {
  const AdminDataTable({
    super.key,
    required this.columns,
    required this.rowCount,
    required this.cellBuilder,
    required this.mobileRowBuilder,
    this.minTableWidth = 820,
    this.mobileBreakpoint = 640,
    this.onRowTap,
    this.emptyMessage = 'No records match the current filter.',
  });

  final List<AdminTableColumn> columns;
  final int rowCount;
  final Widget Function(BuildContext context, int rowIndex, int colIndex)
      cellBuilder;
  final Widget Function(BuildContext context, int rowIndex) mobileRowBuilder;
  final double minTableWidth;
  final double mobileBreakpoint;
  final void Function(int rowIndex)? onRowTap;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (rowCount == 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: Center(
          child: Text(
            emptyMessage,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 13,
              color: AdminColors.textMuted,
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (ctx, constraints) {
        if (constraints.maxWidth < mobileBreakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(rowCount, (i) {
              final isLast = i == rowCount - 1;
              return Container(
                decoration: BoxDecoration(
                  border: isLast
                      ? null
                      : const Border(
                          bottom: BorderSide(color: AdminColors.border),
                        ),
                ),
                child: onRowTap != null
                    ? Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => onRowTap!(i),
                          hoverColor: const Color(0xFFF8FAFC),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: mobileRowBuilder(ctx, i),
                          ),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.all(14),
                        child: mobileRowBuilder(ctx, i),
                      ),
              );
            }),
          );
        }

        final tableWidth = constraints.maxWidth < minTableWidth
            ? minTableWidth
            : constraints.maxWidth;

        Widget buildTableBody() {
          return SizedBox(
            width: tableWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Table Header
                Container(
                  color: AdminColors.canvasBg,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                  child: Row(
                    children: List.generate(columns.length, (colIdx) {
                      final col = columns[colIdx];
                      final headerCell = Padding(
                        padding: EdgeInsets.only(
                          right: colIdx == columns.length - 1 ? 0 : 12,
                        ),
                        child: Align(
                          alignment: col.alignment,
                          child: Text(
                            col.label.toUpperCase(),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.55,
                              color: AdminColors.textSecondary,
                            ),
                          ),
                        ),
                      );
                      if (col.fixedWidth != null) {
                        return SizedBox(
                          width: col.fixedWidth,
                          child: headerCell,
                        );
                      }
                      return Expanded(flex: col.flex, child: headerCell);
                    }),
                  ),
                ),
                const Divider(height: 1, color: AdminColors.border),
                // Table Rows
                ...List.generate(rowCount, (rowIdx) {
                  final isLast = rowIdx == rowCount - 1;
                  final rowContent = Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: List.generate(columns.length, (colIdx) {
                        final col = columns[colIdx];
                        final cell = Padding(
                          padding: EdgeInsets.only(
                            right: colIdx == columns.length - 1 ? 0 : 12,
                          ),
                          child: Align(
                            alignment: col.alignment,
                            child: cellBuilder(ctx, rowIdx, colIdx),
                          ),
                        );
                        if (col.fixedWidth != null) {
                          return SizedBox(
                            width: col.fixedWidth,
                            child: cell,
                          );
                        }
                        return Expanded(flex: col.flex, child: cell);
                      }),
                    ),
                  );

                  return Container(
                    decoration: BoxDecoration(
                      border: isLast
                          ? null
                          : const Border(
                              bottom: BorderSide(color: AdminColors.border),
                            ),
                    ),
                    child: onRowTap != null
                        ? Material(
                            color: AdminColors.cardBg,
                            child: InkWell(
                              onTap: () => onRowTap!(rowIdx),
                              hoverColor: const Color(0xFFF8FAFC),
                              child: rowContent,
                            ),
                          )
                        : Container(
                            color: AdminColors.cardBg,
                            child: rowContent,
                          ),
                  );
                }),
              ],
            ),
          );
        }

        if (constraints.maxWidth < minTableWidth) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: buildTableBody(),
          );
        }
        return buildTableBody();
      },
    );
  }
}
