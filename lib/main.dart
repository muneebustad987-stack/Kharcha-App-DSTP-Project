import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/constants/app_dark_theme.dart';
import 'package:my_kharcha/constants/theme_controller.dart';
import 'package:my_kharcha/veiws/Splash_screen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadTheme(); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Kharcha App',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F7B4F),
            ),
            scaffoldBackgroundColor: context.colors.appBg,
            extensions: [AppColorsExt.light],
          ),
          darkTheme: AppDarkTheme.theme,
          themeMode: mode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
