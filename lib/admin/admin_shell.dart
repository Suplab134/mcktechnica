import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../admin/admin_models.dart';
import '../admin/admin_widgets.dart';
import '../theme/app_theme.dart';
import 'admin_overview_view.dart';
import 'admin_cms_portfolio_view.dart';
import 'admin_legal_view.dart';
import 'admin_crm_view.dart';
import 'admin_recruitment_view.dart';
import 'admin_governance_view.dart';

const _kLogoAsset = 'assets/logos/mcktechnica_logo_4k.webp';

enum AdminModule {
  overview(
    keyId: 'overview',
    label: 'Overview',
    route: '/admin/dashboard',
    icon: Icons.dashboard_outlined,
  ),
  cms(
    keyId: 'cms',
    label: 'Content & Approvals',
    route: '/admin/cms',
    icon: Icons.article_outlined,
  ),
  portfolio(
    keyId: 'portfolio',
    label: 'Portfolio & Companies',
    route: '/admin/portfolio',
    icon: Icons.business_center_outlined,
  ),
  legal(
    keyId: 'legal',
    label: 'Legal & Policy PDFs',
    route: '/admin/legal',
    icon: Icons.gavel_outlined,
  ),
  crm(
    keyId: 'crm',
    label: 'CRM & Enquiries',
    route: '/admin/crm',
    icon: Icons.support_agent_outlined,
  ),
  recruitment(
    keyId: 'recruitment',
    label: 'Recruitment',
    route: '/admin/recruitment',
    icon: Icons.work_outline_rounded,
  ),
  users(
    keyId: 'users',
    label: 'Users & RBAC Matrix',
    route: '/admin/users',
    icon: Icons.admin_panel_settings_outlined,
  ),
  audit(
    keyId: 'audit',
    label: 'Audit & Security',
    route: '/admin/audit',
    icon: Icons.verified_user_outlined,
  ),
  settings(
    keyId: 'settings',
    label: 'Website Settings',
    route: '/admin/settings',
    icon: Icons.tune_rounded,
  );

  const AdminModule({
    required this.keyId,
    required this.label,
    required this.route,
    required this.icon,
  });

  final String keyId;
  final String label;
  final String route;
  final IconData icon;
}

/// Authenticated Admin Workspace Shell matching Blueprint Part 02 §10 & Part 09.
class AdminShellPage extends StatefulWidget {
  const AdminShellPage({
    super.key,
    required this.activeModule,
  });

  final AdminModule activeModule;

  @override
  State<AdminShellPage> createState() => _AdminShellPageState();
}

class _AdminShellPageState extends State<AdminShellPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    AdminStore.instance.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    AdminStore.instance.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.isAuthenticated) {
      return Theme(
        data: buildAdminLightTheme(),
        child: _UnauthenticatedGate(),
      );
    }

    final screenW = MediaQuery.of(context).size.width;
    final isDesktop = screenW >= 1024;
    final isMobile = screenW < 600;

    return Theme(
      data: buildAdminLightTheme(),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: AdminColors.canvasBg,
        drawer: isDesktop
            ? null
            : Drawer(
                backgroundColor: AdminColors.sidebarBg,
                child: _AdminSidebar(
                  activeModule: widget.activeModule,
                  onSelect: (m) {
                    Navigator.of(context).pop();
                    context.go(m.route);
                  },
                ),
              ),
        body: SafeArea(
          child: Row(
            children: [
              if (isDesktop)
                SizedBox(
                  width: 260,
                  child: _AdminSidebar(
                    activeModule: widget.activeModule,
                    onSelect: (m) => context.go(m.route),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _AdminTopBar(
                      activeModule: widget.activeModule,
                      showMenuButton: !isDesktop,
                      isMobile: isMobile,
                      onOpenDrawer: () =>
                          _scaffoldKey.currentState?.openDrawer(),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(isMobile ? 16 : 24),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1320),
                            child: _buildActiveView(widget.activeModule),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveView(AdminModule m) {
    switch (m) {
      case AdminModule.overview:
        return const AdminOverviewView();
      case AdminModule.cms:
        return const AdminCmsView();
      case AdminModule.portfolio:
        return const AdminPortfolioView();
      case AdminModule.legal:
        return const AdminLegalView();
      case AdminModule.crm:
        return const AdminCrmView();
      case AdminModule.recruitment:
        return const AdminRecruitmentView();
      case AdminModule.users:
        return const AdminUsersRbacView();
      case AdminModule.audit:
        return const AdminAuditView();
      case AdminModule.settings:
        return const AdminSettingsView();
    }
  }
}

class _UnauthenticatedGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminColors.sidebarBg,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AdminColors.cardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AdminColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppTheme.orange.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lock_person_outlined,
                      color: AppTheme.orange,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Authentication Required',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AdminColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The MCKTECHNICA Admin Console is a private authenticated workspace. Please sign in with an authorised administrative role.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13.5,
                      color: AdminColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () => context.go('/admin/login'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.orange,
                        foregroundColor: AppTheme.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.login_rounded, size: 18),
                      label: const Text(
                        'Go to Admin Sign In',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => context.go('/'),
                    child: const Text(
                      'Back to Public Website',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        color: AdminColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminSidebar extends StatelessWidget {
  const _AdminSidebar({
    required this.activeModule,
    required this.onSelect,
  });

  final AdminModule activeModule;
  final ValueChanged<AdminModule> onSelect;

  bool _isAllowed(AdminStore s, AdminModule m) {
    switch (m) {
      case AdminModule.overview:
        return true;
      case AdminModule.cms:
        return s.canManageCms;
      case AdminModule.portfolio:
        return s.canManageCms;
      case AdminModule.legal:
        return s.canManageLegal;
      case AdminModule.crm:
        return s.canAccessCrm;
      case AdminModule.recruitment:
        return s.canAccessRecruitment;
      case AdminModule.users:
        return s.canManageUsersAndSettings || s.canViewAudit;
      case AdminModule.audit:
        return s.canViewAudit;
      case AdminModule.settings:
        return s.canManageUsersAndSettings;
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;

    return Container(
      color: AdminColors.sidebarBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Brand & Admin Label
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => onSelect(AdminModule.overview),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Image.asset(
                      _kLogoAsset,
                      height: 36,
                      fit: BoxFit.contain,
                      errorBuilder: (ctx, err, stack) => const Text(
                        'MCKTECHNICA',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.orange.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: AppTheme.orange.withValues(alpha: 0.35),
                    ),
                  ),
                  child: const Text(
                    'ADMIN GOVERNANCE PORTAL',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.orange,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: AdminColors.darkBorder),

          // Module Links
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              children: [
                const _SidebarSectionLabel('OPERATIONS'),
                ...AdminModule.values.take(5).map((m) => _SidebarItem(
                      module: m,
                      active: m == activeModule,
                      allowed: _isAllowed(store, m),
                      onTap: () => onSelect(m),
                    )),
                const SizedBox(height: 16),
                const _SidebarSectionLabel('GOVERNANCE & SYSTEM'),
                ...AdminModule.values.skip(5).map((m) => _SidebarItem(
                      module: m,
                      active: m == activeModule,
                      allowed: _isAllowed(store, m),
                      onTap: () => onSelect(m),
                    )),
              ],
            ),
          ),

          const Divider(height: 1, color: AdminColors.darkBorder),

          // Bottom Footer Actions
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OutlinedButton.icon(
                  onPressed: () => context.go('/'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.silver,
                    side: const BorderSide(color: AdminColors.darkBorder),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.public_outlined, size: 16),
                  label: const Text(
                    'View Public Website',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () {
                    AdminStore.instance.signOut();
                    context.go('/admin/login');
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFF87171),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  icon: const Icon(Icons.logout_rounded, size: 16),
                  label: const Text(
                    'Sign Out Safely',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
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

class _SidebarSectionLabel extends StatelessWidget {
  const _SidebarSectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Color(0xFF64748B),
          letterSpacing: 1.4,
        ),
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  const _SidebarItem({
    required this.module,
    required this.active,
    required this.allowed,
    required this.onTap,
  });

  final AdminModule module;
  final bool active;
  final bool allowed;
  final VoidCallback onTap;

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.active;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: active
                ? AdminColors.sidebarActiveBg
                : (_hovered ? const Color(0xFF0C1A30) : Colors.transparent),
            borderRadius: BorderRadius.circular(8),
            border: active
                ? Border.all(
                    color: AppTheme.orange.withValues(alpha: 0.45),
                    width: 1,
                  )
                : null,
          ),
          child: Row(
            children: [
              Icon(
                widget.module.icon,
                size: 18,
                color: active
                    ? AppTheme.orange
                    : (widget.allowed
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF475569)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.module.label,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active
                        ? AppTheme.white
                        : (widget.allowed
                            ? const Color(0xFFCBD5E1)
                            : const Color(0xFF64748B)),
                  ),
                ),
              ),
              if (!widget.allowed)
                const Icon(
                  Icons.lock_outline_rounded,
                  size: 13,
                  color: Color(0xFF64748B),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminTopBar extends StatelessWidget {
  const _AdminTopBar({
    required this.activeModule,
    required this.showMenuButton,
    required this.isMobile,
    required this.onOpenDrawer,
  });

  final AdminModule activeModule;
  final bool showMenuButton;
  final bool isMobile;
  final VoidCallback onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 24,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: AdminColors.cardBg,
        border: Border(
          bottom: BorderSide(color: AdminColors.border, width: 1.2),
        ),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showMenuButton) ...[
                IconButton(
                  icon: const Icon(Icons.menu_rounded,
                      color: AdminColors.textPrimary),
                  onPressed: onOpenDrawer,
                  tooltip: 'Open Admin Navigation',
                ),
                const SizedBox(width: 4),
              ],
              Icon(activeModule.icon, color: AppTheme.orange, size: 20),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    activeModule.label,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AdminColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Signed in: ${store.currentUserName}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Live Role Preview Switcher + Role Badge (Blueprint Part 09 §17)
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AdminColors.canvasBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AdminColors.border),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<AdminRole>(
                    value: store.currentRole,
                    isDense: true,
                    dropdownColor: AdminColors.cardBg,
                    borderRadius: BorderRadius.circular(10),
                    elevation: 6,
                    icon: const Icon(Icons.swap_horiz_rounded,
                        size: 16, color: AppTheme.orange),
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AdminColors.textPrimary,
                    ),
                    items: AdminRole.values
                        .map(
                          (r) => DropdownMenuItem(
                            value: r,
                            child: Text(
                              '${r.code} · ${r.shortTitle}',
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AdminColors.textPrimary,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (r) {
                      if (r != null) store.switchRolePreview(r);
                    },
                  ),
                ),
              ),
              if (!isMobile)
                AdminStatusChip(
                  label: 'MFA Verified',
                  color: AdminColors.successGreen,
                  icon: Icons.verified_user_outlined,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
