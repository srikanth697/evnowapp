import 'package:flutter/material.dart';

import '../../utils/app_routes.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();

  int _currentPage = 0;

  int get currentPage => _currentPage;

  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void onNext(BuildContext context) {
    if (_currentPage < 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.evUserLogin);
    }
  }

  void disposeController() {
    pageController.dispose();
  }
}
