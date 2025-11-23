import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../widgets/primary_gradient_button.dart';

class TripPlannerResultsScreen extends StatelessWidget {
  final String startingPoint;
  final String destination;

  const TripPlannerResultsScreen({
    super.key,
    required this.startingPoint,
    required this.destination,
  });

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
          'Trip Planner',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Starting Point',
                style: AppTypography.body,
              ),
              const SizedBox(height: 8),
              _ReadOnlyTripField(
                text: startingPoint,
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 20),
              Text(
                'Destination',
                style: AppTypography.body,
              ),
              const SizedBox(height: 8),
              _ReadOnlyTripField(
                text: destination,
                icon: Icons.near_me_outlined,
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Plan Route',
                onPressed: () {},
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: AppColors.surfaceCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: size.height * 0.18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: AppColors.surfaceDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _SummaryStat(
                          label: 'Total Distance',
                          value: '245 km',
                        ),
                        _SummaryStat(
                          label: 'Est. Time',
                          value: '3h 20min',
                        ),
                        _SummaryStat(
                          label: 'Stops',
                          value: '3',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Suggested Charging Stops',
                style: AppTypography.h2.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 12),
              const _TripStopCard(
                stopNumber: 1,
                title: 'Green Energy Hub',
                distanceLabel: '45 km • 35 min',
                availabilityLabel: '4 available',
              ),
              const SizedBox(height: 10),
              const _TripStopCard(
                stopNumber: 2,
                title: 'Highway Charge Point',
                distanceLabel: '120 km • 1h 30min',
                availabilityLabel: '6 available',
              ),
              const SizedBox(height: 10),
              const _TripStopCard(
                stopNumber: 3,
                title: 'City Center Station',
                distanceLabel: '180 km • 2h 15min',
                availabilityLabel: '3 available',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReadOnlyTripField extends StatelessWidget {
  final String text;
  final IconData icon;

  const _ReadOnlyTripField({
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.borderGlow.withOpacity(0.5),
          width: 1.2,
        ),
        color: AppColors.surfaceCard,
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(
            icon,
            color: AppColors.neonGreen,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTypography.body.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryStat({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.body,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.h2.copyWith(fontSize: 16),
        ),
      ],
    );
  }
}

class _TripStopCard extends StatelessWidget {
  final int stopNumber;
  final String title;
  final String distanceLabel;
  final String availabilityLabel;

  const _TripStopCard({
    required this.stopNumber,
    required this.title,
    required this.distanceLabel,
    required this.availabilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.surfaceCard,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.black.withOpacity(0.25),
            ),
            child: const Icon(
              Icons.bolt_rounded,
              color: AppColors.neonGreen,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stop $stopNumber: $title',
                  style: AppTypography.h2.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  distanceLabel,
                  style: AppTypography.body,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.black.withOpacity(0.25),
            ),
            child: Text(
              availabilityLabel,
              style: AppTypography.body,
            ),
          ),
        ],
      ),
    );
  }
}
