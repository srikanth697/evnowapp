import 'package:flutter/material.dart';

import '../../utils/app_routes.dart';

class LanguageViewModel extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  void onLanguageSelected(BuildContext context, Locale locale) {
    _locale = locale;
    notifyListeners();
    Navigator.of(context).pushReplacementNamed(AppRoutes.userType);
  }
}
