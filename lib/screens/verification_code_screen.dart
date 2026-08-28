import 'package:flutter/material.dart';

class VerificationCodeScreen extends StatelessWidget {
  const VerificationCodeScreen({super.key});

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
                    Text('Verification Code', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 40),
                    const Icon(Icons.cloud_queue, size: 150, color: Color(0xFF9775FA)),
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildCodeField(context, '7'),
                        _buildCodeField(context, '4'),
                        _buildCodeField(context, '2'),
                        _buildCodeField(context, '3'),
                      ],
                    ),
                    const SizedBox(height: 60),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: theme.textTheme.bodySmall,
                        children: const [
                          TextSpan(text: '00:20', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: ' resend confirmation code.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/new-password'),
                child: const Text('Confirm Code'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeField(BuildContext context, String value) {
    return Container(
      width: 65,
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.surfaceContainerHighest),
      ),
      child: Center(
        child: Text(
          value,
          style:  TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
