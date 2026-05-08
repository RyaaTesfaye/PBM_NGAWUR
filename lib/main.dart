import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitQuest',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent, brightness: Brightness.dark),
      ),
      home: const _AppEntry(),
    );
  }
}

class _AppEntry extends StatefulWidget {
  const _AppEntry();
  @override
  State<_AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<_AppEntry> {
  // 0 = splash, 1 = login, 2 = app
  int _stage = 0;

  void _onSplashDone() => setState(() => _stage = 1);
  void _onLoginSuccess() => setState(() => _stage = 2);
  void _onLogout() => setState(() => _stage = 1);

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case 0:
        return SplashScreen(onFinished: _onSplashDone);
      case 1:
        return LoginScreen(onLoginSuccess: _onLoginSuccess);
      default:
        return AppShell(key: appShellKey, onLogout: _onLogout);
    }
  }
}
