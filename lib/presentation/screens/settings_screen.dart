import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:laza_app/presentation/theme/app_theme.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';
import 'package:laza_app/providers/language_provider.dart';
import 'package:laza_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _salesNotifications = true;
  bool _newArrivals = true;
  bool _orderUpdates = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _salesNotifications = prefs.getBool('sales_notif') ?? true;
      _newArrivals = prefs.getBool('new_notif') ?? true;
      _orderUpdates = prefs.getBool('order_notif') ?? true;
    });
  }

  Future<void> _saveSetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final languageCode = context.watch<LanguageProvider>().languageCode;

    String translate(String key) {
      return AppLocalizations.translate(key, languageCode);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(translate('settings'), style: const TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionHeader('Notifications'),
          _buildToggleTile(
            Icons.percent_outlined,
            'Sales & Promotions',
            _salesNotifications,
            (v) {
              setState(() => _salesNotifications = v);
              _saveSetting('sales_notif', v);
            },
          ),
          _buildToggleTile(
            Icons.new_releases_outlined,
            'New Arrivals',
            _newArrivals,
            (v) {
              setState(() => _newArrivals = v);
              _saveSetting('new_notif', v);
            },
          ),
          _buildToggleTile(
            Icons.local_shipping_outlined,
            'Order Updates',
            _orderUpdates,
            (v) {
              setState(() => _orderUpdates = v);
              _saveSetting('order_notif', v);
            },
          ),
          const SizedBox(height: 32),
          _buildSectionHeader('Account & Security'),
          _buildSettingsTile(
            context,
            Icons.lock_outline,
            translate('security'),
            onTap: () => Navigator.pushNamed(context, '/password'),
          ),
          _buildSettingsTile(
            context,
            Icons.language,
            translate('language'),
            trailing: Text(
              AppLocalizations.getLanguageName(languageCode),
              style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
            ),
            onTap: () => _showLanguageDialog(context),
          ),
          const SizedBox(height: 32),
          _buildSectionHeader('Appearance'),
          _buildThemeToggle(context),
          const SizedBox(height: 32),
          _buildSectionHeader('Support'),
          _buildSettingsTile(
            context,
            Icons.description_outlined,
            'Terms and Conditions',
            onTap: () => _showTextDialog(context, 'Terms and Conditions', 'By using Laza, you agree to our policies...'),
          ),
          _buildSettingsTile(
            context,
            Icons.privacy_tip_outlined,
            'Privacy Policy',
            onTap: () => _showTextDialog(context, 'Privacy Policy', 'We value your privacy. Your data is encrypted...'),
          ),
          _buildSettingsTile(
            context,
            Icons.info_outline,
            translate('about'),
            onTap: () => _showAboutDialog(context),
          ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              'Version 1.0.0 (2026)',
              style: TextStyle(color: AppColors.grey.withValues(alpha: 0.5), fontSize: 12),
            ),
          ),
        ],
      ).animate().fadeIn().slideY(begin: 0.05),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
          color: AppColors.grey,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    IconData icon,
    String title, {
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return SamsungInteractive(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            trailing ?? const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile(IconData icon, String title, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeTrackColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final theme = Theme.of(context);
    return _buildToggleTile(
      Icons.brightness_6_outlined,
      'Dark Mode',
      theme.brightness == Brightness.dark,
      (v) {
        AppTheme.toggleTheme(v);
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final languageProvider = context.read<LanguageProvider>();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('Select Language', style: TextStyle(fontWeight: FontWeight.w800)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: LanguageProvider.supportedLanguages.length,
            itemBuilder: (context, index) {
              final lang = LanguageProvider.supportedLanguages[index];
              final isSelected = languageProvider.languageCode == lang['code'];
              
              return ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                title: Text(lang['name']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                onTap: () {
                  languageProvider.changeLanguage(lang['code']!);
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Laza Store',
      applicationVersion: '1.0.0',
      applicationIcon: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset('assets/image/nike6.png', width: 50),
      ),
      children: [
        const Text('Laza is a modern e-commerce platform built with 2026 Samsung One UI standards.'),
      ],
    );
  }

  void _showTextDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
