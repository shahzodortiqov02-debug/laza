import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  Future<void> _handleSocialLogin(String provider) async {
    final success = await AuthController.instance.loginWithSocial(provider);
    if (success && mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ValueListenableBuilder<bool>(
            valueListenable: AuthController.instance.loading,
            builder: (context, loading, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 2),
                  Text(
                    "Let's Get Started",
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn().slideY(begin: -0.2),
                  const Spacer(flex: 2),
                  _SocialButton(
                    label: 'Facebook',
                    color: const Color(0xFF4267B2),
                    icon: const _FacebookIcon(),
                    isLoading: loading,
                    onTap: () => _handleSocialLogin('Facebook'),
                  ).animate().fadeIn(delay: 100.ms).slideX(begin: 0.1),
                  const SizedBox(height: 14),
                  _SocialButton(
                    label: 'Twitter',
                    color: const Color(0xFF1DA1F2),
                    icon: const _TwitterIcon(),
                    isLoading: loading,
                    onTap: () => _handleSocialLogin('Twitter'),
                  ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1),
                  const SizedBox(height: 14),
                  _SocialButton(
                    label: 'Google',
                    color: const Color(0xFFDB4437),
                    icon: const _GoogleIcon(),
                    isLoading: loading,
                    onTap: () => _handleSocialLogin('Google'),
                  ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
                  const Spacer(flex: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: TextStyle(
                          color: colorScheme.onSurface.withValues(alpha: 0.55),
                          fontSize: 13,
                        ),
                      ),
                      SamsungInteractive(
                        onTap: () => Navigator.pushNamed(context, '/login'),
                        child: Text(
                          'Signin',
                          style: TextStyle(
                            color: colorScheme.onSurface,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),
                  const SizedBox(height: 20),
                  SamsungButton(
                    onTap: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    label: 'Create an Account',
                  ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
                  const SizedBox(height: 32),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Color color;
  final Widget icon;
  final VoidCallback onTap;
  final bool isLoading;

  const _SocialButton({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SamsungInteractive(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: isLoading 
          ? const Center(child: SizedBox(height: 22, width: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)))
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 10),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
      ),
    );
  }
}

class _FacebookIcon extends StatelessWidget {
  const _FacebookIcon();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'f',
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w800,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}

class _TwitterIcon extends StatelessWidget {
  const _TwitterIcon();
  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.flutter_dash, color: Colors.white, size: 18);
  }
}

class _GoogleIcon extends StatelessWidget {
  const _GoogleIcon();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'G',
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
