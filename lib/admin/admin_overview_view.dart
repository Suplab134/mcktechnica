import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';

/// Executive Dashboard Overview matching Blueprint Part 09 Section 12.
class AdminOverviewView extends StatelessWidget {
  const AdminOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    final pendingApprovals = store.cmsPages
        .where((p) => p.status == CmsStatus.inReview || p.status == CmsStatus.draft)
        .length;
    final openEnquiries = store.crmEnquiries
        .where((e) => e.status != EnquiryStatus.resolved && e.status != EnquiryStatus.closed)
        .length;
    final openVacancies =
        store.vacancies.where((v) => v.status == VacancyStatus.open).length;
    final activeCandidates = store.candidates
        .where((c) => c.stage != CandidateStage.rejected)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Welcome Header Banner
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppTheme.navyDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AdminColors.darkBorder),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 14,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.shield_outlined,
                            color: AppTheme.orange, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          '${store.currentRole.code} · ${store.currentRole.title.toUpperCase()}',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.orange,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'MCKTECHNICA Operational Control Centre',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      store.currentRole.description,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        color: Color(0xFF94A3B8),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              if (store.canApproveHighRisk)
                ElevatedButton.icon(
                  onPressed: () => context.go('/admin/cms'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.orange,
                    foregroundColor: AppTheme.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.fact_check_outlined, size: 18),
                  label: Text(
                    'Review Approval Queue ($pendingApprovals)',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // KPI Summary Grid (responsive 1 / 2 / 4 columns)
        LayoutBuilder(
          builder: (ctx, c) {
            final w = c.maxWidth;
            final cols = w >= 1000 ? 4 : (w >= 560 ? 2 : 1);
            const spacing = 14.0;
            final cardW = (w - spacing * (cols - 1)) / cols;

            final cards = [
              AdminStatCard(
                icon: Icons.rate_review_outlined,
                label: 'Content & Approvals',
                value: '$pendingApprovals',
                subtext: 'Drafts & pages awaiting editorial or MD approval',
                accentColor: AppTheme.orange,
                onTap: () => context.go('/admin/cms'),
              ),
              AdminStatCard(
                icon: Icons.support_agent_outlined,
                label: 'Active CRM Enquiries',
                value: '$openEnquiries',
                subtext: 'Investment, partnership, tech & general leads',
                accentColor: AdminColors.infoBlue,
                onTap: () => context.go('/admin/crm'),
              ),
              AdminStatCard(
                icon: Icons.work_outline_rounded,
                label: 'Open Vacancies & Candidates',
                value: '$openVacancies / $activeCandidates',
                subtext: '$openVacancies approved roles · $activeCandidates in active pipeline',
                accentColor: AdminColors.successGreen,
                onTap: () => context.go('/admin/recruitment'),
              ),
              AdminStatCard(
                icon: Icons.verified_user_outlined,
                label: 'Portfolio & Security Logs',
                value: '${store.portfolioRecords.length}',
                subtext: '${store.auditEvents.length} recent audited governance events',
                accentColor: AppTheme.navyMid,
                onTap: () => context.go('/admin/audit'),
              ),
            ];

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: cards
                  .map((card) => SizedBox(width: cardW, child: card))
                  .toList(),
            );
          },
        ),

        const SizedBox(height: 20),

        // Two-Column Executive Work Queue + Recent Activity
        LayoutBuilder(
          builder: (ctx, c) {
            final twoCol = c.maxWidth >= 900;
            final left = _PendingWorkQueueCard(store: store);
            final right = _RecentAuditFeedCard(store: store);

            if (!twoCol) {
              return Column(
                children: [
                  left,
                  const SizedBox(height: 18),
                  right,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: left),
                const SizedBox(width: 18),
                Expanded(flex: 5, child: right),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _PendingWorkQueueCard extends StatelessWidget {
  const _PendingWorkQueueCard({required this.store});
  final AdminStore store;

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: 'Priority Operational Queue',
      subtitle: 'Pending governance reviews, portfolio disclosures & escalations',
      child: Column(
        children: [
          _QueueRow(
            icon: Icons.gavel_outlined,
            color: AppTheme.orange,
            title: 'Associated Companies Relationship Wording (CMS-103)',
            meta: 'In Review · Requires MD + Legal Verification',
            actionLabel: 'Inspect',
            onTap: () => context.go('/admin/cms'),
          ),
          const Divider(height: 22, color: AdminColors.border),
          _QueueRow(
            icon: Icons.volunteer_activism_outlined,
            color: AdminColors.warningAmber,
            title: 'NGO Digital Ecosystem Disclosure Verification',
            meta: 'Pending formal disclosure approval before phase-2 copy',
            actionLabel: 'Manage',
            onTap: () => context.go('/admin/portfolio'),
          ),
          const Divider(height: 22, color: AdminColors.border),
          _QueueRow(
            icon: Icons.account_balance_outlined,
            color: AdminColors.infoBlue,
            title: 'Restricted Investor Enquiry ENQ-2026-0418',
            meta: 'NorthStar Capital Advisory · High Priority Escalation',
            actionLabel: 'Open CRM',
            onTap: () => context.go('/admin/crm'),
          ),
          const Divider(height: 22, color: AdminColors.border),
          _QueueRow(
            icon: Icons.badge_outlined,
            color: AdminColors.successGreen,
            title: 'Vacancy VAC-2026-03 Pending Headcount Sign-off',
            meta: 'Growth & Strategic Partnerships Associate · Marketing',
            actionLabel: 'Review',
            onTap: () => context.go('/admin/recruitment'),
          ),
        ],
      ),
    );
  }
}

class _QueueRow extends StatelessWidget {
  const _QueueRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.meta,
    required this.actionLabel,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String meta;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AdminColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                meta,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 11.5,
                  color: AdminColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: AdminColors.textPrimary,
            side: const BorderSide(color: AdminColors.border),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            actionLabel,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _RecentAuditFeedCard extends StatelessWidget {
  const _RecentAuditFeedCard({required this.store});
  final AdminStore store;

  @override
  Widget build(BuildContext context) {
    final recent = store.auditEvents.take(5).toList();

    return AdminSectionCard(
      title: 'Recent Governance Events',
      subtitle: 'Latest immutable actions recorded across the portal',
      trailing: TextButton(
        onPressed: () => context.go('/admin/audit'),
        child: const Text(
          'View All',
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppTheme.orange,
          ),
        ),
      ),
      child: Column(
        children: recent.asMap().entries.map((entry) {
          final ev = entry.value;
          final color = ev.severity == 'Security'
              ? AdminColors.dangerRed
              : (ev.severity == 'Elevated'
                  ? AppTheme.orange
                  : AdminColors.infoBlue);
          return Padding(
            padding: EdgeInsets.only(
                bottom: entry.key == recent.length - 1 ? 0 : 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    ev.severity == 'Security'
                        ? Icons.security_rounded
                        : Icons.history_edu_outlined,
                    color: color,
                    size: 15,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ev.action,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${ev.actor} (${ev.actorRole}) · ${ev.timestamp}',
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
            ),
          );
        }).toList(),
      ),
    );
  }
}
