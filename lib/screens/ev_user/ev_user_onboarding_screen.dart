import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/app_routes.dart';
import '../../widgets/primary_gradient_button.dart';

class EvUserOnboardingScreen extends StatefulWidget {
  const EvUserOnboardingScreen({super.key});

  @override
  State<EvUserOnboardingScreen> createState() => _EvUserOnboardingScreenState();
}

class _EvUserOnboardingScreenState extends State<EvUserOnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  void _handlePrimaryAction() {
    if (_currentPage == 0) {
      _goToPage(1);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.evCreateAccount);
    }
  }

  void _handleSkip() {
    Navigator.pushReplacementNamed(context, AppRoutes.evLogin);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topSpacing = size.height * 0.16;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                children: const [
                  _EvOnboardingPage(
                    iconData: Icons.place_outlined,
                    title: 'Find & Charge\nAnywhere in Seconds',
                    subtitle:
                        'Locate nearby charging stations with\nreal-time availability across India',
                  ),
                  _EvOnboardingPage(
                    iconData: Icons.credit_card,
                    title: 'Book. Pay. Drive On.',
                    subtitle:
                        'Seamless booking and payment experience.\nGet charged and hit the road instantly',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _OnboardingDots(currentIndex: _currentPage, pageCount: 2),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: PrimaryGradientButton(
                label: _currentPage == 0 ? 'Next' : 'Get Started',
                onPressed: _handlePrimaryAction,
                showArrow: true,
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _handleSkip,
              child: Text(
                'Skip',
                style: AppTypography.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _EvOnboardingPage extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String subtitle;

  const _EvOnboardingPage({
    required this.iconData,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final iconSize = size.width * 0.32;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: size.height * 0.1),
          Center(
            child: Container(
              width: iconSize,
              height: iconSize,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                color: AppColors.surfaceDark,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x6600FF85),
                    blurRadius: 40,
                    offset: Offset(0, 20),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  iconData,
                  color: AppColors.neonGreen,
                  size: iconSize * 0.4,
                ),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.08),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.h1,
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.body,
          ),
        ],
      ),
    );
  }
}

class _OnboardingDots extends StatelessWidget {
  final int currentIndex;
  final int pageCount;

  const _OnboardingDots({
    required this.currentIndex,
    required this.pageCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pageCount, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isActive ? AppColors.neonGreen : AppColors.textSecondary,
          ),
        );
      }),
    );
  }
}

// Note: primary action button now uses shared PrimaryGradientButton widget.
