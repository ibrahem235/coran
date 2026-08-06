import 'package:flutter/material.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';

import 'app_config.dart';
import 'services/audio_player_service.dart';
import 'services/preferences_service.dart';
import 'services/theme_controller.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Prépare la lecture en arrière-plan / écran verrouillé.
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.corantchad.audio',
    androidNotificationChannelName: 'Coran Tchad - Lecture',
    androidNotificationOngoing: true,
  );

  await PreferencesService.instance.init();

  runApp(const CoranTchadApp());
}


class CoranTchadApp extends StatelessWidget {
  const CoranTchadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AudioPlayerService.instance),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, _) {
          return MaterialApp(
            title: AppConfig.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
