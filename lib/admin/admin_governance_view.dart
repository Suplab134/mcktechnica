import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';

/// Admin Users & RBAC Permission Matrix (/admin/users) — Blueprint Part 09 §4, §7, §8, §14.
class AdminUsersRbacView extends StatefulWidget {
  const AdminUsersRbacView({super.key});

  @override
  State<AdminUsersRbacView> createState() => _AdminUsersRbacViewState();
}

class _AdminUsersRbacViewState extends State<AdminUsersRbacView> {
  int _matrixTab = 0; // 0 = Accounts, 1 = Content RBAC, 2 = Ops RBAC

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canManageUsersAndSettings && !store.canViewAudit) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Users & RBAC Governance',
        requiredRoles: 'R01 Managing Director, R02 System Administrator, R11 Security Reviewer',
        currentRoleLabel: '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final canEditUsers = store.canManageUsersAndSettings;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text('Admin Accounts (${store.adminUsers.length})'),
              selected: _matrixTab == 0,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _matrixTab == 0 ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _matrixTab = 0),
            ),
            ChoiceChip(
              label: const Text('Content RBAC Matrix (Part 09 §7)'),
              selected: _matrixTab == 1,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _matrixTab == 1 ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _matrixTab = 1),
            ),
            ChoiceChip(
              label: const Text('CRM, HR & Ops RBAC Matrix (Part 09 §8)'),
              selected: _matrixTab == 2,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _matrixTab == 2 ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _matrixTab = 2),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_matrixTab == 0)
          AdminSectionCard(
            title: 'Named Corporate Administrator Accounts',
            subtitle:
                'Shared accounts are prohibited; privileged roles require hardware/TOTP MFA',
            padding: EdgeInsets.zero,
            child: AdminDataTable(
              minTableWidth: 900,
              columns: const [
                AdminTableColumn(label: 'Administrator & Email', flex: 3),
                AdminTableColumn(label: 'Assigned Role', flex: 2),
                AdminTableColumn(label: 'Last Login', fixedWidth: 165),
                AdminTableColumn(label: 'Status', fixedWidth: 110),
                AdminTableColumn(
                  label: 'MFA',
                  fixedWidth: 74,
                  alignment: Alignment.center,
                ),
                AdminTableColumn(
                  label: 'Enabled',
                  fixedWidth: 80,
                  alignment: Alignment.center,
                ),
              ],
              rowCount: store.adminUsers.length,
              cellBuilder: (ctx, i, col) {
                final u = store.adminUsers[i];
                switch (col) {
                  case 0:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${u.name} (${u.id})',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          u.email,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12,
                            color: AdminColors.textMuted,
                          ),
                        ),
                      ],
                    );
                  case 1:
                    return AdminStatusChip(
                      label: '${u.role.code} · ${u.role.shortTitle}',
                      color: AdminColors.infoBlue,
                    );
                  case 2:
                    return Text(
                      u.lastLogin,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        color: AdminColors.textSecondary,
                      ),
                    );
                  case 3:
                    return AdminStatusChip(
                      label: u.active ? 'Active' : 'Disabled',
                      color: u.active
                          ? AdminColors.successGreen
                          : AdminColors.dangerRed,
                    );
                  case 4:
                    return Switch(
                      value: u.mfaEnabled,
                      activeThumbColor: AdminColors.successGreen,
                      onChanged:
                          canEditUsers ? (_) => store.toggleUserMfa(u) : null,
                    );
                  case 5:
                    return Switch(
                      value: u.active,
                      activeThumbColor: AppTheme.orange,
                      onChanged:
                          (canEditUsers && u.role != AdminRole.managingDirector)
                              ? (_) => store.toggleUserActive(u)
                              : null,
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
              mobileRowBuilder: (ctx, i) {
                final u = store.adminUsers[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${u.name} (${u.id})',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        AdminStatusChip(
                          label: '${u.role.code} · ${u.role.shortTitle}',
                          color: AdminColors.infoBlue,
                        ),
                        AdminStatusChip(
                          label: u.active ? 'Active' : 'Disabled',
                          color: u.active
                              ? AdminColors.successGreen
                              : AdminColors.dangerRed,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${u.email} · Last Login: ${u.lastLogin}',
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        color: AdminColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 14,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'MFA:',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AdminColors.textSecondary,
                              ),
                            ),
                            Switch(
                              value: u.mfaEnabled,
                              activeThumbColor: AdminColors.successGreen,
                              onChanged: canEditUsers
                                  ? (_) => store.toggleUserMfa(u)
                                  : null,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Enabled:',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AdminColors.textSecondary,
                              ),
                            ),
                            Switch(
                              value: u.active,
                              activeThumbColor: AppTheme.orange,
                              onChanged: (canEditUsers &&
                                      u.role != AdminRole.managingDirector)
                                  ? (_) => store.toggleUserActive(u)
                                  : null,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          )
        else if (_matrixTab == 1)
          const _RbacMatrixCard(
            title: 'Content & Corporate Disclosure Permission Matrix',
            legend: 'V = View · C = Create · E = Edit · Rv = Review · Ap = Approve · Pb = Publish · † = Delegated Scope',
            columns: ['Function', 'MD', 'SysAdmin', 'ContentMgr', 'PortfolioMgr', 'Security'],
            rows: [
              ['View public pages & drafts', 'V', 'V*', 'V', 'V', '-'],
              ['Create / edit page drafts', 'C / E', '-', 'C / E', 'E†', '-'],
              ['Edit portfolio & company profiles', 'E', '-', 'E†', 'E', '-'],
              ['Approve major corporate claims', 'Ap', '-', '-', '-', '-'],
              ['Approve routine content', 'Ap', '-', 'Ap†', 'Ap†', '-'],
              ['Publish high-risk disclosure', 'Pb', '-', '-', '-', '-'],
              ['Publish routine approved content', 'Pb', '-', 'Pb†', '-', '-'],
              ['Manage navigation & SEO defaults', 'M', '-', 'M†', '-', '-'],
            ],
          )
        else
          const _RbacMatrixCard(
            title: 'CRM, Recruitment & Platform Operations Permission Matrix',
            legend: 'V = View · C = Create · E = Edit · Ap = Approve · M = Manage · X = Export · † = Assigned Scope',
            columns: ['Function', 'MD', 'SysAdmin', 'CRMMgr', 'HRMgr', 'Security'],
            rows: [
              ['View enquiry inbox & contact data', 'V', '-', 'V', '-', '-'],
              ['Assign / reassign enquiries', 'Ap', '-', 'M', '-', '-'],
              ['Export enquiry records', 'Ap', '-', 'X†', '-', '-'],
              ['Create / edit vacancy drafts', 'V', '-', '-', 'C / E', '-'],
              ['Approve & publish vacancy', 'Ap / Pb', '-', '-', 'Rv / Pb†', '-'],
              ['Download candidate resumes', 'V', '-', '-', 'V', '-'],
              ['Schedule / manage interviews', 'V', '-', '-', 'M', '-'],
              ['Manage admin roles & security config', 'Ap', 'M†', '-', '-', 'Rv'],
              ['View audit & security events', 'V†', 'V†', '-', '-', 'V'],
            ],
          ),
      ],
    );
  }
}

class _RbacMatrixCard extends StatelessWidget {
  const _RbacMatrixCard({
    required this.title,
    required this.legend,
    required this.columns,
    required this.rows,
  });

  final String title;
  final String legend;
  final List<String> columns;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: title,
      subtitle: legend,
      padding: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (ctx, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(AdminColors.canvasBg),
              border: const TableBorder(
                horizontalInside: BorderSide(color: AdminColors.border),
              ),
              columns: columns
                  .map(
                    (col) => DataColumn(
                      label: Text(
                        col,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              rows: rows
                  .map(
                    (row) => DataRow(
                      cells: row.asMap().entries.map((e) {
                        final val = e.value;
                        final isFirst = e.key == 0;
                        return DataCell(
                          Text(
                            val,
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12.5,
                              fontWeight: isFirst || val != '-'
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isFirst
                                  ? AdminColors.textPrimary
                                  : (val == '-'
                                      ? AdminColors.textMuted
                                      : AppTheme.orange),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}

/// Audit & Security Events Viewer (/admin/audit) — Blueprint Part 09 §18.
class AdminAuditView extends StatefulWidget {
  const AdminAuditView({super.key});

  @override
  State<AdminAuditView> createState() => _AdminAuditViewState();
}

class _AdminAuditViewState extends State<AdminAuditView> {
  String _severityFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canViewAudit) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Audit & Security Events',
        requiredRoles: 'R01 Managing Director, R02 System Administrator, R11 Security Reviewer',
        currentRoleLabel: '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final events = _severityFilter == 'All'
        ? store.auditEvents
        : store.auditEvents
            .where((e) => e.severity == _severityFilter)
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['All', 'Security', 'Elevated', 'Info'].map((sev) {
            final sel = _severityFilter == sev;
            return ChoiceChip(
              label: Text(sev),
              selected: sel,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: sel ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _severityFilter = sev),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        AdminSectionCard(
          title: 'Immutable Security & Governance Audit Log',
          subtitle:
              'Read-only tamper-resistant record of logins, approvals, CRM escalations & role updates',
          padding: EdgeInsets.zero,
          child: AdminDataTable(
            minTableWidth: 920,
            columns: const [
              AdminTableColumn(label: 'Event & Action', flex: 3),
              AdminTableColumn(label: 'Actor & Role', flex: 2),
              AdminTableColumn(label: 'Target & Module', flex: 2),
              AdminTableColumn(label: 'Severity', fixedWidth: 115),
              AdminTableColumn(
                label: 'Timestamp',
                fixedWidth: 155,
                alignment: Alignment.centerRight,
              ),
            ],
            rowCount: events.length,
            cellBuilder: (ctx, i, col) {
              final ev = events[i];
              final sevColor = ev.severity == 'Security'
                  ? AdminColors.dangerRed
                  : (ev.severity == 'Elevated'
                      ? AppTheme.orange
                      : AdminColors.infoBlue);

              switch (col) {
                case 0:
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: sevColor.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          ev.severity == 'Security'
                              ? Icons.shield_outlined
                              : Icons.receipt_long_outlined,
                          color: sevColor,
                          size: 15,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              ev.action,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AdminColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ev.id,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 11,
                                color: AdminColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                case 1:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        ev.actor,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ev.actorRole,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 2:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        ev.target,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ev.module,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textSecondary,
                        ),
                      ),
                    ],
                  );
                case 3:
                  return AdminStatusChip(label: ev.severity, color: sevColor);
                case 4:
                  return Text(
                    ev.timestamp,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
            mobileRowBuilder: (ctx, i) {
              final ev = events[i];
              final sevColor = ev.severity == 'Security'
                  ? AdminColors.dangerRed
                  : (ev.severity == 'Elevated'
                      ? AppTheme.orange
                      : AdminColors.infoBlue);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      AdminStatusChip(label: ev.severity, color: sevColor),
                      Text(
                        ev.timestamp,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ev.action,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AdminColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${ev.id} · Actor: ${ev.actor} (${ev.actorRole}) · Target: ${ev.target} · Module: ${ev.module}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Website & Notification Settings (/admin/settings) — Blueprint Part 02 §10.
class AdminSettingsView extends StatefulWidget {
  const AdminSettingsView({super.key});

  @override
  State<AdminSettingsView> createState() => _AdminSettingsViewState();
}

class _AdminSettingsViewState extends State<AdminSettingsView> {
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _officeCtrl;
  late bool _searchEnabled;
  late bool _receiptsEnabled;
  late bool _clotreeLive;
  late bool _assuredLive;
  late bool _strictMfa;

  @override
  void initState() {
    super.initState();
    final s = AdminStore.instance;
    _emailCtrl = TextEditingController(text: s.companyEmail);
    _phoneCtrl = TextEditingController(text: s.supportPhone);
    _officeCtrl = TextEditingController(text: s.registeredOffice);
    _searchEnabled = s.enablePublicSearchModal;
    _receiptsEnabled = s.enableAutoEnquiryReceipts;
    _clotreeLive = s.clotreeExternalLive;
    _assuredLive = s.assuredExternalLive;
    _strictMfa = s.enforceMfaForPrivileged;
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _officeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canManageUsersAndSettings) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Website & System Settings',
        requiredRoles: 'R01 Managing Director, R02 System Administrator',
        currentRoleLabel: '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminSectionCard(
          title: 'Global Corporate Contact & Feature Controls',
          subtitle: 'Manage verified public contact channels, associated-company launch flags, and security policies',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (ctx, c) {
                  final wide = c.maxWidth >= 680;
                  final emailField = TextField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Corporate Contact Email',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  );
                  final phoneField = TextField(
                    controller: _phoneCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Corporate Phone Number',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  );
                  if (!wide) {
                    return Column(
                      children: [
                        emailField,
                        const SizedBox(height: 12),
                        phoneField,
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: emailField),
                      const SizedBox(width: 14),
                      Expanded(child: phoneField),
                    ],
                  );
                },
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _officeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Registered Office Location',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 20),
              const Divider(color: AdminColors.border),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Enable Public Global Search Modal',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AdminColors.textPrimary,
                  ),
                ),
                subtitle: const Text(
                  'Indexes published public pages only; excludes admin, CRM and candidate data.',
                  style: TextStyle(fontSize: 12, color: AdminColors.textMuted),
                ),
                value: _searchEnabled,
                activeThumbColor: AppTheme.orange,
                onChanged: (v) => setState(() => _searchEnabled = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Automated Enquiry & Application Receipts',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AdminColors.textPrimary,
                  ),
                ),
                subtitle: const Text(
                  'Issues unique reference code via transactional SPF/DKIM/DMARC mail without exposing internal notes.',
                  style: TextStyle(fontSize: 12, color: AdminColors.textMuted),
                ),
                value: _receiptsEnabled,
                activeThumbColor: AppTheme.orange,
                onChanged: (v) => setState(() => _receiptsEnabled = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'CLOTREE Official External Website Live',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AdminColors.textPrimary,
                  ),
                ),
                subtitle: const Text(
                  'Enable once official verified CLOTREE production domain is confirmed.',
                  style: TextStyle(fontSize: 12, color: AdminColors.textMuted),
                ),
                value: _clotreeLive,
                activeThumbColor: AppTheme.orange,
                onChanged: (v) => setState(() => _clotreeLive = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Assured Real Estate Official External Website Live',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AdminColors.textPrimary,
                  ),
                ),
                subtitle: const Text(
                  'Enable once official verified Assured portal domain is confirmed.',
                  style: TextStyle(fontSize: 12, color: AdminColors.textMuted),
                ),
                value: _assuredLive,
                activeThumbColor: AppTheme.orange,
                onChanged: (v) => setState(() => _assuredLive = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Require MFA for All Privileged Admin Roles',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AdminColors.textPrimary,
                  ),
                ),
                subtitle: const Text(
                  'Mandated by Blueprint Part 09 Section 13.',
                  style: TextStyle(fontSize: 12, color: AdminColors.textMuted),
                ),
                value: _strictMfa,
                activeThumbColor: AdminColors.successGreen,
                onChanged: (v) => setState(() => _strictMfa = v),
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () {
                    store.updateSettings(
                      email: _emailCtrl.text.trim(),
                      phone: _phoneCtrl.text.trim(),
                      office: _officeCtrl.text.trim(),
                      searchEnabled: _searchEnabled,
                      receiptsEnabled: _receiptsEnabled,
                      clotreeLive: _clotreeLive,
                      assuredLive: _assuredLive,
                      strictMfa: _strictMfa,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Website & security settings saved and recorded in Audit Log.'),
                        backgroundColor: AdminColors.successGreen,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.orange,
                    foregroundColor: AppTheme.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text(
                    'Save Configuration',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                    ),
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
