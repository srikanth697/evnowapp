import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/app_routes.dart';
import '../../widgets/primary_gradient_button.dart';

class StationPaymentScreen extends StatefulWidget {
  const StationPaymentScreen({super.key});

  @override
  State<StationPaymentScreen> createState() => _StationPaymentScreenState();
}

class _StationPaymentScreenState extends State<StationPaymentScreen> {
  int _selectedChargerIndex = 0;
  TimeOfDay _selectedTime = const TimeOfDay(hour: 13, minute: 0);
  int _selectedDurationHours = 3;

  Future<void> _pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (result != null) {
      setState(() {
        _selectedTime = result;
      });
    }
  }

  Future<void> _pickDuration() async {
    final options = [1, 2, 3, 4, 5];
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: options.length,
          separatorBuilder: (_, __) => const Divider(height: 1, color: AppColors.borderDefault),
          itemBuilder: (context, index) {
            final value = options[index];
            final isSelected = value == _selectedDurationHours;
            return ListTile(
              title: Text(
                '$value Hour${value > 1 ? 's' : ''}',
                style: AppTypography.body.copyWith(
                  color: isSelected ? AppColors.neonGreen : AppColors.textPrimary,
                ),
              ),
              onTap: () {
                setState(() => _selectedDurationHours = value);
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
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
          'Station Details',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  height: 160,
                  color: AppColors.surfaceDark,
                ),
              ),
              const SizedBox(height: 20),
              _ChargerOptionCard(
                isSelected: _selectedChargerIndex == 0,
                title: 'CCS (Combined Charging System)',
                power: '50kW',
                price: '₹12/hr',
                onTap: () {
                  setState(() => _selectedChargerIndex = 0);
                },
              ),
              const SizedBox(height: 12),
              _ChargerOptionCard(
                isSelected: _selectedChargerIndex == 1,
                title: 'CHAdeMO',
                power: '50kW',
                price: '₹12/hr',
                onTap: () {
                  setState(() => _selectedChargerIndex = 1);
                },
              ),
              const SizedBox(height: 12),
              _ChargerOptionCard(
                isSelected: _selectedChargerIndex == 2,
                title: 'Type 2 (AC)',
                power: '22kW',
                price: '₹8/hr',
                onTap: () {
                  setState(() => _selectedChargerIndex = 2);
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Select Time',
                style: AppTypography.h2.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 8),
              _SelectionField(
                label: _selectedTime.format(context),
                icon: Icons.access_time,
                onTap: _pickTime,
              ),
              const SizedBox(height: 20),
              Text(
                'Duration (Hours)',
                style: AppTypography.h2.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 8),
              _SelectionField(
                label: '${_selectedDurationHours} Hour${_selectedDurationHours > 1 ? 's' : ''}',
                icon: Icons.keyboard_arrow_down_rounded,
                onTap: _pickDuration,
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Proceed to Payment',
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.stationPaymentSuccess);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChargerOptionCard extends StatelessWidget {
  final bool isSelected;
  final String title;
  final String power;
  final String price;
  final VoidCallback onTap;

  const _ChargerOptionCard({
    required this.isSelected,
    required this.title,
    required this.power,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.surfaceCard,
          border: Border.all(
            color: isSelected ? AppColors.neonGreen : AppColors.borderDefault,
            width: 1.2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black.withOpacity(0.25),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  color: AppColors.neonGreen,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.h2.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      power,
                      style: AppTypography.body,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                price,
                style: AppTypography.h2.copyWith(
                  fontSize: 15,
                  color: AppColors.neonGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectionField extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SelectionField({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.surfaceCard,
          border: Border.all(
            color: AppColors.borderDefault,
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: AppTypography.body,
            ),
            const Spacer(),
            Icon(
              icon,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class StationPaymentSuccessScreen extends StatelessWidget {
  const StationPaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: AppColors.surfaceCard,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withOpacity(0.2),
                          ),
                          child: const Icon(
                            Icons.check_circle,
                            color: AppColors.neonGreen,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Payment Successful!',
                          style: AppTypography.h1,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your charging slot has been booked',
                          style: AppTypography.body,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: AppColors.surfaceDark,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Green Energy Hub',
                                style: AppTypography.h2.copyWith(fontSize: 16),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '2.5 km away • 8 mins',
                                style: AppTypography.body,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        PrimaryGradientButton(
                          label: 'Start Navigation',
                          onPressed: () {},
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.popUntil(
                                context,
                                ModalRoute.withName(AppRoutes.evHome),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.borderDefault),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              'Back to Home',
                              style: AppTypography.body,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
