import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../admin/admin_models.dart';
import '../admin/web_pdf_helper.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

enum LegalDocumentType {
  privacyPolicy,
  termsOfUse,
  cookiePolicy,
  websiteDisclaimer,
  corporateInformation,
  dataProtection,
}

/// Dedicated Legal & Corporate Information Page for MCKTECHNICA.
///
/// Houses all 6 official corporate governance, privacy, and regulatory documents:
///   1. Privacy Policy (/privacy-policy)
///   2. Terms of Use (/terms-of-use)
///   3. Cookie Policy (/cookie-policy)
///   4. Website Disclaimer (/website-disclaimer)
///   5. Corporate & Legal Information (/corporate-information)
///   6. Data Protection & Enquiry Handling (/data-protection)
class LegalPage extends StatefulWidget {
  const LegalPage({
    super.key,
    this.initialDoc = LegalDocumentType.privacyPolicy,
  });

  final LegalDocumentType initialDoc;

  @override
  State<LegalPage> createState() => _LegalPageState();
}

class _LegalPageState extends State<LegalPage> {
  late LegalDocumentType _activeDoc;
  bool _showTextSummaryWithPdf = false;

  @override
  void initState() {
    super.initState();
    _activeDoc = widget.initialDoc;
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
  void didUpdateWidget(covariant LegalPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialDoc != widget.initialDoc) {
      setState(() {
        _activeDoc = widget.initialDoc;
        _showTextSummaryWithPdf = false;
      });
    }
  }

  void _switchDoc(LegalDocumentType type) {
    setState(() {
      _activeDoc = type;
      _showTextSummaryWithPdf = false;
    });
    // Update browser URL without reloading page
    switch (type) {
      case LegalDocumentType.privacyPolicy:
        context.go('/privacy-policy');
        break;
      case LegalDocumentType.termsOfUse:
        context.go('/terms-of-use');
        break;
      case LegalDocumentType.cookiePolicy:
        context.go('/cookie-policy');
        break;
      case LegalDocumentType.websiteDisclaimer:
        context.go('/website-disclaimer');
        break;
      case LegalDocumentType.corporateInformation:
        context.go('/corporate-information');
        break;
      case LegalDocumentType.dataProtection:
        context.go('/data-protection');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < 768;
    final isTablet = screenW >= 768 && screenW < 1100;

    return Scaffold(
      backgroundColor: const Color(0xFF060F1E),
      body: CustomScrollView(
        slivers: [
          // Pinned navigation header
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              child: const AppHeader(activePage: 'legal'),
            ),
          ),

          // Hero Header with Breadcrumb
          SliverToBoxAdapter(
            child: _LegalHero(
              activeDoc: _activeDoc,
              isMobile: isMobile,
            ),
          ),

          // Main Legal Content with Document Tabs
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFFF8FAFC),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 18 : (isTablet ? 32 : 56),
                vertical: isMobile ? 40 : 64,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
                  child: isMobile || isTablet
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDocumentSelector(isMobile: true),
                            const SizedBox(height: 32),
                            _buildDocumentContent(isMobile: isMobile),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Sticky Document Selector Navigation
                            SizedBox(
                              width: 300,
                              child: _buildDocumentSelector(isMobile: false),
                            ),
                            const SizedBox(width: 44),
                            // Right Main Document Reader
                            Expanded(
                              child: _buildDocumentContent(isMobile: isMobile),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),

          // Footer
          const SliverToBoxAdapter(
            child: AppFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSelector({required bool isMobile}) {
    final docs = [
      _DocNavItem(
        type: LegalDocumentType.privacyPolicy,
        title: 'Privacy Policy',
        icon: Icons.privacy_tip_outlined,
        badge: 'DPDP 2023',
      ),
      _DocNavItem(
        type: LegalDocumentType.termsOfUse,
        title: 'Terms of Use',
        icon: Icons.gavel_rounded,
        badge: 'Binding',
      ),
      _DocNavItem(
        type: LegalDocumentType.cookiePolicy,
        title: 'Cookie Policy',
        icon: Icons.cookie_outlined,
        badge: 'Notice',
      ),
      _DocNavItem(
        type: LegalDocumentType.websiteDisclaimer,
        title: 'Website Disclaimer',
        icon: Icons.info_outline_rounded,
        badge: 'Important',
      ),
      _DocNavItem(
        type: LegalDocumentType.corporateInformation,
        title: 'Corporate Information',
        icon: Icons.corporate_fare_rounded,
        badge: 'MCA Data',
      ),
      _DocNavItem(
        type: LegalDocumentType.dataProtection,
        title: 'Data Protection & Inquiries',
        icon: Icons.security_rounded,
        badge: 'Enquiry CRM',
      ),
    ];

    if (isMobile) {
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          child: Row(
            children: docs.map((d) {
              final isSelected = d.type == _activeDoc;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  selected: isSelected,
                  showCheckmark: false,
                  selectedColor: AppTheme.orange,
                  backgroundColor: const Color(0xFFF1F5F9),
                  labelStyle: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF334155),
                  ),
                  label: Text(d.title),
                  onSelected: (_) => _switchDoc(d.type),
                ),
              );
            }).toList(),
          ),
        ),
      );
    }

    // Desktop Sticky Sidebar
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 8, 12, 14),
            child: Text(
              'LEGAL DOCUMENTS',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Color(0xFF94A3B8),
                letterSpacing: 1.5,
              ),
            ),
          ),
          ...docs.map((d) {
            final isSelected = d.type == _activeDoc;
            return _SidebarDocItem(
              item: d,
              isSelected: isSelected,
              onTap: () => _switchDoc(d.type),
            );
          }),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF1F5F9)),
          const SizedBox(height: 12),
          // Direct contact help box
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.headset_mic_outlined, size: 17, color: AppTheme.orange),
                    SizedBox(width: 8),
                    Text(
                      'Legal & Privacy Enquiries',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Have legal, privacy, or statutory questions? Reach our corporate compliance desk.',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => context.go('/contact'),
                  child: const Text(
                    'Contact Corporate Office →',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.orange,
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

  Widget _buildDocumentContent({required bool isMobile}) {
    final docRec = AdminStore.instance.legalDocumentByKey(_activeDoc.name);
    final standardContent = _buildStandardContentWidget();

    if (docRec != null && docRec.hasLivePdf) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _UploadedLegalPdfViewerCard(
            doc: docRec,
            isMobile: isMobile,
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(
                    () => _showTextSummaryWithPdf = !_showTextSummaryWithPdf,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.article_outlined,
                          size: 18,
                          color: Color(0xFF475569),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Standard Structured Web Reference Summary',
                            style: TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        Icon(
                          _showTextSummaryWithPdf
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: const Color(0xFF64748B),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_showTextSummaryWithPdf) ...[
                  const Divider(height: 1, color: Color(0xFFE2E8F0)),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: standardContent,
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    return standardContent;
  }

  Widget _buildStandardContentWidget() {
    switch (_activeDoc) {
      case LegalDocumentType.privacyPolicy:
        return const _PrivacyPolicyContent();
      case LegalDocumentType.termsOfUse:
        return const _TermsOfUseContent();
      case LegalDocumentType.cookiePolicy:
        return const _CookiePolicyContent();
      case LegalDocumentType.websiteDisclaimer:
        return const _WebsiteDisclaimerContent();
      case LegalDocumentType.corporateInformation:
        return const _CorporateInformationContent();
      case LegalDocumentType.dataProtection:
        return const _DataProtectionContent();
    }
  }
}

class _UploadedLegalPdfViewerCard extends StatelessWidget {
  const _UploadedLegalPdfViewerCard({
    required this.doc,
    required this.isMobile,
  });

  final LegalDocumentRecord doc;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final url = doc.pdfBlobUrl!;
    final fileName = doc.pdfFileName ?? '${doc.title}.pdf';

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 14,
              runSpacing: 12,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(
                          Icons.picture_as_pdf_rounded,
                          color: Color(0xFFB91C1C),
                          size: 20,
                        ),
                        Text(
                          doc.title,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0A1628),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.orange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Official PDF · ${doc.version}',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$fileName (${doc.pdfSizeLabel ?? ''}) · Effective: ${doc.effectiveDate}',
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => openPdfUrl(url),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF0A1628),
                        side: const BorderSide(color: Color(0xFFCBD5E1)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                      icon: const Icon(Icons.open_in_new_rounded, size: 16),
                      label: const Text(
                        'Open PDF',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => downloadPdfUrl(url, fileName),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.orange,
                        foregroundColor: AppTheme.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      icon: const Icon(Icons.download_rounded, size: 16),
                      label: const Text(
                        'Download PDF',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          Padding(
            padding: EdgeInsets.all(isMobile ? 12 : 18),
            child: buildEmbeddedPdfViewer(
              viewId: 'public-legal-pdf-${doc.id}-${doc.pdfViewVersion}',
              url: url,
              height: isMobile ? 520 : 780,
            ),
          ),
        ],
      ),
    );
  }
}

class _DocNavItem {
  const _DocNavItem({
    required this.type,
    required this.title,
    required this.icon,
    required this.badge,
  });

  final LegalDocumentType type;
  final String title;
  final IconData icon;
  final String badge;
}

class _SidebarDocItem extends StatelessWidget {
  const _SidebarDocItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final _DocNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.orange.withValues(alpha: 0.10)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? AppTheme.orange.withValues(alpha: 0.4)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  size: 18,
                  color: isSelected ? AppTheme.orange : const Color(0xFF64748B),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 15,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? AppTheme.orange
                          : const Color(0xFF1E293B),
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.orange
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item.badge,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// § HERO SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _LegalHero extends StatelessWidget {
  const _LegalHero({
    required this.activeDoc,
    required this.isMobile,
  });

  final LegalDocumentType activeDoc;
  final bool isMobile;

  String get _title {
    switch (activeDoc) {
      case LegalDocumentType.privacyPolicy:
        return 'Privacy Policy';
      case LegalDocumentType.termsOfUse:
        return 'Terms of Use';
      case LegalDocumentType.cookiePolicy:
        return 'Cookie Policy';
      case LegalDocumentType.websiteDisclaimer:
        return 'Website Disclaimer';
      case LegalDocumentType.corporateInformation:
        return 'Corporate & Legal Information';
      case LegalDocumentType.dataProtection:
        return 'Data Protection & Inquiries';
    }
  }

  String get _subtitle {
    switch (activeDoc) {
      case LegalDocumentType.privacyPolicy:
        return 'Our commitment to data minimization, transparency, and compliance with the DPDP Act, 2023.';
      case LegalDocumentType.termsOfUse:
        return 'Governing terms and conditions for accessing the MCKTECHNICA corporate website and services.';
      case LegalDocumentType.cookiePolicy:
        return 'Details on cookies, analytical telemetry, and how you can manage tracking preferences.';
      case LegalDocumentType.websiteDisclaimer:
        return 'Important public disclosure notices regarding investment, project status, and business offerings.';
      case LegalDocumentType.corporateInformation:
        return 'Authoritative statutory corporate records, operating headquarters, and regulatory particulars.';
      case LegalDocumentType.dataProtection:
        return 'Standard operating procedures for managing corporate inquiries and candidate data security.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF060F1E),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: isMobile ? 48 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Orange dash + Eyebrow
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  Container(
                    width: 24,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppTheme.orange,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Text(
                    'LEGAL & CORPORATE GOVERNANCE',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: isMobile ? 11.5 : 14.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.orange,
                      letterSpacing: 1.6,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Title
              Text(
                _title,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: isMobile ? 28 : 50,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.white,
                  letterSpacing: -0.4,
                ),
              ),

              const SizedBox(height: 12),

              // Subtitle
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: Text(
                  _subtitle,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: isMobile ? 14.5 : 18.5,
                    color: const Color(0xFFBAC7D5),
                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Metadata pill: Entity + Date
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F1E33),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF223652)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 15, color: AppTheme.orange),
                    const SizedBox(width: 8),
                    Text(
                      'MCKTECHNICA PRIVATE LIMITED · Effective Date: November 14, 2026',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: isMobile ? 11.5 : 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8FA3BD),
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
}

// ─────────────────────────────────────────────────────────────────────────────
// DOCUMENT CONTENT BUILDERS
// ─────────────────────────────────────────────────────────────────────────────

// § 1 Privacy Policy
class _PrivacyPolicyContent extends StatelessWidget {
  const _PrivacyPolicyContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Privacy Policy',
      lastUpdated: '14 November 2026',
      children: [
        _p('MCKTECHNICA PRIVATE LIMITED ("MCKTECHNICA", "we", "our", or "us") operates the corporate website www.mcktechnica.com. We are committed to safeguarding personal information, upholding transparency, and ensuring compliance with the Digital Personal Data Protection Act, 2023 (DPDP Act) and applicable laws of India.'),
        _h2('1. Data Controller & Entity Particulars'),
        _p('The data controller responsible for the collection and processing of personal information under this policy is:'),
        _callout([
          'Company Name: MCKTECHNICA PRIVATE LIMITED',
          'Operating Headquarters: Santi Path, Lankeshwar, Guwahati, Assam, India – 781014',
          'Official Corporate Email: contact@mcktechnica.com',
          'Official Website: www.mcktechnica.com',
        ]),
        _h2('2. Categories of Information We Collect'),
        _p('We strictly adhere to the principle of data minimization and only collect personal data necessary to serve legitimate business functions:'),
        _bullet([
          'Corporate & Partnership Enquiries: Name, business email, organisation name, professional designation, country, and message contents.',
          'Investment Discussions: Professional contact credentials, fund or entity details, and areas of business interest.',
          'Recruitment Applications: Full name, contact number, email, educational background, professional experience, and resume/CV attachments.',
          'Technical & Usage Telemetry: Anonymized IP addresses, browser types, operating systems, and page navigation statistics collected via server logs to ensure platform uptime and security.',
        ]),
        _h2('3. Purpose of Processing'),
        _p('Personal data collected through this website is processed solely for the following purposes:'),
        _bullet([
          'Responding to inquiries submitted through our four structured contact pathways.',
          'Facilitating exploratory corporate discussions, strategic alliances, and enterprise technology co-development.',
          'Reviewing candidate profiles and scheduling interviews for verified job vacancies.',
          'Protecting platform integrity, mitigating spam, and preventing unauthorized system access.',
        ]),
        _h2('4. Data Retention and Safeguards'),
        _p('We do not retain personal information indefinitely. Data collected via contact forms is archived or anonymized once the inquiry is resolved or inactive for 24 months. Candidate resumes are maintained for the active recruitment cycle and securely erased unless express consent for talent pool consideration is obtained.'),
        _p('All sensitive attachments, including resumes, are stored in private, encrypted cloud storage buckets with access strictly governed by Role-Based Access Control (RBAC). No resumes or inquiry records are exposed to public search-engine indexation.'),
        _h2('5. Your Rights as a Data Principal'),
        _p('Under the Digital Personal Data Protection Act, 2023, data principals hold the right to:'),
        _bullet([
          'Request confirmation and a summary of personal data being processed.',
          'Request correction or updating of inaccurate or outdated information.',
          'Request erasure of personal data that is no longer necessary for the purpose it was collected.',
          'Withdraw previously granted consent for non-essential communications.',
        ]),
        _p('To exercise your statutory rights or submit a privacy grievance, please email contact@mcktechnica.com.'),
      ],
    );
  }
}

// § 2 Terms of Use
class _TermsOfUseContent extends StatelessWidget {
  const _TermsOfUseContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Terms of Use',
      lastUpdated: '14 November 2026',
      children: [
        _p('Welcome to www.mcktechnica.com. By accessing or using this website, you agree to comply with and be bound by these Terms of Use. If you do not agree to these terms, please refrain from using the site.'),
        _h2('1. Corporate Identity & Permitted Use'),
        _p('This website is operated by MCKTECHNICA PRIVATE LIMITED to provide verified corporate information, communicate strategic capabilities, showcase selected business initiatives, and provide structured inquiry channels. The content is for informational and business evaluation purposes only.'),
        _h2('2. Intellectual Property Rights'),
        _p('All text, graphics, user interfaces, visual designs, brand emblems, software architecture schematics, and the tagline "Engineering Ideas Into Impact" are the exclusive intellectual property of MCKTECHNICA PRIVATE LIMITED and protected under applicable trademark, copyright, and trade secret laws.'),
        _p('You may not reproduce, redistribute, modify, crawl, or harvest any materials without explicit prior written consent from the Managing Director of MCKTECHNICA.'),
        _h2('3. Independent Associated Entities Notice'),
        _p('This website contains profiles of associated businesses, specifically:'),
        _bullet([
          'CLOTREE PRIVATE LIMITED (Lifestyle & Retail)',
          'ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED (Assured / Real Estate)',
        ]),
        _p('These companies operate as distinct and independent legal corporate entities with their own management and commercial policies. Reference to these entities on this website does not constitute a parent-subsidiary relationship or legal liability across corporate boundaries.'),
        _h2('4. Prohibited Activities'),
        _p('Users of this website must not:'),
        _bullet([
          'Attempt to probe, scan, or test the vulnerability of the website, APIs, or infrastructure.',
          'Circumvent access controls, authentication gates, or rate-limiting safeguards.',
          'Transmit viruses, trojans, malicious scripts, or unsolicited promotional materials.',
          'Submit fraudulent, misleading, or abusive inquiries through the contact or recruitment forms.',
        ]),
        _h2('5. Governing Law and Jurisdiction'),
        _p('These Terms of Use are governed by the laws of India. Any disputes arising in connection with the website shall be subject to the exclusive jurisdiction of the competent courts of Guwahati, Assam, India.'),
      ],
    );
  }
}

// § 3 Cookie Policy
class _CookiePolicyContent extends StatelessWidget {
  const _CookiePolicyContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Cookie Policy',
      lastUpdated: '14 November 2026',
      children: [
        _p('This Cookie Policy explains how MCKTECHNICA PRIVATE LIMITED uses cookies and similar digital technologies to maintain website functionality, measure performance, and deliver a reliable user experience.'),
        _h2('1. What Are Cookies?'),
        _p('Cookies are small text files that web servers place on your device when you visit a website. They enable websites to recall user preferences, ensure session integrity, and understand how pages are navigated.'),
        _h2('2. Categories of Cookies We Use'),
        _bullet([
          'Strictly Necessary Cookies: Essential for secure navigation, routing between pages, and protecting against CSRF attacks. These cannot be disabled.',
          'Performance & Analytics Telemetry: Measure aggregate, anonymous page visit counts, viewport dimensions, and rendering speeds to optimize responsive performance.',
          'Functional Preferences: Store user choices such as navigation menu states and accessibility preferences.',
        ]),
        _callout([
          'We do not deploy intrusive third-party behavioral advertising cookies, pixel trackers, or data-broker syndication tags on www.mcktechnica.com.',
        ]),
        _h2('3. Managing Your Cookie Preferences'),
        _p('You can configure your browser settings to reject or delete cookies. Please note that disabling essential cookies may impact specific responsive navigation features.'),
      ],
    );
  }
}

// § 4 Website Disclaimer
class _WebsiteDisclaimerContent extends StatelessWidget {
  const _WebsiteDisclaimerContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Website Disclaimer',
      lastUpdated: '14 November 2026',
      children: [
        _p('The information provided on www.mcktechnica.com is published in good faith by MCKTECHNICA PRIVATE LIMITED for general corporate overview and preliminary business discussion purposes only.'),
        _h2('1. No Financial or Investment Solicitation'),
        _p('Nothing on this website constitutes an offer, solicitation, prospectus, or recommendation to purchase securities, debentures, tokens, equity shares, or any financial products. No investment decisions should be made based solely on the public materials presented herein.'),
        _p('Any potential commercial or funding discussion is strictly subject to mutual due diligence, definitive legal documentation, and verification of regulatory compliance.'),
        _h2('2. Project Development Status Notice'),
        _p('To ensure transparent communication, MCKTECHNICA classifies its portfolio initiatives into distinct public categories:'),
        _bullet([
          'Under Development: Actively being engineered and implemented (e.g. MCK Pay, MAVION, DTAXIFI, Travel & Tourism Ecosystem, NGO Digital Ecosystem). Features remain under development until publicly deployed.',
          'Upcoming Initiatives: Approved strategic concepts planned for future phases (e.g. NEVILO, Food & Restaurant, Mobility & Logistics, Agriculture). These initiatives are not currently in commercial release.',
        ]),
        _p('MCKTECHNICA makes no guarantees regarding release dates, feature completeness, or commercial deployment for projects under development.'),
        _h2('3. External Links Disclaimer'),
        _p('This website may contain links to external web platforms operated by associated entities or third parties. MCKTECHNICA is not responsible for the content, privacy practices, or availability of external websites.'),
      ],
    );
  }
}

// § 5 Corporate Information
class _CorporateInformationContent extends StatelessWidget {
  const _CorporateInformationContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Corporate & Legal Information',
      lastUpdated: '14 November 2026',
      children: [
        _p('Statutory corporate and legal information for MCKTECHNICA PRIVATE LIMITED, in accordance with the Companies Act, 2013 and Ministry of Corporate Affairs (MCA) disclosures:'),
        _callout([
          'Legal Corporate Name: MCKTECHNICA PRIVATE LIMITED',
          'Company Type: Private Limited Company (Incorporated under the Companies Act, 2013)',
          'Operating Headquarters: Santi Path, Lankeshwar, Guwahati, Assam, India – 781014',
          'Official Corporate Contact: contact@mcktechnica.com',
          'Corporate Website: www.mcktechnica.com',
          'Corporate Tagline: Engineering Ideas Into Impact.',
        ]),
        _h2('1. Business Focus & Positioning'),
        _p('MCKTECHNICA is an India-based, technology-led enterprise focused on engineering digital products, developing technology-driven businesses, and cultivating scalable opportunities across high-potential sectors.'),
        _h2('2. Inter-Company Relationship Disclosures'),
        _p('CLOTREE PRIVATE LIMITED and ADI SESHA UNIFIED REAL ESTATE DEVELOPERS PRIVATE LIMITED are associated companies operating under common promoter ownership. They maintain independent board governance, operational capital, and distinct corporate legal identities.'),
        _h2('3. Official Correspondence'),
        _p('All formal notices, legal communications, or statutory inquiries should be addressed to the operating headquarters in Guwahati, Assam, or transmitted via email to contact@mcktechnica.com.'),
      ],
    );
  }
}

// § 6 Data Protection & Inquiries
class _DataProtectionContent extends StatelessWidget {
  const _DataProtectionContent();

  @override
  Widget build(BuildContext context) {
    return _LegalPaper(
      title: 'Data Protection & Enquiry Handling',
      lastUpdated: '14 November 2026',
      children: [
        _p('This document outlines the operational and security protocols used by MCKTECHNICA to manage corporate inquiries, investor correspondence, and recruitment workflows.'),
        _h2('1. Enquiry Categorization & Routing'),
        _p('Submissions via www.mcktechnica.com are routed through a private CRM pipeline segmented into four discrete categories:'),
        _bullet([
          'Investment & Funding Enquiries: Handled exclusively by designated executive leadership.',
          'Strategic Partnerships: Managed by enterprise business development teams.',
          'Technology & Collaboration: Evaluated by software architecture and engineering leads.',
          'General Corporate Enquiries: Triaged by operations support.',
        ]),
        _h2('2. Strict Prohibition on Sensitive Financial Credentials'),
        _callout([
          'Do NOT transmit bank account details, credit card numbers, passwords, OTPs, or government identity cards through our public website forms. Initial inquiries should only include high-level business introductions.',
        ]),
        _h2('3. Recruitment File Security'),
        _p('Candidate resumes submitted via the Careers portal are encrypted in transit and at rest. Access is limited strictly to authorized hiring managers and HR personnel. Resumes are never exposed in public directories or indexed by search engines.'),
        _h2('4. Security Incident Management'),
        _p('We maintain active server monitoring, TLS encryption across all endpoints, automated rate limiting, and an incident escalation response plan to address any suspected data security concerns.'),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// REUSABLE LEGAL PAPER WRAPPER & TYPOGRAPHY HELPERS
// ─────────────────────────────────────────────────────────────────────────────
class _LegalPaper extends StatelessWidget {
  const _LegalPaper({
    required this.title,
    required this.lastUpdated,
    required this.children,
  });

  final String title;
  final String lastUpdated;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                'Version: $lastUpdated',
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFE2E8F0), height: 1),
          const SizedBox(height: 24),
          ...children,
        ],
      ),
    );
  }
}

Widget _h2(String text) {
  return Padding(
    padding: const EdgeInsets.only(top: 26, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: Color(0xFF0F172A),
        letterSpacing: -0.2,
      ),
    ),
  );
}

Widget _p(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Color(0xFF475569),
        height: 1.65,
      ),
    ),
  );
}

Widget _bullet(List<String> items) {
  return Padding(
    padding: const EdgeInsets.only(left: 8, bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppTheme.orange,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 15.5,
                    color: Color(0xFF475569),
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ),
  );
}

Widget _callout(List<String> lines) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: Color(0xFFF8FAFC),
          border: Border(
            left: BorderSide(color: AppTheme.orange, width: 4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines.map((line) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.5),
              child: Text(
                line,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                  height: 1.5,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ),
  );
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.child});
  final Widget child;

  @override
  double get minExtent => AppTheme.headerHeight;

  @override
  double get maxExtent => AppTheme.headerHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) =>
      child;

  @override
  bool shouldRebuild(covariant _HeaderDelegate oldDelegate) =>
      oldDelegate.child != child;
}
