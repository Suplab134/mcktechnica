import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/about_page.dart';
import 'pages/portfolio_page.dart';
import 'pages/contact_page.dart';
import 'pages/careers_page.dart';
import 'pages/associated_companies_page.dart';
import 'pages/investment_partnerships_page.dart';
import 'pages/technology_page.dart';
import 'pages/legal_page.dart';
import 'pages/project_detail_page.dart';
import 'pages/associated_company_detail_page.dart';
import 'pages/admin_login_page.dart';
import 'admin/admin_shell.dart';

// ─── Router ───────────────────────────────────────────────────────────────────
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/about',
      builder: (context, state) => const AboutPage(),
    ),
    GoRoute(
      path: '/about-us',
      redirect: (context, state) => '/about',
    ),
    GoRoute(
      path: '/business-strategy',
      redirect: (context, state) => '/portfolio',
    ),
    GoRoute(
      path: '/corporate-approach',
      redirect: (context, state) => '/about',
    ),
    GoRoute(
      path: '/leadership',
      redirect: (context, state) => '/about',
    ),
    GoRoute(
      path: '/portfolio',
      builder: (context, state) => const PortfolioPage(),
    ),
    GoRoute(
      path: '/portfolio/under-development',
      redirect: (context, state) => '/portfolio',
    ),
    GoRoute(
      path: '/portfolio/upcoming-initiatives',
      redirect: (context, state) => '/portfolio',
    ),
    GoRoute(
      path: '/portfolio/in-development/:slug',
      redirect: (context, state) => '/portfolio/${state.pathParameters['slug']}',
    ),
    GoRoute(
      path: '/portfolio/upcoming/:slug',
      redirect: (context, state) => '/portfolio/${state.pathParameters['slug']}',
    ),
    GoRoute(
      path: '/portfolio/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug'] ?? 'mck-pay';
        return ProjectDetailPage(slug: slug);
      },
    ),
    GoRoute(
      path: '/associated-companies',
      builder: (context, state) => const AssociatedCompaniesPage(),
    ),
    GoRoute(
      path: '/associated-companies/clotree',
      builder: (context, state) =>
          const AssociatedCompanyDetailPage(companyKey: 'clotree'),
    ),
    GoRoute(
      path: '/associated-companies/assured',
      builder: (context, state) =>
          const AssociatedCompanyDetailPage(companyKey: 'assured'),
    ),
    GoRoute(
      path: '/associated-companies/:companyKey',
      builder: (context, state) {
        final key = state.pathParameters['companyKey'] ?? 'clotree';
        return AssociatedCompanyDetailPage(companyKey: key);
      },
    ),
    GoRoute(
      path: '/technology-innovation',
      builder: (context, state) => const TechnologyPage(),
    ),
    GoRoute(
      path: '/technology',
      redirect: (context, state) => '/technology-innovation',
    ),
    GoRoute(
      path: '/investment-partnerships',
      builder: (context, state) => const InvestmentPartnershipsPage(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactPage(),
    ),
    GoRoute(
      path: '/careers',
      builder: (context, state) => const CareersPage(),
    ),
    // ── Legal & Corporate Information Pages ─────────────────────────────────
    GoRoute(
      path: '/privacy-policy',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.privacyPolicy),
    ),
    GoRoute(
      path: '/terms-of-use',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.termsOfUse),
    ),
    GoRoute(
      path: '/cookie-policy',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.cookiePolicy),
    ),
    GoRoute(
      path: '/website-disclaimer',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.websiteDisclaimer),
    ),
    GoRoute(
      path: '/corporate-information',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.corporateInformation),
    ),
    GoRoute(
      path: '/data-protection',
      builder: (context, state) =>
          const LegalPage(initialDoc: LegalDocumentType.dataProtection),
    ),
    GoRoute(
      path: '/legal',
      redirect: (context, state) => '/privacy-policy',
    ),
    // ── Private Admin Governance & Operations Portal (Parts 09 & 10) ────────
    GoRoute(
      path: '/admin',
      redirect: (context, state) => '/admin/login',
    ),
    GoRoute(
      path: '/admin/login',
      builder: (context, state) => const AdminLoginPage(),
    ),
    GoRoute(
      path: '/admin/dashboard',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.overview),
    ),
    GoRoute(
      path: '/admin/cms',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.cms),
    ),
    GoRoute(
      path: '/admin/portfolio',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.portfolio),
    ),
    GoRoute(
      path: '/admin/legal',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.legal),
    ),
    GoRoute(
      path: '/admin/crm',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.crm),
    ),
    GoRoute(
      path: '/admin/recruitment',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.recruitment),
    ),
    GoRoute(
      path: '/admin/users',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.users),
    ),
    GoRoute(
      path: '/admin/audit',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.audit),
    ),
    GoRoute(
      path: '/admin/settings',
      builder: (context, state) =>
          const AdminShellPage(activeModule: AdminModule.settings),
    ),
  ],
);

void main() {
  runApp(const MCKTechnicaApp());
}

/// Application root widget.
class MCKTechnicaApp extends StatelessWidget {
  const MCKTechnicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MCKTechnica',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      routerConfig: _router,
    );
  }
}
