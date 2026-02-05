import 'package:shared_preferences/shared_preferences.dart';

class OnboardingService {
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  static const String _keyMapsPermissionAsked = 'maps_permission_asked';

  /// Vérifie si l'onboarding a été complété
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  /// Marque l'onboarding comme complété
  static Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingCompleted, true);
  }

  /// Vérifie si la permission Maps a déjà été demandée
  static Future<bool> hasMapsPermissionBeenAsked() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyMapsPermissionAsked) ?? false;
  }

  /// Marque que la permission Maps a été demandée
  static Future<void> setMapsPermissionAsked() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyMapsPermissionAsked, true);
  }
}
