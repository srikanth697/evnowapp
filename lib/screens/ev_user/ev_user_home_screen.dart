import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../widgets/station_card.dart';
import '../../utils/app_routes.dart';
import '../trip/trip_planner_screen.dart';
import '../wallet/wallet_screen.dart';

class EvHomeScreen extends StatefulWidget {
  const EvHomeScreen({super.key});

  @override
  State<EvHomeScreen> createState() => _EvHomeScreenState();
}

class _EvHomeScreenState extends State<EvHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: AppColors.surfaceCard,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Search stations...',
                            style: AppTypography.body,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.tune,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.notifications_none,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _FilterChip(label: 'All', isActive: true),
                      _FilterChip(label: 'Available'),
                      _FilterChip(label: 'Fast'),
                      _FilterChip(label: 'Nearby'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nearby Stations',
                    style: AppTypography.h2.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: StationCard(
                      name: 'PowerCharge Station',
                      distanceAndPrice: '1.2 km • ₹12/kWh',
                      rating: 4.6,
                      availabilityLabel: '2/4',
                      availabilityColor: Colors.black.withOpacity(0.25),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.stationDetails,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceDark,
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TripPlannerScreen(),
                ),
              );
            } else if (index == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WalletScreen(),
                ),
              );
            }
          },
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.neonGreen,
          unselectedItemColor: AppColors.textSecondary,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.ev_station),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.route),
              label: 'Trip',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'Wallet',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _FilterChip({
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isActive ? AppColors.neonGreen : Colors.transparent,
        border: Border.all(
          color: isActive ? AppColors.neonGreen : AppColors.borderDefault,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.body.copyWith(
          color: isActive ? Colors.black : AppColors.textSecondary,
        ),
      ),
    );
  }
}

// Station card is now provided by shared StationCard widget in lib/widgets/station_card.dart.
