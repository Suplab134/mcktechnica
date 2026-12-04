import 'package:flutter/material.dart';

/// Administrative functional roles aligned with Blueprint Part 09 Section 4.
enum AdminRole {
  managingDirector(
    code: 'R01',
    title: 'Managing Director',
    shortTitle: 'MD / Exec Approver',
    description:
        'Executive oversight; approves corporate disclosures, legal changes, investor escalations, and high-impact releases.',
  ),
  systemAdmin(
    code: 'R02',
    title: 'System Administrator',
    shortTitle: 'Sys Admin',
    description:
        'Technical configuration, user lifecycle, MFA/security controls, and integrations; no automatic business approval authority.',
  ),
  contentManager(
    code: 'R03',
    title: 'Content Manager',
    shortTitle: 'Content Mgr',
    description:
        'Owns website content drafts, editorial calendar, metadata, and review routing.',
  ),
  portfolioManager(
    code: 'R05',
    title: 'Portfolio & Company Manager',
    shortTitle: 'Portfolio Mgr',
    description:
        'Maintains project and associated-company profiles, status evidence, and disclosure submissions.',
  ),
  crmManager(
    code: 'R07',
    title: 'CRM Manager',
    shortTitle: 'CRM Mgr',
    description:
        'Owns enquiry routing, category assignment, investor screening escalation, and SLA targets.',
  ),
  hrManager(
    code: 'R09',
    title: 'HR / Recruitment Manager',
    shortTitle: 'HR Manager',
    description:
        'Owns vacancy drafts, candidate pipeline, interview scheduling, and hiring compliance.',
  ),
  securityReviewer(
    code: 'R11',
    title: 'Security / Audit Reviewer',
    shortTitle: 'Audit Reviewer',
    description:
        'Read-only access to security logs, audit trails, and quarterly access review evidence.',
  );

  const AdminRole({
    required this.code,
    required this.title,
    required this.shortTitle,
    required this.description,
  });

  final String code;
  final String title;
  final String shortTitle;
  final String description;
}

enum CmsStatus { draft, inReview, approved, published }

enum EnquiryCategory {
  investmentFunding('Investment & Funding'),
  strategicPartnership('Strategic Partnerships'),
  techCollaboration('Technology & Enterprise'),
  generalCorporate('General Corporate');

  const EnquiryCategory(this.label);
  final String label;
}

enum EnquiryPriority { critical, high, normal, low }

enum EnquiryStatus {
  newLead('New'),
  inReview('In Review'),
  assigned('Assigned'),
  inProgress('In Progress'),
  meetingScheduled('Meeting Scheduled'),
  qualified('Qualified'),
  resolved('Resolved'),
  closed('Closed');

  const EnquiryStatus(this.label);
  final String label;
}

enum VacancyStatus { draft, pendingApproval, open, closed }

enum CandidateStage {
  submitted('Submitted'),
  screening('Screening'),
  shortlisted('Shortlisted'),
  interviewScheduled('Interview Scheduled'),
  selected('Selected'),
  rejected('Rejected');

  const CandidateStage(this.label);
  final String label;
}

class CmsPageRecord {
  CmsPageRecord({
    required this.id,
    required this.title,
    required this.route,
    required this.category,
    required this.owner,
    required this.status,
    required this.lastUpdated,
    required this.requiresMdApproval,
    required this.revision,
    required this.summary,
  });

  final String id;
  final String title;
  final String route;
  final String category;
  final String owner;
  CmsStatus status;
  String lastUpdated;
  final bool requiresMdApproval;
  String revision;
  final String summary;
}

class PortfolioAdminRecord {
  PortfolioAdminRecord({
    required this.slug,
    required this.name,
    required this.sector,
    required this.typeLabel,
    required this.statusLabel,
    required this.visibilityPublic,
    required this.disclosureApproved,
    required this.lastVerified,
    required this.owner,
  });

  final String slug;
  final String name;
  final String sector;
  final String typeLabel;
  String statusLabel;
  bool visibilityPublic;
  bool disclosureApproved;
  String lastVerified;
  final String owner;
}

/// Official Legal, Privacy & Corporate Disclosure document managed via PDF
/// or structured web text (Blueprint Part 02 §8.1 & §10).
class LegalDocumentRecord {
  LegalDocumentRecord({
    required this.id,
    required this.docKey,
    required this.title,
    required this.route,
    required this.badge,
    required this.version,
    required this.effectiveDate,
    required this.lastUpdated,
    required this.owner,
    required this.status,
    this.requiresMdApproval = true,
    this.pdfFileName,
    this.pdfBlobUrl,
    this.pdfSizeLabel,
    this.pdfUploadedAt,
    this.pdfViewVersion = 0,
    this.showPdfOnWebsite = false,
  });

  final String id;
  final String docKey;
  final String title;
  final String route;
  final String badge;
  String version;
  String effectiveDate;
  String lastUpdated;
  final String owner;
  CmsStatus status;
  final bool requiresMdApproval;
  String? pdfFileName;
  String? pdfBlobUrl;
  String? pdfSizeLabel;
  String? pdfUploadedAt;
  int pdfViewVersion;
  bool showPdfOnWebsite;

  bool get hasPdf => pdfBlobUrl != null && pdfBlobUrl!.isNotEmpty;

  bool get hasLivePdf =>
      hasPdf && showPdfOnWebsite && status == CmsStatus.published;
}

class CrmNote {
  CrmNote({
    required this.author,
    required this.timestamp,
    required this.body,
  });

  final String author;
  final String timestamp;
  final String body;
}

class CrmEnquiryRecord {
  CrmEnquiryRecord({
    required this.referenceCode,
    required this.senderName,
    required this.email,
    required this.organisation,
    required this.category,
    required this.priority,
    required this.status,
    required this.assignedOwner,
    required this.receivedDate,
    required this.targetFollowUp,
    required this.message,
    required this.notes,
    this.isRestricted = false,
  });

  final String referenceCode;
  final String senderName;
  final String email;
  final String organisation;
  final EnquiryCategory category;
  EnquiryPriority priority;
  EnquiryStatus status;
  String assignedOwner;
  final String receivedDate;
  String targetFollowUp;
  final String message;
  final List<CrmNote> notes;
  final bool isRestricted;
}

class VacancyRecord {
  VacancyRecord({
    required this.id,
    required this.title,
    required this.department,
    required this.location,
    required this.employmentType,
    required this.status,
    required this.applicantCount,
    required this.deadline,
    required this.approver,
  });

  final String id;
  final String title;
  final String department;
  final String location;
  final String employmentType;
  VacancyStatus status;
  final int applicantCount;
  final String deadline;
  String approver;
}

class CandidateRecord {
  CandidateRecord({
    required this.id,
    required this.name,
    required this.email,
    required this.vacancyTitle,
    required this.department,
    required this.stage,
    required this.recruiter,
    required this.appliedDate,
    required this.location,
    required this.resumeRef,
    this.interviewSchedule,
  });

  final String id;
  final String name;
  final String email;
  final String vacancyTitle;
  final String department;
  CandidateStage stage;
  String recruiter;
  final String appliedDate;
  final String location;
  final String resumeRef;
  String? interviewSchedule;
}

class AdminUserRecord {
  AdminUserRecord({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.mfaEnabled,
    required this.active,
    required this.lastLogin,
  });

  final String id;
  final String name;
  final String email;
  AdminRole role;
  bool mfaEnabled;
  bool active;
  final String lastLogin;
}

class AuditEventRecord {
  AuditEventRecord({
    required this.id,
    required this.timestamp,
    required this.actor,
    required this.actorRole,
    required this.action,
    required this.target,
    required this.module,
    required this.severity,
  });

  final String id;
  final String timestamp;
  final String actor;
  final String actorRole;
  final String action;
  final String target;
  final String module;
  final String severity; // Info | Elevated | Security
}

/// Singleton in-memory state controller for the MCKTECHNICA Admin Console.
class AdminStore extends ChangeNotifier {
  AdminStore._();
  static final AdminStore instance = AdminStore._();

  bool _isAuthenticated = false;
  AdminRole _currentRole = AdminRole.managingDirector;
  String _currentUserName = 'M.K. Choudhury';
  String _currentUserEmail = 'md@mcktechnica.com';

  bool get isAuthenticated => _isAuthenticated;
  AdminRole get currentRole => _currentRole;
  String get currentUserName => _currentUserName;
  String get currentUserEmail => _currentUserEmail;

  // ── Global Website Settings (Blueprint Part 02 / 09) ───────────────────────
  String companyEmail = 'info@mcktechnica.com';
  String supportPhone = '+91 361 299 0000';
  String registeredOffice = 'Guwahati, Assam, India';
  bool enablePublicSearchModal = true;
  bool enableAutoEnquiryReceipts = true;
  bool clotreeExternalLive = false;
  bool assuredExternalLive = false;
  bool enforceMfaForPrivileged = true;

  void signIn({
    required String email,
    required AdminRole role,
    String? displayName,
  }) {
    _isAuthenticated = true;
    _currentRole = role;
    _currentUserEmail = email.trim().isEmpty ? '${role.code.toLowerCase()}@mcktechnica.com' : email.trim();
    _currentUserName = displayName ?? _defaultNameForRole(role);
    _recordAudit(
      module: 'Auth',
      action: 'Admin session authenticated with MFA',
      target: '${role.code} (${role.title})',
      severity: 'Security',
    );
    notifyListeners();
  }

  void switchRolePreview(AdminRole role) {
    _currentRole = role;
    _currentUserName = _defaultNameForRole(role);
    _currentUserEmail = '${role.code.toLowerCase()}@mcktechnica.com';
    _recordAudit(
      module: 'RBAC',
      action: 'Switched active dashboard role view',
      target: '${role.code} · ${role.title}',
      severity: 'Info',
    );
    notifyListeners();
  }

  void signOut() {
    _recordAudit(
      module: 'Auth',
      action: 'Admin session signed out',
      target: _currentUserEmail,
      severity: 'Info',
    );
    _isAuthenticated = false;
    notifyListeners();
  }

  static String _defaultNameForRole(AdminRole r) {
    switch (r) {
      case AdminRole.managingDirector:
        return 'M.K. Choudhury';
      case AdminRole.systemAdmin:
        return 'R. Sarma';
      case AdminRole.contentManager:
        return 'A. Das';
      case AdminRole.portfolioManager:
        return 'K. Kalita';
      case AdminRole.crmManager:
        return 'P. Goswami';
      case AdminRole.hrManager:
        return 'S. Barman';
      case AdminRole.securityReviewer:
        return 'D. Phukan';
    }
  }

  // ── RBAC Helpers (Part 09 Section 7 & 8) ───────────────────────────────────
  bool get canApproveHighRisk => _currentRole == AdminRole.managingDirector;

  bool get canManageCms =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.contentManager ||
      _currentRole == AdminRole.portfolioManager;

  bool get canManageLegal =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.systemAdmin ||
      _currentRole == AdminRole.contentManager;

  bool get canPublishContent =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.contentManager;

  bool get canAccessCrm =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.crmManager;

  bool get canAccessRestrictedInvestorQueue =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.crmManager;

  bool get canAccessRecruitment =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.hrManager;

  bool get canManageUsersAndSettings =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.systemAdmin;

  bool get canViewAudit =>
      _currentRole == AdminRole.managingDirector ||
      _currentRole == AdminRole.systemAdmin ||
      _currentRole == AdminRole.securityReviewer;

  // ── CMS Pages Dataset ──────────────────────────────────────────────────────
  final List<CmsPageRecord> cmsPages = [
    CmsPageRecord(
      id: 'CMS-101',
      title: 'Corporate Homepage',
      route: '/',
      category: 'Core Brand Page',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.published,
      lastUpdated: '02 Dec 2026',
      requiresMdApproval: true,
      revision: 'v3.4',
      summary: 'Hero positioning, business strategy summary, portfolio overview, technology domains & CTA.',
    ),
    CmsPageRecord(
      id: 'CMS-102',
      title: 'About Us & Corporate Approach',
      route: '/about',
      category: 'Corporate Disclosure',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.published,
      lastUpdated: '29 Nov 2026',
      requiresMdApproval: true,
      revision: 'v2.8',
      summary: 'Company overview, team stats (11+ full-time), geographic strategy & leadership.',
    ),
    CmsPageRecord(
      id: 'CMS-103',
      title: 'Associated Companies Legal Notice Update',
      route: '/associated-companies',
      category: 'Legal & Governance',
      owner: 'K. Kalita (Portfolio Mgr)',
      status: CmsStatus.inReview,
      lastUpdated: '01 Dec 2026',
      requiresMdApproval: true,
      revision: 'v1.9-rc',
      summary: 'Clarifies non-subsidiary independent relationship for CLOTREE and ADI SESHA (Assured).',
    ),
    CmsPageRecord(
      id: 'CMS-104',
      title: 'Technology & Innovation Domains',
      route: '/technology-innovation',
      category: 'Technology',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.published,
      lastUpdated: '28 Nov 2026',
      requiresMdApproval: false,
      revision: 'v2.2',
      summary: 'AI/ML, FinTech, Blockchain, Cybersecurity, Quantum Computing & engineering process.',
    ),
    CmsPageRecord(
      id: 'CMS-105',
      title: 'Investment & Strategic Partnerships Positioning',
      route: '/investment-partnerships',
      category: 'High-Risk Disclosure',
      owner: 'P. Goswami (CRM Mgr)',
      status: CmsStatus.approved,
      lastUpdated: '30 Nov 2026',
      requiresMdApproval: true,
      revision: 'v2.1',
      summary: 'Reviewed investment discussion pathways ensuring zero public security solicitation wording.',
    ),
    CmsPageRecord(
      id: 'CMS-106',
      title: 'Privacy Policy & DPDP Governance Notice',
      route: '/privacy-policy',
      category: 'Legal & Privacy',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.draft,
      lastUpdated: '02 Dec 2026',
      requiresMdApproval: true,
      revision: 'v1.5-draft',
      summary: 'Scheduled annual retention wording refresh awaiting legal & MD sign-off.',
    ),
  ];

  // ── Portfolio & Associated Companies Dataset ───────────────────────────────
  final List<PortfolioAdminRecord> portfolioRecords = [
    PortfolioAdminRecord(
      slug: 'mck-pay',
      name: 'MCK Pay',
      sector: 'FinTech',
      typeLabel: 'Product',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '30 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'mavion',
      name: 'MAVION',
      sector: 'Service Marketplace',
      typeLabel: 'Product',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '29 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'dtaxifi',
      name: 'DTAXIFI',
      sector: 'Tax & Compliance',
      typeLabel: 'Product',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '29 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'travel-tourism',
      name: 'Travel & Tourism Ecosystem',
      sector: 'TravelTech',
      typeLabel: 'Ecosystem',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '27 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'ngo-ecosystem',
      name: 'NGO Digital Ecosystem',
      sector: 'Social Impact',
      typeLabel: 'Ecosystem',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: false,
      lastVerified: '25 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'nevilo',
      name: 'NEVILO',
      sector: 'Consumer Tech',
      typeLabel: 'Upcoming Initiative',
      statusLabel: 'Upcoming',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '24 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'food-restaurant',
      name: 'Food & Restaurant Ecosystem',
      sector: 'Hospitality',
      typeLabel: 'Upcoming Initiative',
      statusLabel: 'Upcoming',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '22 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'mobility-logistics',
      name: 'Mobility & Logistics Ecosystem',
      sector: 'Mobility & EV',
      typeLabel: 'Upcoming Initiative',
      statusLabel: 'Upcoming',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '22 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'agriculture',
      name: 'Agriculture Digital Ecosystem',
      sector: 'AgriTech',
      typeLabel: 'Upcoming Initiative',
      statusLabel: 'Upcoming',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '20 Nov 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'clotree',
      name: 'CLOTREE Private Limited',
      sector: 'Fashion & Retail',
      typeLabel: 'Associated Company',
      statusLabel: 'Under Development',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '01 Dec 2026',
      owner: 'K. Kalita',
    ),
    PortfolioAdminRecord(
      slug: 'assured',
      name: 'ADI SESHA (Assured)',
      sector: 'Real Estate',
      typeLabel: 'Associated Company',
      statusLabel: 'Operating Business',
      visibilityPublic: true,
      disclosureApproved: true,
      lastVerified: '01 Dec 2026',
      owner: 'K. Kalita',
    ),
  ];

  // ── CRM Enquiries Dataset (Part 10 Section 8) ──────────────────────────────
  final List<CrmEnquiryRecord> crmEnquiries = [
    CrmEnquiryRecord(
      referenceCode: 'ENQ-2026-0418',
      senderName: 'Vikramaditya Mehta',
      email: 'v.mehta@northstarventures.in',
      organisation: 'NorthStar Capital Advisory',
      category: EnquiryCategory.investmentFunding,
      priority: EnquiryPriority.high,
      status: EnquiryStatus.inReview,
      assignedOwner: 'M.K. Choudhury',
      receivedDate: '02 Dec 2026',
      targetFollowUp: '04 Dec 2026',
      isRestricted: true,
      message:
          'Interested in discussing strategic growth capital and co-investment structure across MCK Pay and DTAXIFI ecosystems for FY27.',
      notes: [
        CrmNote(
          author: 'P. Goswami (CRM Mgr)',
          timestamp: '02 Dec 2026 · 10:15',
          body: 'Domain and advisory registration verified. Escalated to Managing Director for preliminary screening call.',
        ),
      ],
    ),
    CrmEnquiryRecord(
      referenceCode: 'ENQ-2026-0417',
      senderName: 'Ananya Sengupta',
      email: 'ananya@eastgridlogistics.com',
      organisation: 'EastGrid Fleet & EV Solutions',
      category: EnquiryCategory.strategicPartnership,
      priority: EnquiryPriority.high,
      status: EnquiryStatus.meetingScheduled,
      assignedOwner: 'P. Goswami',
      receivedDate: '01 Dec 2026',
      targetFollowUp: '05 Dec 2026',
      message:
          'Exploring commercial distribution and fleet telemetry integration with MCKTECHNICA Mobility & Logistics ecosystem in Assam & West Bengal.',
      notes: [
        CrmNote(
          author: 'P. Goswami (CRM Mgr)',
          timestamp: '01 Dec 2026 · 16:40',
          body: 'Introductory video call confirmed for 05 Dec at 11:30 AM IST.',
        ),
      ],
    ),
    CrmEnquiryRecord(
      referenceCode: 'ENQ-2026-0415',
      senderName: 'Dr. R. Subramanian',
      email: 'subramanian@guwahatitech.edu.in',
      organisation: 'Assam Institute of Applied AI',
      category: EnquiryCategory.techCollaboration,
      priority: EnquiryPriority.normal,
      status: EnquiryStatus.assigned,
      assignedOwner: 'R. Sarma',
      receivedDate: '30 Nov 2026',
      targetFollowUp: '03 Dec 2026',
      message:
          'Proposing joint applied research in regional language FinTech voice assistants and fraud anomaly detection models.',
      notes: [],
    ),
    CrmEnquiryRecord(
      referenceCode: 'ENQ-2026-0412',
      senderName: 'Neha Kulkarni',
      email: 'neha.k@apexcompliance.co.in',
      organisation: 'Apex Corporate Counsel',
      category: EnquiryCategory.generalCorporate,
      priority: EnquiryPriority.normal,
      status: EnquiryStatus.resolved,
      assignedOwner: 'P. Goswami',
      receivedDate: '27 Nov 2026',
      targetFollowUp: 'Completed',
      message:
          'Requesting updated corporate registered office address and GST billing details for vendor onboarding.',
      notes: [
        CrmNote(
          author: 'P. Goswami (CRM Mgr)',
          timestamp: '28 Nov 2026 · 14:20',
          body: 'Verified vendor coordinates dispatched via official email.',
        ),
      ],
    ),
    CrmEnquiryRecord(
      referenceCode: 'ENQ-2026-0409',
      senderName: 'Siddharth Rao',
      email: 'siddharth@horizoninfra.in',
      organisation: 'Horizon Commercial Partners',
      category: EnquiryCategory.investmentFunding,
      priority: EnquiryPriority.critical,
      status: EnquiryStatus.qualified,
      assignedOwner: 'M.K. Choudhury',
      receivedDate: '25 Nov 2026',
      targetFollowUp: '03 Dec 2026',
      isRestricted: true,
      message:
          'Follow-up on enterprise parent-level strategic joint venture briefing and NDA exchange.',
      notes: [
        CrmNote(
          author: 'M.K. Choudhury (MD)',
          timestamp: '26 Nov 2026 · 17:05',
          body: 'Mutual NDA forwarded for legal counsel review before sharing phase-2 architecture brief.',
        ),
      ],
    ),
  ];

  // ── Recruitment Vacancies & Candidates (Part 10 Section 13–16) ─────────────
  final List<VacancyRecord> vacancies = [
    VacancyRecord(
      id: 'VAC-2026-01',
      title: 'Senior Flutter & Web Platform Engineer',
      department: 'Technology & Product',
      location: 'Guwahati / Hybrid',
      employmentType: 'Full-Time',
      status: VacancyStatus.open,
      applicantCount: 14,
      deadline: '20 Dec 2026',
      approver: 'M.K. Choudhury (MD)',
    ),
    VacancyRecord(
      id: 'VAC-2026-02',
      title: 'FinTech Backend & API Architect',
      department: 'Technology & Product',
      location: 'Guwahati / On-site',
      employmentType: 'Full-Time',
      status: VacancyStatus.open,
      applicantCount: 9,
      deadline: '28 Dec 2026',
      approver: 'M.K. Choudhury (MD)',
    ),
    VacancyRecord(
      id: 'VAC-2026-03',
      title: 'Growth & Strategic Partnerships Associate',
      department: 'Marketing & Growth',
      location: 'Guwahati / On-site',
      employmentType: 'Full-Time',
      status: VacancyStatus.pendingApproval,
      applicantCount: 0,
      deadline: '15 Jan 2027',
      approver: 'Pending MD Approval',
    ),
    VacancyRecord(
      id: 'VAC-2026-04',
      title: 'Corporate Compliance & Tax Operations Analyst',
      department: 'Finance, Legal & Compliance',
      location: 'Guwahati / On-site',
      employmentType: 'Full-Time',
      status: VacancyStatus.draft,
      applicantCount: 0,
      deadline: '31 Jan 2027',
      approver: 'Draft',
    ),
  ];

  final List<CandidateRecord> candidates = [
    CandidateRecord(
      id: 'CAN-881',
      name: 'Rohan Deka',
      email: 'rohan.deka@example.com',
      vacancyTitle: 'Senior Flutter & Web Platform Engineer',
      department: 'Technology & Product',
      stage: CandidateStage.interviewScheduled,
      recruiter: 'S. Barman',
      appliedDate: '29 Nov 2026',
      location: 'Guwahati, Assam',
      resumeRef: 'private-cv/CAN-881_RohanDeka.pdf',
      interviewSchedule: '04 Dec 2026 · 15:00 IST (Technical Round)',
    ),
    CandidateRecord(
      id: 'CAN-882',
      name: 'Meghna Bora',
      email: 'meghna.b@example.com',
      vacancyTitle: 'Senior Flutter & Web Platform Engineer',
      department: 'Technology & Product',
      stage: CandidateStage.shortlisted,
      recruiter: 'S. Barman',
      appliedDate: '30 Nov 2026',
      location: 'Bengaluru, Karnataka',
      resumeRef: 'private-cv/CAN-882_MeghnaBora.pdf',
    ),
    CandidateRecord(
      id: 'CAN-883',
      name: 'Arjun Kashyap',
      email: 'arjun.k@example.com',
      vacancyTitle: 'FinTech Backend & API Architect',
      department: 'Technology & Product',
      stage: CandidateStage.screening,
      recruiter: 'S. Barman',
      appliedDate: '01 Dec 2026',
      location: 'Hyderabad, Telangana',
      resumeRef: 'private-cv/CAN-883_ArjunKashyap.pdf',
    ),
    CandidateRecord(
      id: 'CAN-884',
      name: 'Priyanka Hazarika',
      email: 'priyanka.h@example.com',
      vacancyTitle: 'FinTech Backend & API Architect',
      department: 'Technology & Product',
      stage: CandidateStage.submitted,
      recruiter: 'S. Barman',
      appliedDate: '02 Dec 2026',
      location: 'Guwahati, Assam',
      resumeRef: 'private-cv/CAN-884_PriyankaHazarika.pdf',
    ),
  ];

  // ── Admin Users Dataset (Part 09 Section 4 & 14) ───────────────────────────
  final List<AdminUserRecord> adminUsers = [
    AdminUserRecord(
      id: 'USR-01',
      name: 'M.K. Choudhury',
      email: 'md@mcktechnica.com',
      role: AdminRole.managingDirector,
      mfaEnabled: true,
      active: true,
      lastLogin: '02 Dec 2026 · 09:42',
    ),
    AdminUserRecord(
      id: 'USR-02',
      name: 'R. Sarma',
      email: 'sysadmin@mcktechnica.com',
      role: AdminRole.systemAdmin,
      mfaEnabled: true,
      active: true,
      lastLogin: '02 Dec 2026 · 08:15',
    ),
    AdminUserRecord(
      id: 'USR-03',
      name: 'A. Das',
      email: 'content@mcktechnica.com',
      role: AdminRole.contentManager,
      mfaEnabled: true,
      active: true,
      lastLogin: '01 Dec 2026 · 17:30',
    ),
    AdminUserRecord(
      id: 'USR-04',
      name: 'K. Kalita',
      email: 'portfolio@mcktechnica.com',
      role: AdminRole.portfolioManager,
      mfaEnabled: true,
      active: true,
      lastLogin: '01 Dec 2026 · 15:08',
    ),
    AdminUserRecord(
      id: 'USR-05',
      name: 'P. Goswami',
      email: 'crm@mcktechnica.com',
      role: AdminRole.crmManager,
      mfaEnabled: true,
      active: true,
      lastLogin: '02 Dec 2026 · 10:11',
    ),
    AdminUserRecord(
      id: 'USR-06',
      name: 'S. Barman',
      email: 'hr@mcktechnica.com',
      role: AdminRole.hrManager,
      mfaEnabled: false,
      active: true,
      lastLogin: '01 Dec 2026 · 14:22',
    ),
    AdminUserRecord(
      id: 'USR-07',
      name: 'D. Phukan',
      email: 'security@mcktechnica.com',
      role: AdminRole.securityReviewer,
      mfaEnabled: true,
      active: true,
      lastLogin: '30 Nov 2026 · 18:00',
    ),
  ];

  // ── Legal & Statutory Policy Documents (Part 02 §8.1) ─────────────────────
  final List<LegalDocumentRecord> legalDocuments = [
    LegalDocumentRecord(
      id: 'LEG-01',
      docKey: 'privacyPolicy',
      title: 'Privacy Policy',
      route: '/privacy-policy',
      badge: 'DPDP 2023',
      version: 'v1.2',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '14 Nov 2026',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.published,
    ),
    LegalDocumentRecord(
      id: 'LEG-02',
      docKey: 'termsOfUse',
      title: 'Terms of Use',
      route: '/terms-of-use',
      badge: 'Binding',
      version: 'v1.1',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '14 Nov 2026',
      owner: 'M.K. Choudhury (MD)',
      status: CmsStatus.published,
    ),
    LegalDocumentRecord(
      id: 'LEG-03',
      docKey: 'cookiePolicy',
      title: 'Cookie Policy',
      route: '/cookie-policy',
      badge: 'Notice',
      version: 'v1.0',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '14 Nov 2026',
      owner: 'A. Das (Content Mgr)',
      status: CmsStatus.published,
    ),
    LegalDocumentRecord(
      id: 'LEG-04',
      docKey: 'websiteDisclaimer',
      title: 'Website Disclaimer',
      route: '/website-disclaimer',
      badge: 'Important',
      version: 'v1.3',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '28 Nov 2026',
      owner: 'M.K. Choudhury (MD)',
      status: CmsStatus.published,
    ),
    LegalDocumentRecord(
      id: 'LEG-05',
      docKey: 'corporateInformation',
      title: 'Corporate & Legal Information',
      route: '/corporate-information',
      badge: 'MCA Data',
      version: 'v1.1',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '20 Nov 2026',
      owner: 'R. Sarma (Sys Admin)',
      status: CmsStatus.published,
    ),
    LegalDocumentRecord(
      id: 'LEG-06',
      docKey: 'dataProtection',
      title: 'Data Protection & Enquiry Handling',
      route: '/data-protection',
      badge: 'Enquiry CRM',
      version: 'v1.0',
      effectiveDate: '14 Nov 2026',
      lastUpdated: '14 Nov 2026',
      owner: 'P. Goswami (CRM Mgr)',
      status: CmsStatus.published,
    ),
  ];

  LegalDocumentRecord? legalDocumentByKey(String docKey) {
    for (final d in legalDocuments) {
      if (d.docKey == docKey) return d;
    }
    return null;
  }

  // ── Immutable Audit Log Dataset (Part 09 Section 18) ───────────────────────
  final List<AuditEventRecord> auditEvents = [
    AuditEventRecord(
      id: 'AUD-9042',
      timestamp: '02 Dec 2026 · 10:15',
      actor: 'P. Goswami',
      actorRole: 'R07 · CRM Mgr',
      action: 'Escalated Investor Enquiry ENQ-2026-0418 to MD queue',
      target: 'ENQ-2026-0418',
      module: 'CRM',
      severity: 'Elevated',
    ),
    AuditEventRecord(
      id: 'AUD-9041',
      timestamp: '01 Dec 2026 · 17:45',
      actor: 'K. Kalita',
      actorRole: 'R05 · Portfolio Mgr',
      action: 'Submitted Associated Companies legal disclaimer revision for review',
      target: 'CMS-103 (v1.9-rc)',
      module: 'CMS',
      severity: 'Elevated',
    ),
    AuditEventRecord(
      id: 'AUD-9040',
      timestamp: '01 Dec 2026 · 14:30',
      actor: 'S. Barman',
      actorRole: 'R09 · HR Mgr',
      action: 'Scheduled Technical Interview for candidate CAN-881',
      target: 'VAC-2026-01',
      module: 'Recruitment',
      severity: 'Info',
    ),
    AuditEventRecord(
      id: 'AUD-9039',
      timestamp: '30 Nov 2026 · 18:04',
      actor: 'M.K. Choudhury',
      actorRole: 'R01 · Managing Director',
      action: 'Approved Investment & Partnerships public page copy v2.1',
      target: 'CMS-105',
      module: 'Approval',
      severity: 'Elevated',
    ),
    AuditEventRecord(
      id: 'AUD-9038',
      timestamp: '30 Nov 2026 · 11:20',
      actor: 'R. Sarma',
      actorRole: 'R02 · Sys Admin',
      action: 'Enabled strict MFA policy reminder for privileged accounts',
      target: 'Auth Policy',
      module: 'Security',
      severity: 'Security',
    ),
  ];

  // ── Mutations with Automatic Audit Recording ───────────────────────────────
  void advanceCmsStatus(CmsPageRecord page, CmsStatus nextStatus) {
    final prev = page.status.name;
    page.status = nextStatus;
    page.lastUpdated = '02 Dec 2026';
    _recordAudit(
      module: 'CMS',
      action: 'Updated page status from $prev to ${nextStatus.name}',
      target: '${page.id} (${page.route})',
      severity: nextStatus == CmsStatus.published ? 'Elevated' : 'Info',
    );
    notifyListeners();
  }

  void togglePortfolioVisibility(PortfolioAdminRecord rec) {
    rec.visibilityPublic = !rec.visibilityPublic;
    rec.lastVerified = '02 Dec 2026';
    _recordAudit(
      module: 'Portfolio',
      action: rec.visibilityPublic
          ? 'Enabled public visibility'
          : 'Set record to internal draft only',
      target: rec.name,
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void approvePortfolioDisclosure(PortfolioAdminRecord rec) {
    rec.disclosureApproved = true;
    rec.lastVerified = '02 Dec 2026';
    _recordAudit(
      module: 'Portfolio',
      action: 'Approved corporate disclosure verification',
      target: rec.name,
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void uploadLegalPdf(
    LegalDocumentRecord doc, {
    required String fileName,
    required String blobUrl,
    required String sizeLabel,
    String? version,
    String? effectiveDate,
  }) {
    doc.pdfFileName = fileName;
    doc.pdfBlobUrl = blobUrl;
    doc.pdfSizeLabel = sizeLabel;
    doc.pdfUploadedAt = '02 Dec 2026 · Now';
    doc.pdfViewVersion += 1;
    if (version != null && version.trim().isNotEmpty) {
      doc.version = version.trim();
    }
    if (effectiveDate != null && effectiveDate.trim().isNotEmpty) {
      doc.effectiveDate = effectiveDate.trim();
    }
    doc.lastUpdated = '02 Dec 2026';
    doc.status = CmsStatus.published;
    doc.showPdfOnWebsite = true;

    _recordAudit(
      module: 'Legal',
      action: 'Uploaded & published legal PDF ($fileName, $sizeLabel)',
      target: '${doc.id} · ${doc.title} (${doc.route})',
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void toggleLegalPdfVisibility(LegalDocumentRecord doc) {
    doc.showPdfOnWebsite = !doc.showPdfOnWebsite;
    doc.lastUpdated = '02 Dec 2026';
    _recordAudit(
      module: 'Legal',
      action: doc.showPdfOnWebsite
          ? 'Enabled uploaded PDF display on public legal page'
          : 'Switched public legal page back to standard web text',
      target: '${doc.id} · ${doc.title}',
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void updateLegalDocumentMeta(
    LegalDocumentRecord doc, {
    required String version,
    required String effectiveDate,
    required CmsStatus status,
    required bool showPdfOnWebsite,
  }) {
    doc.version = version.trim().isEmpty ? doc.version : version.trim();
    doc.effectiveDate =
        effectiveDate.trim().isEmpty ? doc.effectiveDate : effectiveDate.trim();
    doc.status = status;
    doc.showPdfOnWebsite = doc.hasPdf ? showPdfOnWebsite : false;
    doc.lastUpdated = '02 Dec 2026';
    _recordAudit(
      module: 'Legal',
      action:
          'Updated legal policy metadata (${doc.version}, ${status.name})',
      target: '${doc.id} · ${doc.title}',
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void removeLegalPdf(LegalDocumentRecord doc) {
    final prevName = doc.pdfFileName ?? 'PDF';
    doc.pdfFileName = null;
    doc.pdfBlobUrl = null;
    doc.pdfSizeLabel = null;
    doc.pdfUploadedAt = null;
    doc.showPdfOnWebsite = false;
    doc.lastUpdated = '02 Dec 2026';
    _recordAudit(
      module: 'Legal',
      action: 'Removed uploaded PDF ($prevName); reverted to web text',
      target: '${doc.id} · ${doc.title}',
      severity: 'Elevated',
    );
    notifyListeners();
  }

  void updateEnquiryStatus(CrmEnquiryRecord enq, EnquiryStatus nextStatus) {
    enq.status = nextStatus;
    _recordAudit(
      module: 'CRM',
      action: 'Changed enquiry status to ${nextStatus.label}',
      target: enq.referenceCode,
      severity: enq.isRestricted ? 'Elevated' : 'Info',
    );
    notifyListeners();
  }

  void assignEnquiryOwner(CrmEnquiryRecord enq, String newOwner) {
    enq.assignedOwner = newOwner;
    if (enq.status == EnquiryStatus.newLead) {
      enq.status = EnquiryStatus.assigned;
    }
    _recordAudit(
      module: 'CRM',
      action: 'Assigned enquiry owner to $newOwner',
      target: enq.referenceCode,
      severity: 'Info',
    );
    notifyListeners();
  }

  void addEnquiryNote(CrmEnquiryRecord enq, String noteText) {
    if (noteText.trim().isEmpty) return;
    enq.notes.insert(
      0,
      CrmNote(
        author: '$_currentUserName (${_currentRole.code})',
        timestamp: '02 Dec 2026 · Just now',
        body: noteText.trim(),
      ),
    );
    _recordAudit(
      module: 'CRM',
      action: 'Added internal CRM activity note',
      target: enq.referenceCode,
      severity: 'Info',
    );
    notifyListeners();
  }

  void updateVacancyStatus(VacancyRecord vac, VacancyStatus nextStatus) {
    vac.status = nextStatus;
    if (nextStatus == VacancyStatus.open) {
      vac.approver = '$_currentUserName (${_currentRole.code})';
    }
    _recordAudit(
      module: 'Recruitment',
      action: 'Updated vacancy status to ${nextStatus.name}',
      target: '${vac.id} (${vac.title})',
      severity: nextStatus == VacancyStatus.open ? 'Elevated' : 'Info',
    );
    notifyListeners();
  }

  void updateCandidateStage(
    CandidateRecord candidate,
    CandidateStage nextStage, {
    String? interviewDetails,
  }) {
    candidate.stage = nextStage;
    if (interviewDetails != null && interviewDetails.isNotEmpty) {
      candidate.interviewSchedule = interviewDetails;
    }
    _recordAudit(
      module: 'Recruitment',
      action: 'Updated candidate stage to ${nextStage.label}',
      target: '${candidate.id} (${candidate.name})',
      severity: 'Info',
    );
    notifyListeners();
  }

  void toggleUserActive(AdminUserRecord user) {
    user.active = !user.active;
    _recordAudit(
      module: 'RBAC',
      action: user.active ? 'Enabled admin account' : 'Disabled admin account & revoked sessions',
      target: user.email,
      severity: 'Security',
    );
    notifyListeners();
  }

  void toggleUserMfa(AdminUserRecord user) {
    user.mfaEnabled = !user.mfaEnabled;
    _recordAudit(
      module: 'Security',
      action: user.mfaEnabled ? 'Enrolled account MFA' : 'Disabled account MFA',
      target: user.email,
      severity: 'Security',
    );
    notifyListeners();
  }

  void updateSettings({
    required String email,
    required String phone,
    required String office,
    required bool searchEnabled,
    required bool receiptsEnabled,
    required bool clotreeLive,
    required bool assuredLive,
    required bool strictMfa,
  }) {
    companyEmail = email;
    supportPhone = phone;
    registeredOffice = office;
    enablePublicSearchModal = searchEnabled;
    enableAutoEnquiryReceipts = receiptsEnabled;
    clotreeExternalLive = clotreeLive;
    assuredExternalLive = assuredLive;
    enforceMfaForPrivileged = strictMfa;
    _recordAudit(
      module: 'Settings',
      action: 'Updated global website & security configuration',
      target: 'System Settings',
      severity: 'Security',
    );
    notifyListeners();
  }

  void _recordAudit({
    required String module,
    required String action,
    required String target,
    required String severity,
  }) {
    final nextId = 9043 + auditEvents.length;
    auditEvents.insert(
      0,
      AuditEventRecord(
        id: 'AUD-$nextId',
        timestamp: '02 Dec 2026 · Now',
        actor: _currentUserName,
        actorRole: '${_currentRole.code} · ${_currentRole.shortTitle}',
        action: action,
        target: target,
        module: module,
        severity: severity,
      ),
    );
  }
}
