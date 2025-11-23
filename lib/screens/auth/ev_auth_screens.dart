import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/app_routes.dart';
import '../../widgets/primary_gradient_button.dart';
import '../../widgets/auth_text_fields.dart';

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
            children: [
              const AuthLabeledField(
                label: 'Full Name',
                hint: 'Enter your name',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              const AuthLabeledField(
                label: 'Email',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              const SizedBox(height: 16),
              const AuthLabeledField(
                label: 'Phone Number',
                hint: 'Enter your phone',
                icon: Icons.phone_outlined,
              ),
              const SizedBox(height: 16),
              const AuthPasswordField(
                label: 'Password',
                hint: 'Create password',
              ),
              const SizedBox(height: 16),
              const AuthPasswordField(
                label: 'Confirm Password',
                hint: 'Confirm password',
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Create Account',
                onPressed: () {
                  // TODO: create account then go to home or login
                },
              ),
              const SizedBox(height: 16),
              const _AlreadyHaveAccountRow(),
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
              const AuthLabeledField(
                label: 'Email',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              const SizedBox(height: 16),
              const AuthPasswordField(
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
              PrimaryGradientButton(
                label: 'Login',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.evHome);
                },
              ),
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
              const AuthLabeledField(
                label: 'Email Address',
                hint: 'Enter your email',
                icon: Icons.mail_outline,
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Send OTP',
                onPressed: () {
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
              const AuthLabeledField(
                label: 'OTP Code',
                hint: 'Enter 6-digit OTP',
                icon: Icons.lock_outline,
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Verify OTP',
                onPressed: () {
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
            children: [
              const SizedBox(height: 24),
              Text(
                'New Password',
                textAlign: TextAlign.left,
                style: AppTypography.h1,
              ),
              const SizedBox(height: 8),
              Text(
                'Create a strong password',
                style: AppTypography.body,
              ),
              const SizedBox(height: 24),
              const AuthPasswordField(
                label: 'New Password',
                hint: 'Enter new password',
              ),
              const SizedBox(height: 16),
              const AuthPasswordField(
                label: 'Confirm Password',
                hint: 'Confirm new password',
              ),
              const SizedBox(height: 24),
              PrimaryGradientButton(
                label: 'Reset Password',
                onPressed: () {
                  // TODO: perform reset, then navigate
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AlreadyHaveAccountRow extends StatelessWidget {
  const _AlreadyHaveAccountRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: AppTypography.body,
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacementNamed(context, AppRoutes.evLogin);
          },
          child: Text(
            'Login',
            style: AppTypography.body.copyWith(
              color: AppColors.neonGreen,
            ),
          ),
        ),
      ],
    );
  }
}
