import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:convertix/provider/settings_provider.dart';
import 'package:convertix/provider/history_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final settingsProvider = Provider.of<SettingsProvider>(context);

    final scaffoldBg = isDark ? const Color(0xFF0F111A) : const Color(0xFFF9F9FB);
    final cardBg = isDark ? const Color(0xFF161925) : Colors.white;
    final primaryTextColor = isDark ? Colors.white : Colors.black87;
    final secondaryTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
            color: primaryTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          children: [
            // Theme Category
            _buildSectionHeader('Appearance', isDark),
            const SizedBox(height: 12),
            Material(
              color: cardBg,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                ),
              ),
              child: SwitchListTile(
                title: Text(
                  'Dark Mode',
                  style: TextStyle(
                    color: primaryTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Switch between dark and light themes',
                  style: TextStyle(color: secondaryTextColor, fontSize: 12),
                ),
                value: settingsProvider.isDarkMode,
                onChanged: (bool value) {
                  settingsProvider.toogleTheme(value);
                },
                secondary: Icon(
                  settingsProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: theme.colorScheme.primary,
                ),
                activeColor: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 32),

            // Data Management
            _buildSectionHeader('Data Management', isDark),
            const SizedBox(height: 12),
            Material(
              color: cardBg,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                ),
              ),
              child: ListTile(
                leading: const Icon(Icons.delete_sweep_outlined, color: Colors.redAccent),
                title: const Text(
                  'Clear History',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Delete all converted file records from the history list',
                  style: TextStyle(color: secondaryTextColor, fontSize: 12),
                ),
                onTap: () => _showClearHistoryDialog(context),
              ),
            ),
            const SizedBox(height: 32),

            // About Category
            _buildSectionHeader('About', isDark),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                ),
              ),
              child: Column(
                children: [
                  _buildAboutRow(
                    context,
                    label: 'App Version',
                    value: '1.0.0',
                    isDark: isDark,
                  ),
                  const Divider(height: 24),
                  _buildAboutRow(
                    context,
                    label: 'Storage Location',
                    value: 'Local Storage Only',
                    isDark: isDark,
                  ),
                  const Divider(height: 24),
                  _buildAboutRow(
                    context,
                    label: 'Conversion Type',
                    value: '100% Offline & Private',
                    isDark: isDark,
                  ),
                  const Divider(height: 24),
                  _buildAboutRow(
                    context,
                    label: 'Privacy Policy',
                    value: 'View Policy',
                    isDark: isDark,
                    onTap: () => _launchPrivacyPolicy(context),
                  ),
                  const Divider(height: 24),
                  _buildAboutRow(
                    context,
                    label: 'Terms of Service',
                    value: 'View Terms',
                    isDark: isDark,
                    onTap: () => _launchTermsOfService(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white70 : Colors.black54,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildAboutRow(
    BuildContext context, {
    required String label,
    required String value,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    final primaryTextColor = isDark ? Colors.white : Colors.black87;
    final secondaryTextColor = isDark ? Colors.white60 : Colors.black54;

    final content = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: secondaryTextColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: TextStyle(
                color: onTap != null ? Theme.of(context).colorScheme.primary : primaryTextColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.open_in_new,
                size: 14,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ],
        ),
      ],
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: content,
        ),
      );
    }
    return content;
  }

  Future<void> _launchPrivacyPolicy(BuildContext context) async {
    final Uri url = Uri.parse('https://bytevoratech.vercel.app/convertix/privacy-policy');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open the privacy policy link.'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening link: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  Future<void> _launchTermsOfService(BuildContext context) async {
    final Uri url = Uri.parse('https://bytevoratech.vercel.app/convertix/terms-of-service');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open the terms of service link.'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening link: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _showClearHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Clear History'),
          content: const Text(
            'Are you sure you want to delete all conversion history? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<HistoryProvider>().clearAllHistory();
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Conversion history cleared successfully'),
                    backgroundColor: Colors.redAccent,
                  ),
                );
              },
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );
  }
}
