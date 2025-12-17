import 'package:flutter/material.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/paywall/presentation/paywall_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../storage/subscription_storage.dart';

class AppRouter {
  static const onboarding = '/onboarding';
  static const paywall = '/paywall';
  static const home = '/home';

  static String get initialRoute {
    return SubscriptionStorage.isSubscribed ? home : onboarding;
  }

  static final routes = <String, WidgetBuilder>{
    onboarding: (_) => const OnboardingScreen(),
    paywall: (_) => const PaywallScreen(),
    home: (_) => const HomeScreen(),
  };
}
