import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import './screens/splash_screen.dart';
import 'theme_notifier.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'E-Library',

          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: Color(0xFF1A237E),
            appBarTheme: AppBarTheme(backgroundColor: Color(0xFF1A237E)),
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: Color(0xFF121212),
            scaffoldBackgroundColor: Color(0xFF121212),
          ),

          themeMode: currentMode,

          home: SplashScreen(),
        );
      },
    );
  }
}
