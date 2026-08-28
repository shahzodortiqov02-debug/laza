import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/theme/app_image.dart';
import 'package:laza_app/presentation/theme/app_theme.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import 'package:laza_app/presentation/controllers/navigation_controller.dart';
import '../../domain/entities/user_entity.dart';
import '../../providers/language_provider.dart';
import '../../l10n/app_localizations.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final languageCode = context.watch<LanguageProvider>().languageCode;

    String translate(String key) {
      return AppLocalizations.translate(key, languageCode);
    }

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          children: [
            ValueListenableBuilder<UserEntity?>(
              valueListenable: AuthController.instance.user,
              builder: (context, user, child) {
                return Padding(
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
                          backgroundImage: AssetImage(user?.profileImage ?? AppImages.person),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ?? 'Guest User',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    'Verified Profile',
                                    style: TextStyle(color: AppColors.grey, fontSize: 12),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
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
                        child: Text(
                          '${user?.orderCount ?? 0} Orders',
                          style: const TextStyle(fontSize: 11, color: AppColors.grey),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  _buildDrawerItem(
                    context,
                    Icons.wb_sunny_outlined,
                    translate('dark_mode'),
                    trailing: Switch.adaptive(
                      value: theme.brightness == Brightness.dark,
                      onChanged: (v) {
                        AppTheme.toggleTheme(v);
                      },
                    ),
                  ),
                  _buildDrawerItem(context, Icons.info_outline, translate('account_info'), onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/account-info');
                  }),
                  _buildDrawerItem(context, Icons.lock_outline, translate('password'), onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/password');
                  }),
                  _buildDrawerItem(context, Icons.shopping_bag_outlined, translate('order'), onTap: () {
                    Navigator.pop(context);
                    NavigationController.instance.setSelectedIndex(3); // Wallet/Order tab
                  }),
                  _buildDrawerItem(context, Icons.credit_card_outlined, translate('my_cards'), onTap: () {
                    Navigator.pop(context);
                    NavigationController.instance.setSelectedIndex(3); // Wallet tab
                  }),
                  _buildDrawerItem(context, Icons.favorite_border, translate('wishlist'), onTap: () {
                    Navigator.pop(context);
                    NavigationController.instance.setSelectedIndex(1); // Wishlist tab
                  }),
                  _buildDrawerItem(context, Icons.settings_outlined, translate('settings'), onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/settings');
                  }),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: InkWell(
                onTap: () {
                  AuthController.instance.logout();
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: Row(
                  children: [
                    const Icon(Icons.logout, color: Colors.red),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        translate('logout'),
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                      ),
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

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, {Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.onSurface),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
