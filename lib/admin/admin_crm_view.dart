import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';

/// CRM & Restricted Investor Enquiry System (/admin/crm) — Blueprint Part 10 §8–12.
class AdminCrmView extends StatefulWidget {
  const AdminCrmView({super.key});

  @override
  State<AdminCrmView> createState() => _AdminCrmViewState();
}

class _AdminCrmViewState extends State<AdminCrmView> {
  EnquiryCategory? _categoryFilter;
  String _search = '';

  Color _priorityColor(EnquiryPriority p) {
    switch (p) {
      case EnquiryPriority.critical:
        return AdminColors.dangerRed;
      case EnquiryPriority.high:
        return AppTheme.orange;
      case EnquiryPriority.normal:
        return AdminColors.infoBlue;
      case EnquiryPriority.low:
        return AdminColors.neutralSlate;
    }
  }

  Color _statusColor(EnquiryStatus s) {
    switch (s) {
      case EnquiryStatus.newLead:
        return AppTheme.orange;
      case EnquiryStatus.inReview:
      case EnquiryStatus.assigned:
        return AdminColors.warningAmber;
      case EnquiryStatus.inProgress:
      case EnquiryStatus.meetingScheduled:
      case EnquiryStatus.qualified:
        return AdminColors.infoBlue;
      case EnquiryStatus.resolved:
        return AdminColors.successGreen;
      case EnquiryStatus.closed:
        return AdminColors.neutralSlate;
    }
  }

  void _openEnquiryDetail(BuildContext context, CrmEnquiryRecord enq) {
    final noteCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dlgCtx) {
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final store = AdminStore.instance;
            return Dialog(
              backgroundColor: AdminColors.cardBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680, maxHeight: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Modal Header
                    Container(
                      padding: const EdgeInsets.fromLTRB(22, 18, 16, 16),
                      decoration: const BoxDecoration(
                        color: AppTheme.navyDark,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(14),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            enq.isRestricted
                                ? Icons.shield_outlined
                                : Icons.mail_outline_rounded,
                            color: AppTheme.orange,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${enq.referenceCode} · ${enq.senderName}',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.white,
                                  ),
                                ),
                                Text(
                                  '${enq.organisation} · ${enq.category.label}',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 12,
                                    color: Color(0xFF94A3B8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close_rounded,
                                color: AppTheme.silver),
                            onPressed: () => Navigator.of(dlgCtx).pop(),
                          ),
                        ],
                      ),
                    ),

                    // Body
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (enq.isRestricted) ...[
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AdminColors.warningAmber
                                      .withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AdminColors.warningAmber
                                        .withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Row(
                                  children: const [
                                    Icon(Icons.lock_outline_rounded,
                                        color: AdminColors.warningAmber,
                                        size: 16),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Restricted Investor Queue: Non-public documents require NDA verification & MD approval before sharing.',
                                        style: TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AdminColors.warningAmber,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],

                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                AdminStatusChip(
                                  label: enq.status.label,
                                  color: _statusColor(enq.status),
                                ),
                                AdminStatusChip(
                                  label: '${enq.priority.name.toUpperCase()} PRIORITY',
                                  color: _priorityColor(enq.priority),
                                ),
                                AdminStatusChip(
                                  label: 'SLA Follow-up: ${enq.targetFollowUp}',
                                  color: AdminColors.neutralSlate,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Contact Email: ${enq.email}  ·  Received: ${enq.receivedDate}',
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 12.5,
                                color: AdminColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AdminColors.canvasBg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AdminColors.border),
                              ),
                              child: Text(
                                enq.message,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13.5,
                                  color: AdminColors.textPrimary,
                                  height: 1.55,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),

                            // Controls: Status & Owner Assignment
                            Wrap(
                              spacing: 16,
                              runSpacing: 12,
                              children: [
                                SizedBox(
                                  width: 240,
                                  child: DropdownButtonFormField<EnquiryStatus>(
                                    initialValue: enq.status,
                                    isExpanded: true,
                                    dropdownColor: AdminColors.cardBg,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 13,
                                      color: AdminColors.textPrimary,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Pipeline Status',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                    items: EnquiryStatus.values
                                        .map((s) => DropdownMenuItem(
                                              value: s,
                                              child: Text(
                                                s.label,
                                                style: const TextStyle(
                                                  fontFamily:
                                                      AppTheme.fontFamily,
                                                  fontSize: 13,
                                                  color:
                                                      AdminColors.textPrimary,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    onChanged: (next) {
                                      if (next != null) {
                                        store.updateEnquiryStatus(enq, next);
                                        setDlgState(() {});
                                      }
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 240,
                                  child: DropdownButtonFormField<String>(
                                    initialValue: enq.assignedOwner,
                                    isExpanded: true,
                                    dropdownColor: AdminColors.cardBg,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 13,
                                      color: AdminColors.textPrimary,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Assigned Owner',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                    items: const [
                                      'M.K. Choudhury',
                                      'P. Goswami',
                                      'R. Sarma',
                                      'K. Kalita',
                                    ]
                                        .map((o) => DropdownMenuItem(
                                              value: o,
                                              child: Text(
                                                o,
                                                style: const TextStyle(
                                                  fontFamily:
                                                      AppTheme.fontFamily,
                                                  fontSize: 13,
                                                  color:
                                                      AdminColors.textPrimary,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    onChanged: (owner) {
                                      if (owner != null) {
                                        store.assignEnquiryOwner(enq, owner);
                                        setDlgState(() {});
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                            const Text(
                              'Internal CRM Activity Notes (Private)',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AdminColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: noteCtrl,
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 13,
                                      color: AdminColors.textPrimary,
                                    ),
                                    decoration: const InputDecoration(
                                      hintText:
                                          'Add screening or follow-up note...',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    if (noteCtrl.text.trim().isEmpty) return;
                                    store.addEnquiryNote(enq, noteCtrl.text);
                                    noteCtrl.clear();
                                    setDlgState(() {});
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.orange,
                                    foregroundColor: AppTheme.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 13),
                                  ),
                                  icon: const Icon(Icons.add_comment_outlined,
                                      size: 16),
                                  label: const Text('Add Note'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            if (enq.notes.isEmpty)
                              const Text(
                                'No internal activity notes yet.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 12,
                                  color: AdminColors.textMuted,
                                ),
                              )
                            else
                              ...enq.notes.map((n) => Container(
                                    width: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 8),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AdminColors.canvasBg,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: AdminColors.border),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${n.author} · ${n.timestamp}',
                                          style: const TextStyle(
                                            fontFamily: AppTheme.fontFamily,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AdminColors.textSecondary,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          n.body,
                                          style: const TextStyle(
                                            fontFamily: AppTheme.fontFamily,
                                            fontSize: 12.5,
                                            color: AdminColors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).then((_) => noteCtrl.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canAccessCrm) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Enquiry & Investor CRM',
        requiredRoles: 'R01 Managing Director, R07 CRM Manager',
        currentRoleLabel:
            '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final cleanSearch = _search.trim().toLowerCase();
    final filtered = store.crmEnquiries.where((e) {
      if (_categoryFilter != null && e.category != _categoryFilter) return false;
      if (cleanSearch.isEmpty) return true;
      return e.referenceCode.toLowerCase().contains(cleanSearch) ||
          e.senderName.toLowerCase().contains(cleanSearch) ||
          e.organisation.toLowerCase().contains(cleanSearch) ||
          e.message.toLowerCase().contains(cleanSearch);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Search & Filter Bar
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text('All (${store.crmEnquiries.length})'),
                  selected: _categoryFilter == null,
                  selectedColor: AppTheme.orange,
                  backgroundColor: AdminColors.cardBg,
                  labelStyle: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _categoryFilter == null
                        ? AppTheme.white
                        : AdminColors.textPrimary,
                  ),
                  onSelected: (_) => setState(() => _categoryFilter = null),
                ),
                ...EnquiryCategory.values.map((cat) {
                  final sel = _categoryFilter == cat;
                  return ChoiceChip(
                    label: Text(cat.label),
                    selected: sel,
                    selectedColor: AppTheme.orange,
                    backgroundColor: AdminColors.cardBg,
                    labelStyle: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: sel ? AppTheme.white : AdminColors.textPrimary,
                    ),
                    onSelected: (_) => setState(() => _categoryFilter = cat),
                  );
                }),
              ],
            ),
            SizedBox(
              width: 260,
              child: TextField(
                onChanged: (v) => setState(() => _search = v),
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  color: AdminColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search ref, sender or company...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 18),
                  filled: true,
                  fillColor: AdminColors.cardBg,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AdminColors.border),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Enquiries Inbox Table
        AdminSectionCard(
          title: 'Corporate Enquiry & Restricted Investor Inbox',
          subtitle:
              'Click any enquiry to triage, assign owner, update pipeline status, or record private notes',
          padding: EdgeInsets.zero,
          child: AdminDataTable(
            minTableWidth: 960,
            emptyMessage: 'No enquiries match the active filter.',
            onRowTap: (i) => _openEnquiryDetail(context, filtered[i]),
            columns: const [
              AdminTableColumn(label: 'Ref & Date', fixedWidth: 122),
              AdminTableColumn(label: 'Sender & Summary', flex: 3),
              AdminTableColumn(label: 'Pathway', fixedWidth: 170),
              AdminTableColumn(label: 'Status & Priority', fixedWidth: 165),
              AdminTableColumn(label: 'Owner & Notes', fixedWidth: 145),
              AdminTableColumn(
                label: 'Actions',
                fixedWidth: 145,
                alignment: Alignment.centerRight,
              ),
            ],
            rowCount: filtered.length,
            cellBuilder: (ctx, i, col) {
              final enq = filtered[i];
              switch (col) {
                case 0:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        enq.referenceCode,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.orange,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        enq.receivedDate,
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
                        '${enq.senderName} (${enq.organisation})',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        enq.message,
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
                case 2:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        enq.category.label,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      if (enq.isRestricted) ...[
                        const SizedBox(height: 5),
                        const AdminStatusChip(
                          label: 'Restricted Investor',
                          color: AdminColors.dangerRed,
                          icon: Icons.lock_outline_rounded,
                        ),
                      ],
                    ],
                  );
                case 3:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdminStatusChip(
                        label: enq.status.label,
                        color: _statusColor(enq.status),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Priority: ${enq.priority.name.toUpperCase()}',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _priorityColor(enq.priority),
                        ),
                      ),
                    ],
                  );
                case 4:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        enq.assignedOwner,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Notes: ${enq.notes.length}',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 5:
                  return OutlinedButton.icon(
                    onPressed: () => _openEnquiryDetail(context, enq),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AdminColors.textPrimary,
                      side: const BorderSide(color: AdminColors.border),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 14),
                    label: const Text(
                      'Manage Lead',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                      ),
                    ),
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
            mobileRowBuilder: (ctx, i) {
              final enq = filtered[i];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        enq.referenceCode,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.orange,
                        ),
                      ),
                      AdminStatusChip(
                        label: enq.status.label,
                        color: _statusColor(enq.status),
                      ),
                      if (enq.isRestricted)
                        const AdminStatusChip(
                          label: 'Restricted Investor',
                          color: AdminColors.dangerRed,
                          icon: Icons.lock_outline_rounded,
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${enq.senderName} (${enq.organisation})',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AdminColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    enq.message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12.5,
                      color: AdminColors.textSecondary,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Pathway: ${enq.category.label} · Owner: ${enq.assignedOwner} · Received: ${enq.receivedDate} · Notes: ${enq.notes.length}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => _openEnquiryDetail(context, enq),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AdminColors.textPrimary,
                      side: const BorderSide(color: AdminColors.border),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 15),
                    label: const Text(
                      'Manage Lead',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                      ),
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
