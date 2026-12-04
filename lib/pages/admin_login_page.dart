import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../admin/admin_models.dart';
import '../admin/admin_widgets.dart';
import '../theme/app_theme.dart';

const _kLogoAsset = 'assets/logos/mcktechnica_logo_4k.webp';

/// Private Admin Authentication Portal (/admin/login).
/// Uses corporate Navy/Orange/Slate tokens without purple gradients or emojis.
class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'md@mcktechnica.com');
  final _passwordCtrl = TextEditingController(text: '••••••••••••');
  final _mfaCtrl = TextEditingController(text: '482910');

  AdminRole _selectedRole = AdminRole.managingDirector;
  bool _obscurePassword = true;
  bool _submitting = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _mfaCtrl.dispose();
    super.dispose();
  }

  void _onRolePicked(AdminRole role) {
    setState(() {
      _selectedRole = role;
      _emailCtrl.text = '${role.code.toLowerCase()}@mcktechnica.com';
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 220));
    AdminStore.instance.signIn(
      email: _emailCtrl.text,
      role: _selectedRole,
    );
    if (mounted) {
      setState(() => _submitting = false);
      context.go('/admin/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isWide = screenW >= 900;

    return Scaffold(
      backgroundColor: AdminColors.sidebarBg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: isWide
                  ? IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 5, child: _BrandSecurityPanel()),
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 6,
                            child: _LoginCard(
                              formKey: _formKey,
                              emailCtrl: _emailCtrl,
                              passwordCtrl: _passwordCtrl,
                              mfaCtrl: _mfaCtrl,
                              selectedRole: _selectedRole,
                              obscurePassword: _obscurePassword,
                              submitting: _submitting,
                              onToggleObscure: () => setState(
                                  () => _obscurePassword = !_obscurePassword),
                              onRolePicked: _onRolePicked,
                              onSubmit: _submit,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _LoginCard(
                          formKey: _formKey,
                          emailCtrl: _emailCtrl,
                          passwordCtrl: _passwordCtrl,
                          mfaCtrl: _mfaCtrl,
                          selectedRole: _selectedRole,
                          obscurePassword: _obscurePassword,
                          submitting: _submitting,
                          onToggleObscure: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                          onRolePicked: _onRolePicked,
                          onSubmit: _submit,
                        ),
                        const SizedBox(height: 20),
                        _BrandSecurityPanel(),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandSecurityPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.navyDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AdminColors.darkBorder, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                _kLogoAsset,
                height: 40,
                fit: BoxFit.contain,
                errorBuilder: (ctx, err, stack) => const Text(
                  'MCKTECHNICA',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.white,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppTheme.orange,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'PRIVATE CONTROL CENTRE',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.orange,
                      letterSpacing: 1.8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'Corporate Governance,\nCRM & Recruitment Portal',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.white,
                  height: 1.22,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Role-governed operations console for managing public disclosures, portfolio approvals, investor/partner enquiries, and talent pipelines.',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  color: Color(0xFF94A3B8),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 26),
              const _SecurityPoint(
                icon: Icons.verified_user_outlined,
                title: 'Least-Privilege RBAC (R01–R11)',
                desc: 'Backend-enforced separation between editorial drafting, executive approvals, CRM, and recruitment.',
              ),
              const SizedBox(height: 14),
              const _SecurityPoint(
                icon: Icons.phonelink_lock_outlined,
                title: 'MFA & Immutable Audit Trail',
                desc: 'Privileged sessions, status transitions, and data views are logged with actor attribution.',
              ),
              const SizedBox(height: 14),
              const _SecurityPoint(
                icon: Icons.visibility_off_outlined,
                title: 'Zero Public Indexing',
                desc: 'Private /admin routes and candidate records are strictly isolated from public site search and SEO.',
              ),
            ],
          ),
          const SizedBox(height: 24),
          InkWell(
            onTap: () => context.go('/'),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.arrow_back_rounded,
                      color: AppTheme.orange, size: 16),
                  SizedBox(width: 8),
                  Text(
                    'Return to Public Website',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.orange,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SecurityPoint extends StatelessWidget {
  const _SecurityPoint({
    required this.icon,
    required this.title,
    required this.desc,
  });

  final IconData icon;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppTheme.orange.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.orange, size: 18),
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
                  color: AppTheme.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 12,
                  color: Color(0xFF94A3B8),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LoginCard extends StatelessWidget {
  const _LoginCard({
    required this.formKey,
    required this.emailCtrl,
    required this.passwordCtrl,
    required this.mfaCtrl,
    required this.selectedRole,
    required this.obscurePassword,
    required this.submitting,
    required this.onToggleObscure,
    required this.onRolePicked,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailCtrl;
  final TextEditingController passwordCtrl;
  final TextEditingController mfaCtrl;
  final AdminRole selectedRole;
  final bool obscurePassword;
  final bool submitting;
  final VoidCallback onToggleObscure;
  final ValueChanged<AdminRole> onRolePicked;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AdminColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AdminColors.border, width: 1.2),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Sign In to Admin Dashboard',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AdminColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Select an authorised functional role to preview role-based controls, or authenticate with company credentials.',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13,
                color: AdminColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),

            // Functional Role Selector (for RBAC review)
            const Text(
              'Authorised Functional Role',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AdminColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<AdminRole>(
              initialValue: selectedRole,
              isExpanded: true,
              dropdownColor: AdminColors.cardBg,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AdminColors.textPrimary,
              ),
              decoration: InputDecoration(
                prefixIcon: const Icon(
                  Icons.badge_outlined,
                  color: AppTheme.orange,
                  size: 19,
                ),
                filled: true,
                fillColor: AdminColors.canvasBg,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AdminColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AdminColors.border),
                ),
              ),
              items: AdminRole.values
                  .map(
                    (r) => DropdownMenuItem(
                      value: r,
                      child: Text('${r.code} · ${r.title}',
                          overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) onRolePicked(val);
              },
            ),
            const SizedBox(height: 6),
            Text(
              selectedRole.description,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 11.5,
                color: AdminColors.textMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),

            // Work Email
            _FieldLabel('Company Work Email'),
            const SizedBox(height: 6),
            TextFormField(
              controller: emailCtrl,
              style: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13.5,
                color: AdminColors.textPrimary,
              ),
              decoration: _inputDecoration(
                hint: 'name@mcktechnica.com',
                icon: Icons.mail_outline_rounded,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty || !v.contains('@')) {
                  return 'Enter a valid corporate email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),

            // Password & MFA Code Row (uses MediaQuery instead of LayoutBuilder so parent IntrinsicHeight measures safely)
            Builder(
              builder: (ctx) {
                final narrow = MediaQuery.of(ctx).size.width < 520;
                final passField = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FieldLabel('Password'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: passwordCtrl,
                      obscureText: obscurePassword,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13.5,
                        color: AdminColors.textPrimary,
                      ),
                      decoration: _inputDecoration(
                        hint: 'Enter password',
                        icon: Icons.lock_outline_rounded,
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 18,
                            color: AdminColors.textMuted,
                          ),
                          onPressed: onToggleObscure,
                        ),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                  ],
                );

                final mfaField = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FieldLabel('MFA 6-Digit Code'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: mfaCtrl,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13.5,
                        color: AdminColors.textPrimary,
                        letterSpacing: 1.5,
                      ),
                      decoration: _inputDecoration(
                        hint: '6-digit TOTP',
                        icon: Icons.security_rounded,
                      ),
                      validator: (v) => (v == null || v.trim().length < 6)
                          ? 'Enter 6-digit code'
                          : null,
                    ),
                  ],
                );

                if (narrow) {
                  return Column(
                    children: [
                      passField,
                      const SizedBox(height: 14),
                      mfaField,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: passField),
                    const SizedBox(width: 12),
                    Expanded(flex: 4, child: mfaField),
                  ],
                );
              },
            ),

            const SizedBox(height: 22),

            SizedBox(
              height: 46,
              child: ElevatedButton.icon(
                onPressed: submitting ? null : onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.orange,
                  foregroundColor: AppTheme.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  submitting
                      ? Icons.hourglass_top_rounded
                      : Icons.admin_panel_settings_outlined,
                  size: 18,
                ),
                label: Text(
                  submitting
                      ? 'Authenticating Session...'
                      : 'Sign In (${selectedRole.code} · ${selectedRole.shortTitle})',
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AdminColors.canvasBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AdminColors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.info_outline_rounded,
                      size: 16, color: AdminColors.infoBlue),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Staging UI Preview: Production authentication binds to backend HTTP-only session cookies, CSRF validation, and server-side RBAC policies.',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5,
                        color: AdminColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 13,
        color: AdminColors.textMuted,
      ),
      prefixIcon: Icon(icon, size: 18, color: AdminColors.textMuted),
      filled: true,
      fillColor: AdminColors.canvasBg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AdminColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AdminColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppTheme.orange, width: 1.5),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AdminColors.textPrimary,
      ),
    );
  }
}
