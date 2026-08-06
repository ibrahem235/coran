import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_config.dart';
import '../services/theme_controller.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeController = context.watch<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Column(
              children: [
                Icon(Icons.menu_book_rounded, size: 60, color: isDark ? AppColors.lightBlue : AppColors.primaryBlue),
                const SizedBox(height: 12),
                Text(
                  AppConfig.appName,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Version 1.0.0'),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Card(
            child: SwitchListTile(
              title: const Text('Mode sombre'),
              subtitle: const Text('Adapter l\'affichage pour la nuit'),
              secondary: const Icon(Icons.dark_mode_outlined),
              value: themeController.isDark,
              onChanged: (value) => themeController.toggle(value),
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Coran Tchad vous permet d\'écouter la récitation complète du '
                'Saint Coran par un réciteur tchadien, y compris sans connexion '
                'Internet. Application conçue pour être simple et accessible à tous.',
                style: TextStyle(height: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Réciteur', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(AppConfig.reciterName),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
