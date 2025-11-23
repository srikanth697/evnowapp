import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import 'wallet_payment_screen.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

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
              _WalletBalanceCard(
                size: size,
                onAddFundsTap: () => _showAddFundsDialog(context),
              ),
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

  void _showAddFundsDialog(BuildContext context) {
    final TextEditingController amountController = TextEditingController(text: '2000');

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add Funds to Wallet',
                        style: AppTypography.h2.copyWith(fontSize: 18),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: AppColors.textSecondary),
                        onPressed: () => Navigator.pop(dialogContext),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Enter the amount you want to add to your wallet',
                    style: AppTypography.body,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Amount',
                    style: AppTypography.body,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppColors.surfaceDark,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      style: AppTypography.body.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _QuickAmountChip(
                        label: '₹500',
                        onTap: () => amountController.text = '500',
                      ),
                      const SizedBox(width: 8),
                      _QuickAmountChip(
                        label: '₹1000',
                        onTap: () => amountController.text = '1000',
                      ),
                      const SizedBox(width: 8),
                      _QuickAmountChip(
                        label: '₹2000',
                        onTap: () => amountController.text = '2000',
                        isHighlighted: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () {
                      final amount = amountController.text.trim();
                      if (amount.isEmpty) return;

                      Navigator.pop(dialogContext);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => WalletPaymentScreen(amount: amount),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xFF00F58C),
                            Color(0xFF00B4FF),
                          ],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Builder(
                        builder: (_) {
                          final amount = amountController.text.trim();
                          return Text(
                            'Add ₹${amount.isEmpty ? '0' : amount}',
                            style: AppTypography.body.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  final Size size;
  final VoidCallback onAddFundsTap;

  const _WalletBalanceCard({
    required this.size,
    required this.onAddFundsTap,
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
            child: GestureDetector(
              onTap: onAddFundsTap,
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

class _QuickAmountChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isHighlighted;

  const _QuickAmountChip({
    required this.label,
    required this.onTap,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color:
                isHighlighted ? AppColors.neonGreen.withOpacity(0.12) : AppColors.surfaceDark,
            border: Border.all(
              color: isHighlighted ? AppColors.neonGreen : AppColors.borderDefault,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTypography.body.copyWith(
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
