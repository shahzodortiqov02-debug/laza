import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_image.dart';
import '../theme/app_theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(AppImages.person),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Mrh Raju',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Text(
                              'Verified Profile',
                              style: TextStyle(color: AppColors.grey, fontSize: 12),
                            ),
                            const SizedBox(width: 5),
                            const Icon(Icons.check_circle, color: Colors.green, size: 14),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      '3 Orders',
                      style: TextStyle(fontSize: 11, color: AppColors.grey),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  _buildDrawerItem(
                    context,
                    Icons.wb_sunny_outlined,
                    'Dark Mode',
                    trailing: Switch.adaptive(
                      value: theme.brightness == Brightness.dark,
                      onChanged: (v) {
                        AppTheme.toggleTheme(v);
                      },
                    ),
                  ),
                  _buildDrawerItem(context, Icons.info_outline, 'Account Information'),
                  _buildDrawerItem(context, Icons.lock_outline, 'Password'),
                  _buildDrawerItem(context, Icons.shopping_bag_outlined, 'Order'),
                  _buildDrawerItem(context, Icons.credit_card_outlined, 'My Cards'),
                  _buildDrawerItem(context, Icons.favorite_border, 'Wishlist'),
                  _buildDrawerItem(context, Icons.settings_outlined, 'Settings'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: InkWell(
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                child: const Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 15),
                    Text(
                      'Logout',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, {Widget? trailing}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.onSurface),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: trailing,
      onTap: trailing == null ? () {} : null,
    );
  }
}
