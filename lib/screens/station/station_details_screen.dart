import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/app_routes.dart';
import '../../widgets/primary_gradient_button.dart';
import '../../utils/map_utils.dart';

class StationDetailsScreen extends StatelessWidget {
  const StationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Station Details',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  height: size.height * 0.22,
                  color: AppColors.surfaceDark,
                  child: const Center(
                    child: Icon(
                      Icons.ev_station,
                      color: AppColors.neonGreen,
                      size: 64,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Green Energy Hub',
                style: AppTypography.h1,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '0.5 km • MG Road, Bengaluru',
                    style: AppTypography.body,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    size: 18,
                    color: AppColors.neonGreen,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '4.8',
                    style: AppTypography.body,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '(120 reviews)',
                    style: AppTypography.body,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Amenities',
                style: AppTypography.h2.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _AmenityChip(label: 'Free WiFi', icon: Icons.wifi),
                  _AmenityChip(label: 'Cafe', icon: Icons.local_cafe_outlined),
                  _AmenityChip(label: 'Parking', icon: Icons.local_parking),
                  _AmenityChip(label: '24/7 Security', icon: Icons.security),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: AppColors.neonGreen,
                      ),
                      child: Center(
                        child: Text(
                          'Map',
                          style: AppTypography.body.copyWith(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: AppColors.surfaceDark,
                      ),
                      child: Center(
                        child: Text(
                          'Book Slot',
                          style: AppTypography.body,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: AppColors.surfaceCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: size.height * 0.18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.surfaceDark,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.place_outlined,
                          color: AppColors.neonGreen,
                          size: 40,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'MG Road, Bengaluru',
                      style: AppTypography.body,
                    ),
                    const SizedBox(height: 12),
                    PrimaryGradientButton(
                      label: 'Get Directions',
                      onPressed: () {
                        MapUtils.openMapRoute(
                          latitude: 12.9716,
                          longitude: 77.5946,
                          label: 'Green+Energy+Hub',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PrimaryGradientButton(
                label: 'Proceed to Payment',
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.stationPayment);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmenityChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _AmenityChip({
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.surfaceCard,
        border: Border.all(
          color: AppColors.borderGlow.withOpacity(0.4),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppColors.neonGreen,
            size: 18,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.body.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
