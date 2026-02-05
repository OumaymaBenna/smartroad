import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/smartroad_intro_animation.dart';
import 'pages/citizen_home_page.dart';
import 'services/onboarding_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const SmartRoadApp());
}

class SmartRoadApp extends StatefulWidget {
  const SmartRoadApp({super.key});

  @override
  State<SmartRoadApp> createState() => _SmartRoadAppState();
}

class _SmartRoadAppState extends State<SmartRoadApp> {
  Widget _initialScreen = const SmartRoadIntroAnimation();

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final isCompleted = await OnboardingService.isOnboardingCompleted();
    if (mounted) {
      setState(() {
        // Si l'onboarding est déjà complété, aller directement à la page d'accueil
        // Sinon, afficher l'animation d'introduction qui mène au login
        _initialScreen = isCompleted
            ? const CitizenHomePage()
            : const SmartRoadIntroAnimation();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartRoad',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      home: _initialScreen,
    );
  }
}
