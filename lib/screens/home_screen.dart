import 'package:flutter/material.dart';

import '../app_config.dart';
import '../data/surah_data.dart';
import '../services/preferences_service.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'player_screen.dart';
import 'surah_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _startListening(BuildContext context) {
    final lastNumber = PreferencesService.instance.getLastSurah();
    final surah = surahList.firstWhere(
      (s) => s.number == (lastNumber ?? 1),
      orElse: () => surahList.first,
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlayerScreen(surah: surah)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'À propos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 12),
                      // Emplacement du logo : remplace assets/images/logo.png
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.lightBlue.withOpacity(0.15) : AppColors.paleBlue,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? AppColors.lightBlue : AppColors.primaryBlue,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              Icons.menu_book_rounded,
                              size: 64,
                              color: isDark ? AppColors.lightBlue : AppColors.primaryBlue,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        AppConfig.appName,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppConfig.tagline,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 48),
                      ElevatedButton.icon(
                        onPressed: () => _startListening(context),
                        icon: const Icon(Icons.play_arrow_rounded, size: 26),
                        label: const Text("Commencer l'écoute"),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          side: BorderSide(
                            color: isDark ? AppColors.lightBlue : AppColors.primaryBlue,
                            width: 1.5,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SurahListScreen()),
                          );
                        },
                        icon: Icon(Icons.list_rounded, color: isDark ? AppColors.lightBlue : AppColors.primaryBlue),
                        label: Text(
                          'Liste des sourates',
                          style: TextStyle(color: isDark ? AppColors.lightBlue : AppColors.primaryBlue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
