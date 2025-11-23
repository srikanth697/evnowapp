import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../widgets/primary_gradient_button.dart';
import 'trip_planner_results_screen.dart';

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();

  void _onPlanRoute() {
    if (_startController.text.trim().isEmpty ||
        _destinationController.text.trim().isEmpty) {
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TripPlannerResultsScreen(
          startingPoint: _startController.text.trim(),
          destination: _destinationController.text.trim(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _startController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              _TripInputField(
                controller: _startController,
                hintText: 'Enter starting location',
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 20),
              Text(
                'Destination',
                style: AppTypography.body,
              ),
              const SizedBox(height: 8),
              _TripInputField(
                controller: _destinationController,
                hintText: 'Enter destination',
                icon: Icons.near_me_outlined,
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Plan Route',
                onPressed: _onPlanRoute,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TripInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;

  const _TripInputField({
    required this.controller,
    required this.hintText,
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
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTypography.body,
                border: InputBorder.none,
              ),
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

// Trip summary and stop cards have been moved to TripPlannerResultsScreen.
