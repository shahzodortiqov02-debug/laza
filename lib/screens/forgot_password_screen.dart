import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
                  children: [
                    const SizedBox(height: 20),
                    Text('Forgot Password', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 40),
                    // Illustration placeholder (Cloud with lock)
                    const Icon(Icons.cloud_queue, size: 150, color: Color(0xFF9775FA)),
                    const SizedBox(height: 50),
                    _buildTextField(context, 'Email Address', 'bill.sanders@example.com'),
                    const SizedBox(height: 100),
                    Text(
                      'Please write your email to receive a confirmation code to set a new password.',
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/verification'),
                child: const Text('Confirm Mail'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String label, String hint) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 12)),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: colorScheme.surfaceContainerHighest)),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: colorScheme.primary)),
          ),
        ),
      ],
    );
  }
}
