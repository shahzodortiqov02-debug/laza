import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _rememberMe = true;
  final TextEditingController _emailController = TextEditingController(text: 'Esther Howard');
  final TextEditingController _passwordController = TextEditingController(text: 'HJ@#9783kja');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() async {
    final success = await AuthController.instance.login(
      _emailController.text,
      _passwordController.text,
    );

    if (success) {
      if (mounted) Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    } else {
      // For demo purposes, we allow any login if validation passes UI
      if (mounted) Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: SamsungInteractive(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(Icons.arrow_back),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Welcome',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: 32,
                      ),
                      textAlign: TextAlign.center,
                    ).animate().fadeIn().slideY(begin: -0.2),
                    const SizedBox(height: 8),
                    Text(
                      'Please enter your data to continue',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(delay: 100.ms),
                    const SizedBox(height: 60),
                    _buildTextField(
                      context, 
                      'Username', 
                      'Enter username', 
                      controller: _emailController,
                      suffix: const Icon(Icons.check, color: Colors.green, size: 18)
                    ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                    const SizedBox(height: 25),
                    _buildTextField(
                      context, 
                      'Password', 
                      'Enter password', 
                      controller: _passwordController,
                      obscure: true,
                      suffix: const Text('Strong', style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w800))
                    ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1),
                    const SizedBox(height: 25),
                    Align(
                      alignment: Alignment.centerRight,
                      child: SamsungInteractive(
                        onTap: () => Navigator.pushNamed(context, '/forgot-password'),
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(color: Colors.red, fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Remember me', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                        Switch.adaptive(
                          value: _rememberMe,
                          activeTrackColor: Colors.green,
                          onChanged: (v) => setState(() => _rememberMe = v),
                        ),
                      ],
                    ).animate().fadeIn(delay: 500.ms),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: theme.textTheme.bodySmall?.copyWith(color: AppColors.grey, fontWeight: FontWeight.w500),
                      children: [
                        const TextSpan(text: 'By connecting your account confirm that you agree with our '),
                        TextSpan(
                          text: 'Term and Condition',
                          style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 600.ms),
                  const SizedBox(height: 25),
                  ValueListenableBuilder<bool>(
                    valueListenable: AuthController.instance.loading,
                    builder: (context, loading, child) {
                      return SamsungButton(
                        onTap: loading ? () {} : _login,
                        label: 'Login',
                        isLoading: loading,
                      );
                    },
                  ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String label, String hint, {bool obscure = false, Widget? suffix, TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.grey, fontSize: 13)),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: suffix != null ? Padding(
              padding: const EdgeInsets.only(top: 15),
              child: suffix,
            ) : null,
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black12)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
          ),
        ),
      ],
    );
  }
}
