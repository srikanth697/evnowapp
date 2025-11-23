import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../widgets/role_selection_card.dart';
import '../../utils/app_routes.dart';

class UserTypeScreen extends StatelessWidget {
  const UserTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topSpacing = size.height * 0.18;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: topSpacing),
              Text(
                'Welcome to EVNow',
                textAlign: TextAlign.center,
                style: AppTypography.h1,
              ),
              const SizedBox(height: 8),
              Text(
                'Select your role to continue',
                textAlign: TextAlign.center,
                style: AppTypography.body,
              ),
              const SizedBox(height: 48),
              RoleSelectionCard(
                borderColor: AppColors.neonGreen,
                backgroundColor: const Color(0xFF041C16),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF00F58C),
                    Color(0xFF00B86B),
                  ],
                ),
                iconBackgroundColor: const Color(0xFF07C46F),
                leadingIcon: const Icon(
                  Icons.bolt_rounded,
                  color: Colors.white,
                  size: 28,
                ),
                title: 'EV User',
                subtitle: 'Find & charge your vehicle',
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.evOnboarding);
                },
              ),
              const SizedBox(height: 22),
              RoleSelectionCard(
                borderColor: AppColors.neonBlue,
                backgroundColor: const Color(0xFF031C2F),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF04253D),
                    Color(0xFF021726),
                  ],
                ),
                iconBackgroundColor: const Color(0xFF04253D),
                leadingIcon: const Icon(
                  Icons.local_gas_station_rounded,
                  color: AppColors.neonBlue,
                  size: 28,
                ),
                title: 'Station Owner',
                subtitle: 'Manage your charging stations',
                onTap: () {
                  // TODO: navigate to owner flow
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
