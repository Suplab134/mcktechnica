import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';

/// Recruitment & Candidate Management (/admin/recruitment) — Blueprint Part 10 §13–17.
class AdminRecruitmentView extends StatefulWidget {
  const AdminRecruitmentView({super.key});

  @override
  State<AdminRecruitmentView> createState() => _AdminRecruitmentViewState();
}

class _AdminRecruitmentViewState extends State<AdminRecruitmentView> {
  int _tabIndex = 0; // 0 = Candidates, 1 = Vacancies

  Color _vacancyColor(VacancyStatus s) {
    switch (s) {
      case VacancyStatus.draft:
        return AdminColors.neutralSlate;
      case VacancyStatus.pendingApproval:
        return AdminColors.warningAmber;
      case VacancyStatus.open:
        return AdminColors.successGreen;
      case VacancyStatus.closed:
        return AdminColors.dangerRed;
    }
  }

  Color _stageColor(CandidateStage st) {
    switch (st) {
      case CandidateStage.submitted:
        return AdminColors.neutralSlate;
      case CandidateStage.screening:
        return AdminColors.warningAmber;
      case CandidateStage.shortlisted:
      case CandidateStage.interviewScheduled:
        return AdminColors.infoBlue;
      case CandidateStage.selected:
        return AdminColors.successGreen;
      case CandidateStage.rejected:
        return AdminColors.dangerRed;
    }
  }

  void _openCandidateModal(BuildContext context, CandidateRecord cand) {
    final scheduleCtrl = TextEditingController(text: cand.interviewSchedule ?? '');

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
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 16, 14, 16),
                      decoration: const BoxDecoration(
                        color: AppTheme.navyDark,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(14),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.person_search_outlined,
                              color: AppTheme.orange, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${cand.id} · ${cand.name}',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.white,
                                  ),
                                ),
                                Text(
                                  cand.vacancyTitle,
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
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AdminStatusChip(
                            label: cand.stage.label,
                            color: _stageColor(cand.stage),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Email: ${cand.email}\nLocation: ${cand.location}\nApplied: ${cand.appliedDate} · Assigned Recruiter: ${cand.recruiter}',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12.5,
                              color: AdminColors.textSecondary,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AdminColors.canvasBg,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AdminColors.border),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.description_outlined,
                                    size: 16, color: AdminColors.infoBlue),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Private Storage File: ${cand.resumeRef} (Malware Scanned)',
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AdminColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<CandidateStage>(
                            initialValue: cand.stage,
                            dropdownColor: AdminColors.cardBg,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13,
                              color: AdminColors.textPrimary,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Application Pipeline Stage',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            items: CandidateStage.values
                                .map((st) => DropdownMenuItem(
                                      value: st,
                                      child: Text(
                                        st.label,
                                        style: const TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 13,
                                          color: AdminColors.textPrimary,
                                        ),
                                      ),
                                    ))
                                .toList(),
                            onChanged: (next) {
                              if (next != null) {
                                store.updateCandidateStage(cand, next);
                                setDlgState(() {});
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: scheduleCtrl,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13,
                              color: AdminColors.textPrimary,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Interview Schedule (IST Date/Time & Mode)',
                              hintText: 'e.g. 06 Dec 2026 · 14:00 IST (Video Call)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {
                                  store.updateCandidateStage(
                                    cand,
                                    CandidateStage.interviewScheduled,
                                    interviewDetails: scheduleCtrl.text.trim(),
                                  );
                                  Navigator.of(dlgCtx).pop();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.orange,
                                  foregroundColor: AppTheme.white,
                                  elevation: 0,
                                ),
                                icon: const Icon(Icons.event_available_outlined,
                                    size: 16),
                                label: const Text('Save Schedule'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).then((_) => scheduleCtrl.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canAccessRecruitment) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Recruitment & Candidate Records',
        requiredRoles: 'R01 Managing Director, R09 HR / Recruitment Manager',
        currentRoleLabel:
            '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sub-navigation Tabs
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text('Candidate Pipeline (${store.candidates.length})'),
              selected: _tabIndex == 0,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _tabIndex == 0 ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _tabIndex = 0),
            ),
            ChoiceChip(
              label: Text('Vacancy Manager (${store.vacancies.length})'),
              selected: _tabIndex == 1,
              selectedColor: AppTheme.orange,
              backgroundColor: AdminColors.cardBg,
              labelStyle: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _tabIndex == 1 ? AppTheme.white : AdminColors.textPrimary,
              ),
              onSelected: (_) => setState(() => _tabIndex = 1),
            ),
          ],
        ),

        const SizedBox(height: 16),

        if (_tabIndex == 0)
          AdminSectionCard(
            title: 'Candidate Application Inbox',
            subtitle:
                'Private candidate records — separated from public media storage and public indexing',
            padding: EdgeInsets.zero,
            child: AdminDataTable(
              minTableWidth: 960,
              onRowTap: (i) => _openCandidateModal(context, store.candidates[i]),
              columns: const [
                AdminTableColumn(label: 'ID & Candidate', flex: 2),
                AdminTableColumn(label: 'Vacancy & Dept', flex: 3),
                AdminTableColumn(label: 'Location & Recruiter', flex: 2),
                AdminTableColumn(label: 'Stage & Schedule', fixedWidth: 205),
                AdminTableColumn(
                  label: 'Actions',
                  fixedWidth: 185,
                  alignment: Alignment.centerRight,
                ),
              ],
              rowCount: store.candidates.length,
              cellBuilder: (ctx, i, col) {
                final cand = store.candidates[i];
                switch (col) {
                  case 0:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          cand.name,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${cand.id} · Applied: ${cand.appliedDate}',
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
                          cand.vacancyTitle,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          cand.department,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11.5,
                            color: AdminColors.textSecondary,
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
                          cand.location,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Recruiter: ${cand.recruiter}',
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
                          label: cand.stage.label,
                          color: _stageColor(cand.stage),
                        ),
                        if (cand.interviewSchedule != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            cand.interviewSchedule!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 11,
                              color: AdminColors.textMuted,
                            ),
                          ),
                        ],
                      ],
                    );
                  case 4:
                    return OutlinedButton.icon(
                      onPressed: () => _openCandidateModal(context, cand),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AdminColors.textPrimary,
                        side: const BorderSide(color: AdminColors.border),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      icon: const Icon(Icons.manage_accounts_outlined, size: 15),
                      label: const Text(
                        'Review & Schedule',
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
                final cand = store.candidates[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${cand.id} · ${cand.name}',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        AdminStatusChip(
                          label: cand.stage.label,
                          color: _stageColor(cand.stage),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${cand.vacancyTitle} (${cand.department})',
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AdminColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Location: ${cand.location} · Recruiter: ${cand.recruiter} · Applied: ${cand.appliedDate}'
                      '${cand.interviewSchedule != null ? ' · Interview: ${cand.interviewSchedule}' : ''}',
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        color: AdminColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => _openCandidateModal(context, cand),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AdminColors.textPrimary,
                        side: const BorderSide(color: AdminColors.border),
                      ),
                      icon: const Icon(Icons.manage_accounts_outlined, size: 16),
                      label: const Text(
                        'Review & Schedule',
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
          )
        else
          AdminSectionCard(
            title: 'Approved Vacancies & Hiring Workflow',
            subtitle:
                'Only approved open positions are exposed on the public /careers route',
            padding: EdgeInsets.zero,
            child: AdminDataTable(
              minTableWidth: 920,
              columns: const [
                AdminTableColumn(label: 'ID & Role Title', flex: 3),
                AdminTableColumn(label: 'Department', fixedWidth: 165),
                AdminTableColumn(label: 'Location & Type', flex: 2),
                AdminTableColumn(label: 'Pipeline & Deadline', fixedWidth: 155),
                AdminTableColumn(label: 'Status', fixedWidth: 150),
                AdminTableColumn(
                  label: 'Actions',
                  fixedWidth: 190,
                  alignment: Alignment.centerRight,
                ),
              ],
              rowCount: store.vacancies.length,
              cellBuilder: (ctx, i, col) {
                final vac = store.vacancies[i];
                switch (col) {
                  case 0:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          vac.title,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          vac.id,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.orange,
                          ),
                        ),
                      ],
                    );
                  case 1:
                    return Text(
                      vac.department,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AdminColors.textPrimary,
                      ),
                    );
                  case 2:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          vac.location,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          vac.employmentType,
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
                        Text(
                          '${vac.applicantCount} Applicants',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Deadline: ${vac.deadline}',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11.5,
                            color: AdminColors.textMuted,
                          ),
                        ),
                      ],
                    );
                  case 4:
                    return AdminStatusChip(
                      label: vac.status.name.toUpperCase(),
                      color: _vacancyColor(vac.status),
                    );
                  case 5:
                    return Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        if (vac.status == VacancyStatus.draft)
                          ElevatedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.pendingApproval),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AdminColors.infoBlue,
                              foregroundColor: AppTheme.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                            icon: const Icon(Icons.send_outlined, size: 14),
                            label: const Text(
                              'Submit Approval',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        if (vac.status == VacancyStatus.pendingApproval &&
                            store.canApproveHighRisk)
                          ElevatedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.open),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AdminColors.successGreen,
                              foregroundColor: AppTheme.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                            icon: const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 14,
                            ),
                            label: const Text(
                              'Approve & Publish',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        if (vac.status == VacancyStatus.open)
                          OutlinedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.closed),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AdminColors.dangerRed,
                              side: const BorderSide(color: AdminColors.border),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                            icon: const Icon(Icons.cancel_outlined, size: 14),
                            label: const Text(
                              'Close Role',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                      ],
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
              mobileRowBuilder: (ctx, i) {
                final vac = store.vacancies[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${vac.id} · ${vac.title}',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AdminColors.textPrimary,
                          ),
                        ),
                        AdminStatusChip(
                          label: vac.status.name.toUpperCase(),
                          color: _vacancyColor(vac.status),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${vac.department} · ${vac.location} · ${vac.employmentType} · Applicants: ${vac.applicantCount} · Deadline: ${vac.deadline}',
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
                      children: [
                        if (vac.status == VacancyStatus.draft)
                          ElevatedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.pendingApproval),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AdminColors.infoBlue,
                              foregroundColor: AppTheme.white,
                              elevation: 0,
                            ),
                            icon: const Icon(Icons.send_outlined, size: 15),
                            label: const Text(
                              'Submit Approval',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        if (vac.status == VacancyStatus.pendingApproval &&
                            store.canApproveHighRisk)
                          ElevatedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.open),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AdminColors.successGreen,
                              foregroundColor: AppTheme.white,
                              elevation: 0,
                            ),
                            icon: const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 15,
                            ),
                            label: const Text(
                              'Approve & Publish',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        if (vac.status == VacancyStatus.open)
                          OutlinedButton.icon(
                            onPressed: () => store.updateVacancyStatus(
                                vac, VacancyStatus.closed),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AdminColors.dangerRed,
                              side: const BorderSide(color: AdminColors.border),
                            ),
                            icon: const Icon(Icons.cancel_outlined, size: 15),
                            label: const Text(
                              'Close Role',
                              style: TextStyle(fontSize: 12),
                            ),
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
