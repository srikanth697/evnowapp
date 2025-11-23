import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/app_routes.dart';

class EvCreateAccountScreen extends StatelessWidget {
  const EvCreateAccountScreen({super.key});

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
          'Create Account',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              _LabeledField(
                label: 'Full Name',
                hint: 'Enter your name',
                icon: Icons.person_outline,
              ),
              SizedBox(height: 16),
              _LabeledField(
                label: 'Email',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              SizedBox(height: 16),
              _LabeledField(
                label: 'Phone Number',
                hint: 'Enter your phone',
                icon: Icons.phone_outlined,
              ),
              SizedBox(height: 16),
              _PasswordField(
                label: 'Password',
                hint: 'Create password',
              ),
              SizedBox(height: 16),
              _PasswordField(
                label: 'Confirm Password',
                hint: 'Confirm password',
              ),
              SizedBox(height: 24),
              _PrimaryGradientActionButton(label: 'Create Account'),
              SizedBox(height: 16),
              _AlreadyHaveAccountRow(),
            ],
          ),
        ),
      ),
    );
  }
}

class EvLoginScreen extends StatelessWidget {
  const EvLoginScreen({super.key});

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
          'Login',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Text(
                'Welcome Back',
                style: AppTypography.h1,
              ),
              const SizedBox(height: 6),
              Text(
                'Login to continue charging',
                style: AppTypography.body,
              ),
              const SizedBox(height: 24),
              const _LabeledField(
                label: 'Email',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              const SizedBox(height: 16),
              const _PasswordField(
                label: 'Password',
                hint: 'Enter your password',
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.evForgotPassword);
                  },
                  child: Text(
                    'Forgot Password?',
                    style: AppTypography.body.copyWith(
                      color: AppColors.neonBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const _PrimaryGradientActionButton(label: 'Login'),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: AppTypography.body,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.evCreateAccount,
                      );
                    },
                    child: Text(
                      'Sign up',
                      style: AppTypography.body.copyWith(
                        color: AppColors.neonGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EvForgotPasswordScreen extends StatelessWidget {
  const EvForgotPasswordScreen({super.key});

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
          'Reset Password',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Center(
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColors.surfaceDark,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x6600FF85),
                        blurRadius: 40,
                        offset: Offset(0, 20),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.mail_outline,
                    color: AppColors.neonGreen,
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Forgot Password?',
                textAlign: TextAlign.center,
                style: AppTypography.h1,
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your email to receive OTP',
                textAlign: TextAlign.center,
                style: AppTypography.body,
              ),
              const SizedBox(height: 32),
              const _LabeledField(
                label: 'Email Address',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              const SizedBox(height: 24),
              _PrimaryGradientActionButton(
                label: 'Send OTP',
                onPressedOverride: () {
                  Navigator.pushNamed(context, AppRoutes.evOtp);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EvOtpScreen extends StatelessWidget {
  const EvOtpScreen({super.key});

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
          'Reset Password',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Text(
                'Enter OTP',
                textAlign: TextAlign.center,
                style: AppTypography.h1,
              ),
              const SizedBox(height: 8),
              Text(
                'We sent a code to your email',
                textAlign: TextAlign.center,
                style: AppTypography.body,
              ),
              const SizedBox(height: 32),
              const _LabeledField(
                label: 'OTP Code',
                hint: 'Enter 6-digit OTP',
                icon: Icons.lock_outline,
              ),
              const SizedBox(height: 24),
              _PrimaryGradientActionButton(
                label: 'Verify OTP',
                onPressedOverride: () {
                  Navigator.pushNamed(context, AppRoutes.evNewPassword);
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Resend OTP',
                    style: AppTypography.body.copyWith(
                      color: AppColors.neonGreen,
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

class EvNewPasswordScreen extends StatelessWidget {
  const EvNewPasswordScreen({super.key});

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
          'Reset Password',
          style: AppTypography.h2,
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SizedBox(height: 24),
              Text(
                'New Password',
                textAlign: TextAlign.left,
                style: AppTypography.h1,
              ),
              SizedBox(height: 8),
              Text(
                'Create a strong password',
                style: AppTypography.body,
              ),
              SizedBox(height: 24),
              _PasswordField(
                label: 'New Password',
                hint: 'Enter new password',
              ),
              SizedBox(height: 16),
              _PasswordField(
                label: 'Confirm Password',
                hint: 'Confirm new password',
              ),
              SizedBox(height: 24),
              _PrimaryGradientActionButton(label: 'Reset Password'),
            ],
          ),
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;

  const _LabeledField({
    required this.label,
    required this.hint,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.body.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.borderGlow.withOpacity(0.4),
              width: 1.2,
            ),
            color: AppColors.surfaceCard,
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(
                icon,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: hint,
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
        ),
      ],
    );
  }
}

class _PasswordField extends StatelessWidget {
  final String label;
  final String hint;

  const _PasswordField({
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.body.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.borderGlow.withOpacity(0.4),
              width: 1.2,
            ),
            color: AppColors.surfaceCard,
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              const Icon(
                Icons.lock_outline,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: AppTypography.body,
                    border: InputBorder.none,
                  ),
                  style: AppTypography.body.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.remove_red_eye_outlined,
                  color: AppColors.textSecondary,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrimaryGradientActionButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressedOverride;

  const _PrimaryGradientActionButton({
    required this.label,
    this.onPressedOverride,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: onPressedOverride ?? () {},
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: Ink(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xFF00F58C),
                Color(0xFF00C3FF),
              ],
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTypography.body.copyWith(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
