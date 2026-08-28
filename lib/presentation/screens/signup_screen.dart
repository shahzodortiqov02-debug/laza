import 'package:flutter/material.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _signup() async {
    final success = await AuthController.instance.register(
      _usernameController.text,
      _emailController.text,
      _passwordController.text,
    );

    if (success) {
      if (mounted) Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration failed.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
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
                    const SizedBox(height: 20),
                    Text(
                      'Sign Up',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 40),
                    _buildFieldLabel(context, 'Username'),
                    const SizedBox(height: 8),
                    _buildTextField(
                      context: context,
                      controller: _usernameController,
                      hint: 'Enter username',
                    ),
                    const SizedBox(height: 28),
                    _buildFieldLabel(context, 'Password'),
                    const SizedBox(height: 8),
                    _buildTextField(
                      context: context,
                      controller: _passwordController,
                      hint: 'Enter password',
                      obscure: _obscurePassword,
                      onToggleObscure: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                    const SizedBox(height: 28),
                    _buildFieldLabel(context, 'Email Address'),
                    const SizedBox(height: 8),
                    _buildTextField(
                      context: context,
                      controller: _emailController,
                      hint: 'Enter email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? ", style: TextStyle(color: Colors.grey)),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/login'),
                          child: const Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ValueListenableBuilder<bool>(
                valueListenable: AuthController.instance.loading,
                builder: (context, loading, child) {
                  return SamsungButton(
                    onTap: _signup,
                    isLoading: loading,
                    label: 'Sign Up',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    return Text(
      label,
      style: TextStyle(
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        fontSize: 12,
      ),
    );
  }

  Widget _buildTextField({
    required BuildContext context,
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    VoidCallback? onToggleObscure,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colorScheme.surfaceContainerHighest, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              keyboardType: keyboardType,
              style: TextStyle(color: colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.3)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.only(bottom: 10),
              ),
            ),
          ),
          if (onToggleObscure != null)
            IconButton(
              onPressed: onToggleObscure,
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
              color: colorScheme.onSurface.withValues(alpha: 0.4),
                size: 18,
              ),
            ),
        ],
      ),
    );
  }
}
