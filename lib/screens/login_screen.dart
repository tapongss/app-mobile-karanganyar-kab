import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'register_screen.dart';
import 'verification_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  final _password = TextEditingController();

  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    FocusScope.of(context).unfocus();
    try {
      final challenge = await AuthService.login(
        identifier: _identifier.text,
        password: _password.text,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => VerificationScreen(challenge: challenge),
        ),
      );
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
            () => _error = 'Tidak dapat masuk saat ini. Periksa koneksi Anda.');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _openRegister() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
  }

  void _forgotPassword() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        icon: const Icon(Icons.lock_reset_rounded,
            color: AppColors.orange, size: 32),
        title: const Text('Lupa kata sandi?'),
        content: const Text(
          'Untuk prototipe ini, kata sandi tidak dapat diatur ulang secara mandiri. '
          'Silakan daftarkan akun baru atau hubungi Diskominfo Kabupaten Karanganyar.',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: FilledButton.styleFrom(minimumSize: const Size(120, 42)),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  void _showEnglishInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Versi bahasa Inggris segera hadir.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    final size = MediaQuery.sizeOf(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    final headerHeight =
        (size.height * 0.315).clamp(226.0, 286.0) + topInset * 0.45;
    final cardTop = headerHeight - 30;

    return Scaffold(
      backgroundColor: isDark ? theme.scaffoldBackgroundColor : Colors.white,
      resizeToAvoidBottomInset: false,
      body: SizedBox.expand(
        child: Stack(
          children: [
            OrangeHeader(
              height: headerHeight,
              child: Padding(
                padding: EdgeInsets.fromLTRB(22, topInset + 18, 22, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: _LanguageToggle(onEnglish: _showEnglishInfo),
                    ),
                    const Spacer(),
                    const Text(
                      'Selamat Datang,\nwarga Karanganyar!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'Satu akun untuk semua layanan Karanganyar.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 11.5,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              top: cardTop,
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? cs.surface : Colors.white,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withValues(alpha: isDark ? 0.3 : 0.07),
                      blurRadius: 26,
                      offset: const Offset(0, -6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final padding =
                          EdgeInsets.fromLTRB(22, 22, 22, 22 + bottomInset);
                      return SingleChildScrollView(
                        padding: padding,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: math.max(
                              0,
                              constraints.maxHeight - padding.vertical,
                            ),
                          ),
                          child: IntrinsicHeight(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _SegmentedTabs(onRegister: _openRegister),
                                  const SizedBox(height: 24),
                                  const _FieldLabel('Username atau Email'),
                                  const SizedBox(height: 7),
                                  TextFormField(
                                    controller: _identifier,
                                    textInputAction: TextInputAction.next,
                                    autocorrect: false,
                                    style: TextStyle(
                                      color: cs.onSurface,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: _inputDecoration(
                                      context,
                                      hint: 'Masukkan username atau email',
                                      icon: Icons.person_outline_rounded,
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                            ? 'Username atau email wajib diisi.'
                                            : null,
                                  ),
                                  const SizedBox(height: 14),
                                  const _FieldLabel('Kata Sandi'),
                                  const SizedBox(height: 7),
                                  TextFormField(
                                    controller: _password,
                                    obscureText: _obscure,
                                    textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (_) => _submit(),
                                    style: TextStyle(
                                      color: cs.onSurface,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: _inputDecoration(
                                      context,
                                      hint: 'Masukkan Kata sandi',
                                      icon: Icons.lock_outline_rounded,
                                      suffix: IconButton(
                                        onPressed: () => setState(
                                            () => _obscure = !_obscure),
                                        icon: Icon(
                                          _obscure
                                              ? Icons.visibility_outlined
                                              : Icons.visibility_off_outlined,
                                          size: 16,
                                          color: isDark
                                              ? cs.onSurfaceVariant
                                              : AppColors.inkMuted,
                                        ),
                                        splashRadius: 18,
                                        padding: EdgeInsets.zero,
                                      ),
                                    ),
                                    validator: (v) => (v == null || v.isEmpty)
                                        ? 'Kata sandi wajib diisi.'
                                        : null,
                                  ),
                                  const SizedBox(height: 2),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: _forgotPassword,
                                      style: TextButton.styleFrom(
                                        foregroundColor: accent,
                                        minimumSize: const Size(0, 28),
                                        padding: EdgeInsets.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        textStyle: const TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      child: const Text('Lupa kata sandi?'),
                                    ),
                                  ),
                                  if (_error != null) ...[
                                    const SizedBox(height: 8),
                                    _ErrorBox(message: _error!),
                                  ],
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 44,
                                    child: FilledButton(
                                      onPressed: _loading ? null : _submit,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: AppColors.orange,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(9),
                                        ),
                                        textStyle: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      child: _loading
                                          ? const SizedBox(
                                              height: 18,
                                              width: 18,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            )
                                          : const Text('Masuk'),
                                    ),
                                  ),
                                  const Spacer(),
                                  const SizedBox(height: 26),
                                  const _PrivacyNote(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final muted = isDark ? cs.onSurfaceVariant : AppColors.inkMuted;
    final borderColor = isDark ? cs.outlineVariant : AppColors.cardBorder;
    const radius = BorderRadius.all(Radius.circular(9));
    return InputDecoration(
      isDense: true,
      filled: true,
      fillColor: isDark ? cs.surfaceContainerHighest : Colors.white,
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 11.5,
        color: muted,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(icon, size: 17, color: muted),
      prefixIconConstraints: const BoxConstraints(minWidth: 38, minHeight: 38),
      suffixIcon: suffix,
      suffixIconConstraints: const BoxConstraints(minWidth: 38, minHeight: 38),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.orange, width: 1.3),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.red),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.red, width: 1.3),
      ),
      errorStyle: const TextStyle(fontSize: 10, height: 1.25),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final VoidCallback onEnglish;
  const _LanguageToggle({required this.onEnglish});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'ID',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          height: 10,
          width: 1,
          margin: const EdgeInsets.symmetric(horizontal: 7),
          color: Colors.white.withValues(alpha: 0.55),
        ),
        GestureDetector(
          onTap: onEnglish,
          child: Text(
            'EN',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _SegmentedTabs extends StatelessWidget {
  final VoidCallback onRegister;
  const _SegmentedTabs({required this.onRegister});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      height: 42,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: isDark ? cs.surfaceContainerHighest : const Color(0xFFF1F1F4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Expanded(
            child: _Segment(label: 'Masuk', selected: true),
          ),
          Expanded(
            child: _Segment(label: 'Daftar', onTap: onRegister),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const _Segment({
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: selected
              ? (isDark ? cs.surface : Colors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: selected
                ? (isDark ? AppColors.orangeBright : AppColors.orange)
                : (isDark ? cs.onSurfaceVariant : AppColors.inkSoft),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  final String message;
  const _ErrorBox({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final errorColor = isDark ? const Color(0xFFFF8A80) : AppColors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color:
            isDark ? AppColors.red.withValues(alpha: 0.18) : AppColors.redSoft,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 15, color: errorColor),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 10.5,
                color: errorColor,
                height: 1.35,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrivacyNote extends StatelessWidget {
  const _PrivacyNote();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final muted = cs.onSurfaceVariant;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(Icons.verified_user_outlined, size: 12, color: muted),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            'Data pribadi Anda dilindungi sesuai UU perlindungan Data Pribadi.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9,
              height: 1.45,
              color: muted.withValues(alpha: 0.95),
            ),
          ),
        ),
      ],
    );
  }
}
