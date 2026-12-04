import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';

/// Content Management & Approval Centre (/admin/cms) matching Blueprint Part 09 §11.1.
class AdminCmsView extends StatefulWidget {
  const AdminCmsView({super.key});

  @override
  State<AdminCmsView> createState() => _AdminCmsViewState();
}

class _AdminCmsViewState extends State<AdminCmsView> {
  CmsStatus? _filterStatus;

  Color _statusColor(CmsStatus s) {
    switch (s) {
      case CmsStatus.draft:
        return AdminColors.neutralSlate;
      case CmsStatus.inReview:
        return AdminColors.warningAmber;
      case CmsStatus.approved:
        return AdminColors.infoBlue;
      case CmsStatus.published:
        return AdminColors.successGreen;
    }
  }

  String _statusLabel(CmsStatus s) {
    switch (s) {
      case CmsStatus.draft:
        return 'Draft';
      case CmsStatus.inReview:
        return 'In Review';
      case CmsStatus.approved:
        return 'MD Approved';
      case CmsStatus.published:
        return 'Published';
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canManageCms) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Content & Approval Centre',
        requiredRoles: 'R01 Managing Director, R03 Content Manager, R05 Portfolio Manager',
        currentRoleLabel: '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final pages = _filterStatus == null
        ? store.cmsPages
        : store.cmsPages.where((p) => p.status == _filterStatus).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Workflow Policy Notice
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AdminColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AdminColors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.policy_outlined,
                  color: AppTheme.orange, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Separation of Duties Enforcement (Blueprint Part 09)',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AdminColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'High-risk corporate claims, ownership wording, and legal disclosures require Managing Director (R01) approval before publishing.',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        color: AdminColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // Filter Chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _FilterChipBtn(
              label: 'All (${store.cmsPages.length})',
              selected: _filterStatus == null,
              onTap: () => setState(() => _filterStatus = null),
            ),
            ...CmsStatus.values.map((s) {
              final count = store.cmsPages.where((p) => p.status == s).length;
              return _FilterChipBtn(
                label: '${_statusLabel(s)} ($count)',
                selected: _filterStatus == s,
                onTap: () => setState(() => _filterStatus = s),
              );
            }),
          ],
        ),

        const SizedBox(height: 16),

        // Pages Table
        AdminSectionCard(
          title: 'Corporate Pages & Revision Workflow',
          subtitle:
              'Manage drafts, submit for review, approve and publish controlled pages',
          padding: EdgeInsets.zero,
          child: AdminDataTable(
            minTableWidth: 920,
            columns: const [
              AdminTableColumn(label: 'Page & Summary', flex: 3),
              AdminTableColumn(label: 'Route & Rev', flex: 2),
              AdminTableColumn(label: 'Owner & Updated', fixedWidth: 150),
              AdminTableColumn(label: 'Status & Approval', fixedWidth: 185),
              AdminTableColumn(
                label: 'Actions',
                fixedWidth: 270,
                alignment: Alignment.centerRight,
              ),
            ],
            rowCount: pages.length,
            cellBuilder: (ctx, i, col) {
              final page = pages[i];
              switch (col) {
                case 0:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        page.title,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        page.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          color: AdminColors.textSecondary,
                          height: 1.35,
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
                        page.route,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.infoBlue,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${page.id} · ${page.revision}',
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
                        page.owner,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        page.lastUpdated,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 3:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdminStatusChip(
                        label: _statusLabel(page.status),
                        color: _statusColor(page.status),
                      ),
                      if (page.requiresMdApproval) ...[
                        const SizedBox(height: 5),
                        const AdminStatusChip(
                          label: 'MD Sign-off Req.',
                          color: AdminColors.dangerRed,
                          icon: Icons.verified_outlined,
                        ),
                      ],
                    ],
                  );
                case 4:
                  return _CmsActionsGroup(
                    page: page,
                    canMdApprove: store.canApproveHighRisk,
                    canPublish: store.canPublishContent,
                    alignEnd: true,
                    onPreview: () => context.go(page.route),
                    onSubmitReview: () =>
                        store.advanceCmsStatus(page, CmsStatus.inReview),
                    onApprove: () =>
                        store.advanceCmsStatus(page, CmsStatus.approved),
                    onPublish: () =>
                        store.advanceCmsStatus(page, CmsStatus.published),
                    onRevertDraft: () =>
                        store.advanceCmsStatus(page, CmsStatus.draft),
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
            mobileRowBuilder: (ctx, i) {
              final page = pages[i];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        page.title,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      AdminStatusChip(
                        label: _statusLabel(page.status),
                        color: _statusColor(page.status),
                      ),
                      if (page.requiresMdApproval)
                        const AdminStatusChip(
                          label: 'MD Sign-off Req.',
                          color: AdminColors.dangerRed,
                          icon: Icons.verified_outlined,
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    page.summary,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12.5,
                      color: AdminColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${page.id} · ${page.route} · ${page.revision} · ${page.owner} · ${page.lastUpdated}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _CmsActionsGroup(
                    page: page,
                    canMdApprove: store.canApproveHighRisk,
                    canPublish: store.canPublishContent,
                    alignEnd: false,
                    onPreview: () => context.go(page.route),
                    onSubmitReview: () =>
                        store.advanceCmsStatus(page, CmsStatus.inReview),
                    onApprove: () =>
                        store.advanceCmsStatus(page, CmsStatus.approved),
                    onPublish: () =>
                        store.advanceCmsStatus(page, CmsStatus.published),
                    onRevertDraft: () =>
                        store.advanceCmsStatus(page, CmsStatus.draft),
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

class _CmsActionsGroup extends StatelessWidget {
  const _CmsActionsGroup({
    required this.page,
    required this.canMdApprove,
    required this.canPublish,
    required this.alignEnd,
    required this.onPreview,
    required this.onSubmitReview,
    required this.onApprove,
    required this.onPublish,
    required this.onRevertDraft,
  });

  final CmsPageRecord page;
  final bool canMdApprove;
  final bool canPublish;
  final bool alignEnd;
  final VoidCallback onPreview;
  final VoidCallback onSubmitReview;
  final VoidCallback onApprove;
  final VoidCallback onPublish;
  final VoidCallback onRevertDraft;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: alignEnd ? WrapAlignment.end : WrapAlignment.start,
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: onPreview,
          style: OutlinedButton.styleFrom(
            foregroundColor: AdminColors.textPrimary,
            side: const BorderSide(color: AdminColors.border),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          icon: const Icon(Icons.open_in_new_rounded, size: 14),
          label: const Text(
            'Preview',
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 12),
          ),
        ),
        if (page.status == CmsStatus.draft)
          ElevatedButton.icon(
            onPressed: onSubmitReview,
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.infoBlue,
              foregroundColor: AppTheme.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            icon: const Icon(Icons.send_outlined, size: 14),
            label: const Text(
              'Submit Review',
              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 12),
            ),
          ),
        if (page.status == CmsStatus.inReview &&
            (!page.requiresMdApproval || canMdApprove))
          ElevatedButton.icon(
            onPressed: onApprove,
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.successGreen,
              foregroundColor: AppTheme.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            icon: const Icon(Icons.check_circle_outline_rounded, size: 14),
            label: const Text(
              'Approve Revision',
              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 12),
            ),
          ),
        if (page.status == CmsStatus.approved && canPublish)
          ElevatedButton.icon(
            onPressed: onPublish,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.orange,
              foregroundColor: AppTheme.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            icon: const Icon(Icons.publish_outlined, size: 14),
            label: const Text(
              'Publish Live',
              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 12),
            ),
          ),
        if (page.status == CmsStatus.published)
          OutlinedButton.icon(
            onPressed: onRevertDraft,
            style: OutlinedButton.styleFrom(
              foregroundColor: AdminColors.warningAmber,
              side: const BorderSide(color: AdminColors.border),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            icon: const Icon(Icons.edit_note_rounded, size: 15),
            label: const Text(
              'New Draft',
              style: TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 12),
            ),
          ),
      ],
    );
  }
}

/// Portfolio & Associated Companies Administration View (/admin/portfolio).
class AdminPortfolioView extends StatefulWidget {
  const AdminPortfolioView({super.key});

  @override
  State<AdminPortfolioView> createState() => _AdminPortfolioViewState();
}

class _AdminPortfolioViewState extends State<AdminPortfolioView> {
  String _typeFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canManageCms) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Portfolio & Associated Companies',
        requiredRoles: 'R01 Managing Director, R03 Content Manager, R05 Portfolio Manager',
        currentRoleLabel: '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final types = ['All', 'Product', 'Ecosystem', 'Upcoming Initiative', 'Associated Company'];
    final list = _typeFilter == 'All'
        ? store.portfolioRecords
        : store.portfolioRecords.where((r) => r.typeLabel == _typeFilter).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: types.map((t) {
            return _FilterChipBtn(
              label: t,
              selected: _typeFilter == t,
              onTap: () => setState(() => _typeFilter = t),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        AdminSectionCard(
          title: 'Portfolio Projects & Independent Associated Companies',
          subtitle:
              'Verify structured statuses, disclosure approval & public route visibility',
          padding: EdgeInsets.zero,
          child: AdminDataTable(
            minTableWidth: 960,
            columns: const [
              AdminTableColumn(label: 'Project / Company', flex: 3),
              AdminTableColumn(label: 'Type & Sector', flex: 2),
              AdminTableColumn(label: 'Status', fixedWidth: 160),
              AdminTableColumn(label: 'Disclosure', fixedWidth: 175),
              AdminTableColumn(
                label: 'Public',
                fixedWidth: 74,
                alignment: Alignment.center,
              ),
              AdminTableColumn(
                label: 'Actions',
                fixedWidth: 265,
                alignment: Alignment.centerRight,
              ),
            ],
            rowCount: list.length,
            cellBuilder: (ctx, i, col) {
              final rec = list[i];
              final publicRoute = rec.typeLabel == 'Associated Company'
                  ? '/associated-companies/${rec.slug}'
                  : '/portfolio/${rec.slug}';
              final statusCol = rec.statusLabel == 'Operating Business'
                  ? AdminColors.successGreen
                  : (rec.statusLabel == 'Upcoming'
                      ? AdminColors.infoBlue
                      : AppTheme.orange);

              switch (col) {
                case 0:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        rec.name,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Owner: ${rec.owner} · Verified: ${rec.lastVerified}',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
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
                        rec.typeLabel,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        rec.sector,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textSecondary,
                        ),
                      ),
                    ],
                  );
                case 2:
                  return AdminStatusChip(
                    label: rec.statusLabel,
                    color: statusCol,
                  );
                case 3:
                  return AdminStatusChip(
                    label: rec.disclosureApproved
                        ? 'Disclosure Approved'
                        : 'Pending MD Disclosure',
                    color: rec.disclosureApproved
                        ? AdminColors.successGreen
                        : AdminColors.warningAmber,
                  );
                case 4:
                  return Switch(
                    value: rec.visibilityPublic,
                    activeThumbColor: AppTheme.orange,
                    onChanged: (_) => store.togglePortfolioVisibility(rec),
                  );
                case 5:
                  return Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => context.go(publicRoute),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AdminColors.textPrimary,
                          side: const BorderSide(color: AdminColors.border),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                        ),
                        icon: const Icon(Icons.visibility_outlined, size: 14),
                        label: const Text(
                          'View Page',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (!rec.disclosureApproved && store.canApproveHighRisk)
                        ElevatedButton.icon(
                          onPressed: () =>
                              store.approvePortfolioDisclosure(rec),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AdminColors.successGreen,
                            foregroundColor: AppTheme.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                          ),
                          icon: const Icon(Icons.verified_outlined, size: 14),
                          label: const Text(
                            'Approve Disclosure',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
            mobileRowBuilder: (ctx, i) {
              final rec = list[i];
              final publicRoute = rec.typeLabel == 'Associated Company'
                  ? '/associated-companies/${rec.slug}'
                  : '/portfolio/${rec.slug}';
              final statusCol = rec.statusLabel == 'Operating Business'
                  ? AdminColors.successGreen
                  : (rec.statusLabel == 'Upcoming'
                      ? AdminColors.infoBlue
                      : AppTheme.orange);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        rec.name,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      AdminStatusChip(label: rec.statusLabel, color: statusCol),
                      AdminStatusChip(
                        label: rec.disclosureApproved
                            ? 'Disclosure Approved'
                            : 'Pending MD Disclosure',
                        color: rec.disclosureApproved
                            ? AdminColors.successGreen
                            : AdminColors.warningAmber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${rec.typeLabel} · Sector: ${rec.sector} · Owner: ${rec.owner} · Verified: ${rec.lastVerified}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      color: AdminColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => context.go(publicRoute),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AdminColors.textPrimary,
                          side: const BorderSide(color: AdminColors.border),
                        ),
                        icon: const Icon(Icons.visibility_outlined, size: 15),
                        label: const Text(
                          'View Page',
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (!rec.disclosureApproved && store.canApproveHighRisk)
                        ElevatedButton.icon(
                          onPressed: () =>
                              store.approvePortfolioDisclosure(rec),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AdminColors.successGreen,
                            foregroundColor: AppTheme.white,
                            elevation: 0,
                          ),
                          icon: const Icon(Icons.verified_outlined, size: 15),
                          label: const Text(
                            'Approve Disclosure',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Public:',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AdminColors.textSecondary,
                            ),
                          ),
                          Switch(
                            value: rec.visibilityPublic,
                            activeThumbColor: AppTheme.orange,
                            onChanged: (_) =>
                                store.togglePortfolioVisibility(rec),
                          ),
                        ],
                      ),
                    ],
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

class _FilterChipBtn extends StatelessWidget {
  const _FilterChipBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppTheme.orange,
      backgroundColor: AdminColors.cardBg,
      side: BorderSide(
        color: selected ? AppTheme.orange : AdminColors.border,
      ),
      labelStyle: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: selected ? AppTheme.white : AdminColors.textPrimary,
      ),
    );
  }
}
