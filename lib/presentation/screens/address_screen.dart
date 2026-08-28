import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  bool _saveAddress = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Manzil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(context, 'Name', 'Enter your full name'),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildTextField(context, 'Country', 'Enter country')),
                const SizedBox(width: 15),
                Expanded(child: _buildTextField(context, 'City', 'Enter city')),
              ],
            ),
            const SizedBox(height: 20),
            _buildTextField(context, 'Phone Number', 'Enter phone number'),
            const SizedBox(height: 20),
            _buildTextField(context, 'Address', 'Enter your address'),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Save as primary address', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Switch.adaptive(
                  value: _saveAddress,
                  activeTrackColor: Colors.green,
                  onChanged: (v) => setState(() => _saveAddress = v),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/payment'),
          child: const Text('Save Address'),
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String label, String hint) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.3)),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}
