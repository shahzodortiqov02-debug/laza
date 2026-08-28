import 'package:flutter/material.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import '../../domain/entities/user_entity.dart';

class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Information'),
        centerTitle: true,
      ),
      body: ValueListenableBuilder<UserEntity?>(
        valueListenable: AuthController.instance.user,
        builder: (context, user, child) {
          if (user == null) return const Center(child: Text('Not logged in'));
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/image/person.png'),
                ),
                const SizedBox(height: 20),
                _buildInfoTile('Full Name', user.name),
                _buildInfoTile('Email', user.email),
                _buildInfoTile('Phone', '+1 234 567 890'), // Placeholder
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.grey, fontSize: 13)),
          const SizedBox(height: 5),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}
