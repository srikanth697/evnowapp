import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';

class EvWalletScreen extends StatelessWidget {
  const EvWalletScreen({super.key});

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
          'Wallet',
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
              _WalletBalanceCard(size: size),
              const SizedBox(height: 16),
              Row(
                children: const [
                  Expanded(
                    child: _WalletActionCard(
                      icon: Icons.card_giftcard,
                      label: 'Rewards',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _WalletActionCard(
                      icon: Icons.group_add_outlined,
                      label: 'Invite Friend',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Recent Transactions',
                style: AppTypography.h2.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 12),
              const _TransactionItem(
                title: 'Charging at Green Energy Hub',
                subtitle: '2 hours ago',
                amountText: '-₹180',
                isCredit: false,
              ),
              const SizedBox(height: 10),
              const _TransactionItem(
                title: 'Wallet Top-up',
                subtitle: 'Yesterday',
                amountText: '+₹500',
                isCredit: true,
              ),
              const SizedBox(height: 10),
              const _TransactionItem(
                title: 'Referral Bonus',
                subtitle: '2 days ago',
                amountText: '+₹50',
                isCredit: true,
              ),
              const SizedBox(height: 10),
              const _TransactionItem(
                title: 'Charging at PowerCharge',
                subtitle: '3 days ago',
                amountText: '-₹120',
                isCredit: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  final Size size;

  const _WalletBalanceCard({
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00F58C),
            Color(0xFF00B4FF),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white.withOpacity(0.08),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Available Balance',
                style: AppTypography.body.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.02),
          Text(
            '₹820',
            style: AppTypography.h1.copyWith(
              fontSize: 32,
            ),
          ),
          SizedBox(height: size.height * 0.02),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white,
              ),
              child: Text(
                'Add Funds',
                style: AppTypography.body.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WalletActionCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _WalletActionCard({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.surfaceCard,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.black.withOpacity(0.25),
            ),
            child: Icon(
              icon,
              color: AppColors.neonGreen,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: AppTypography.body.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amountText;
  final bool isCredit;

  const _TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.isCredit,
  });

  @override
  Widget build(BuildContext context) {
    final Color accentColor =
        isCredit ? AppColors.neonGreen : const Color(0xFFFF3B4C);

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
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withOpacity(0.3),
            ),
            child: Icon(
              isCredit ? Icons.south_west : Icons.north_east,
              color: accentColor,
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
                  style: AppTypography.body.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTypography.body,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            amountText,
            style: AppTypography.body.copyWith(
              color: accentColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
