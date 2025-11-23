import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';

class WalletPaymentScreen extends StatelessWidget {
  final String amount;

  const WalletPaymentScreen({
    super.key,
    required this.amount,
  });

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
          'Payment',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _AmountToPayCard(amount: amount),
                    const SizedBox(height: 20),
                    Text(
                      'Select Payment Method',
                      style: AppTypography.h2.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    const _PaymentMethodTile(
                      label: 'EVNow Wallet',
                      subtitle: 'Balance: ₹820',
                      icon: Icons.account_balance_wallet_outlined,
                      isSelected: false,
                    ),
                    const SizedBox(height: 10),
                    const _PaymentMethodTile(
                      label: 'UPI',
                      subtitle: '',
                      icon: Icons.account_balance,
                      isSelected: false,
                    ),
                    const SizedBox(height: 10),
                    const _PaymentMethodTile(
                      label: 'Credit/Debit Card',
                      subtitle: '',
                      icon: Icons.credit_card,
                      isSelected: true,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Card Number',
                      style: AppTypography.body,
                    ),
                    const SizedBox(height: 8),
                    _DarkInputField(
                      hintText: '1234 5678 9012 3456',
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Expanded(
                          child: _LabeledDarkField(
                            label: 'Expiry',
                            hintText: 'MM/YY',
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _LabeledDarkField(
                            label: 'CVV',
                            hintText: '123',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Booking Summary',
                      style: AppTypography.h2.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.surfaceCard,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _SummaryRow(
                            label: 'Station',
                            value: 'Wallet Top-up',
                          ),
                          const SizedBox(height: 8),
                          _SummaryRow(
                            label: 'Charger',
                            value: '-',
                          ),
                          const SizedBox(height: 8),
                          _SummaryRow(
                            label: 'Duration',
                            value: '-',
                          ),
                          const SizedBox(height: 8),
                          _SummaryRow(
                            label: 'Time',
                            value: '-',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: const BoxDecoration(
                color: AppColors.surfaceDark,
              ),
              child: GestureDetector(
                onTap: () {
                  _showSuccessPopup(context);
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
                  child: Text(
                    'Pay ₹$amount',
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
      ),
    );
  }

  void _showSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.neonGreen.withOpacity(0.15),
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: AppColors.neonGreen,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Payment Successful',
                    style: AppTypography.h2.copyWith(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your wallet has been topped up successfully.',
                    style: AppTypography.body,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(dialogContext); // close dialog
                      Navigator.pop(context); // back to wallet
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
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
                      child: Text(
                        'Done',
                        style: AppTypography.body.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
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

class _AmountToPayCard extends StatelessWidget {
  final String amount;

  const _AmountToPayCard({
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppColors.surfaceCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Amount to Pay',
            style: AppTypography.body,
          ),
          const SizedBox(height: 8),
          Text(
            '₹$amount',
            style: AppTypography.h1.copyWith(fontSize: 26),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool isSelected;

  const _PaymentMethodTile({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.surfaceCard,
        border: Border.all(
          color: isSelected ? AppColors.neonGreen : AppColors.borderDefault,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.black.withOpacity(0.25),
            ),
            child: Icon(
              icon,
              color: AppColors.neonGreen,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.body.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTypography.body,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    isSelected ? AppColors.neonGreen : AppColors.borderDefault,
              ),
            ),
            child: Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.neonGreen : Colors.transparent,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkInputField extends StatelessWidget {
  final String hintText;

  const _DarkInputField({
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.surfaceDark,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: AppTypography.body,
        ),
        style: AppTypography.body.copyWith(
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _LabeledDarkField extends StatelessWidget {
  final String label;
  final String hintText;

  const _LabeledDarkField({
    required this.label,
    required this.hintText,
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
        const SizedBox(height: 8),
        _DarkInputField(hintText: hintText),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.body,
        ),
        Text(
          value,
          style: AppTypography.body.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
