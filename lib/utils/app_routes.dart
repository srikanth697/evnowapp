import 'package:flutter/material.dart';

import '../screens/splash/splash_screen.dart';
import '../screens/language/language_selection_screen.dart';
import '../screens/user_type/user_type_screen.dart';
import '../screens/ev_user/ev_user_onboarding_screen.dart';
import '../screens/auth/ev_auth_screens.dart';
import '../screens/ev_user/ev_user_home_screen.dart';
import '../screens/station/station_details_screen.dart';
import '../screens/station/station_payment_screens.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String language = '/language';
  static const String userType = '/user-type';
  static const String evOnboarding = '/ev/onboarding';
  static const String evCreateAccount = '/ev/create-account';
  static const String evLogin = '/ev/login';
  static const String evForgotPassword = '/ev/forgot-password';
  static const String evOtp = '/ev/otp';
  static const String evNewPassword = '/ev/new-password';
  static const String evHome = '/ev/home';
  static const String stationDetails = '/station/details';
  static const String stationPayment = '/station/payment';
  static const String stationPaymentSuccess = '/station/payment-success';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case language:
        return MaterialPageRoute(builder: (_) => const LanguageSelectionScreen());
      case userType:
        return MaterialPageRoute(builder: (_) => const UserTypeScreen());
      case evOnboarding:
        return MaterialPageRoute(builder: (_) => const EvUserOnboardingScreen());
      case evCreateAccount:
        return MaterialPageRoute(builder: (_) => const EvCreateAccountScreen());
      case evLogin:
        return MaterialPageRoute(builder: (_) => const EvLoginScreen());
      case evForgotPassword:
        return MaterialPageRoute(builder: (_) => const EvForgotPasswordScreen());
      case evOtp:
        return MaterialPageRoute(builder: (_) => const EvOtpScreen());
      case evNewPassword:
        return MaterialPageRoute(builder: (_) => const EvNewPasswordScreen());
      case evHome:
        return MaterialPageRoute(builder: (_) => const EvHomeScreen());
      case stationDetails:
        return MaterialPageRoute(builder: (_) => const StationDetailsScreen());
      case stationPayment:
        return MaterialPageRoute(builder: (_) => const StationPaymentScreen());
      case stationPaymentSuccess:
        return MaterialPageRoute(
          builder: (_) => const StationPaymentSuccessScreen(),
        );
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
