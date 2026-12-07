import 'package:flutter/material.dart';

/// Central theme configuration for MCKTechnica corporate website.
/// All colours, typography, spacing constants and the MaterialTheme
/// are defined here so individual widgets never hard-code values.
class AppTheme {
  AppTheme._(); // prevent instantiation

  // ─── Brand Colours ────────────────────────────────────────────────────────
  static const Color primaryDark    = Color(0xFF08111F); // deepest navy background
  static const Color navyDark       = Color(0xFF0A1628); // header / hero background
  static const Color navyMid        = Color(0xFF0D1E35); // slightly lighter navy
  static const Color primaryBlue    = Color(0xFF0D3B6E); // corporate blue
  static const Color accentBlue     = Color(0xFF1A6BB5); // accent / mid blue
  static const Color highlightBlue  = Color(0xFF00A8E8); // bright highlight
  static const Color orange         = Color(0xFFFF6B00); // primary orange accent
  static const Color orangeLight    = Color(0xFFFF8C00); // lighter orange
  static const Color silver         = Color(0xFFD0D8E4); // silver / light text
  static const Color gold           = Color(0xFFD4A843); // gold accent
  static const Color lightGrey      = Color(0xFFF4F5F7); // light section backgrounds
  static const Color midGrey        = Color(0xFF6B7280); // body text secondary
  static const Color white          = Color(0xFFFFFFFF);
  static const Color black          = Color(0xFF0A0A0A);
  static const Color dividerColor   = Color(0xFFE5E7EB);
  static const Color navDivider     = Color(0xFF1E2D45); // header vertical divider

  // ─── Typography ───────────────────────────────────────────────────────────
  static const String fontFamily = 'Roboto';

  static const TextStyle heroHeadline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 48,
    fontWeight: FontWeight.w800,
    color: white,
    height: 1.15,
    letterSpacing: -0.5,
  );

  static const TextStyle heroHeadlineMobile = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: white,
    height: 1.2,
    letterSpacing: -0.3,
  );

  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 52,
    fontWeight: FontWeight.w700,
    color: white,
    letterSpacing: -0.5,
    height: 1.15,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 42,
    fontWeight: FontWeight.w700,
    color: black,
    letterSpacing: -0.3,
    height: 1.2,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 34,
    fontWeight: FontWeight.w700,
    color: black,
    height: 1.25,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: black,
    height: 1.3,
  );

  static const TextStyle titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 21,
    fontWeight: FontWeight.w600,
    color: black,
    height: 1.4,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.5,
    fontWeight: FontWeight.w400,
    color: midGrey,
    height: 1.65,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: midGrey,
    height: 1.65,
  );

  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: white,
    letterSpacing: 1.2,
  );

  static const TextStyle navLink = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: white,
    letterSpacing: 0.2,
  );

  static const TextStyle navLinkActive = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: white,
    letterSpacing: 0.2,
  );

  static const TextStyle sectionEyebrow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w700,
    color: orange,
    letterSpacing: 2.0,
  );

  static const TextStyle sectionHeadingDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    color: Color(0xFF0A1628),
    height: 1.2,
    letterSpacing: -0.3,
  );

  static const TextStyle sectionHeadingLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    color: white,
    height: 1.2,
    letterSpacing: -0.3,
  );

  // ─── Spacing Constants ────────────────────────────────────────────────────
  static const double spaceXS   = 4.0;
  static const double spaceS    = 8.0;
  static const double spaceM    = 16.0;
  static const double spaceL    = 24.0;
  static const double spaceXL   = 40.0;
  static const double spaceXXL  = 64.0;
  static const double spaceXXXL = 96.0;

  static const double maxContentWidth = 1540.0;
  static const double headerHeight    = 76.0;

  // ─── Responsive Breakpoints ───────────────────────────────────────────────
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1024.0;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= mobileBreakpoint &&
      MediaQuery.of(context).size.width < tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  // ─── MaterialTheme ────────────────────────────────────────────────────────
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        fontFamily: fontFamily,
        colorScheme: const ColorScheme.dark(
          primary: orange,
          secondary: accentBlue,
          surface: navyDark,
          onPrimary: white,
          onSecondary: white,
          onSurface: white,
        ),
        scaffoldBackgroundColor: navyDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: navyDark,
          foregroundColor: white,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          displayLarge:   displayLarge,
          displayMedium:  displayMedium,
          headlineLarge:  headlineLarge,
          headlineMedium: headlineMedium,
          titleLarge:     titleLarge,
          bodyLarge:      bodyLarge,
          bodyMedium:     bodyMedium,
          labelLarge:     labelLarge,
        ),
        dividerColor: dividerColor,
      );
}
