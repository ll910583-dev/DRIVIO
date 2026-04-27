import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDataSource {
  const OnboardingLocalDataSource();

  static const String onboardingSeenKey = 'onboardingSeen';

  Future<bool> isOnboardingSeen() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(onboardingSeenKey) ?? false;
  }

  Future<void> setOnboardingSeen() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(onboardingSeenKey, true);
  }
}
