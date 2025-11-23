import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/app/language_view_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<LanguageViewModel>(context, listen: false);
    final languages = const [
      'English',
      'हिंदी (Hindi)',
      'తెలుగు (Telugu)',
      'தமிழ் (Tamil)',
      'ಕನ್ನಡ (Kannada)',
      'മലയാളം (Malayalam)',
      'বাংলা (Bengali)',
    ];

    final size = MediaQuery.of(context).size;
    final topSpacing = size.height * 0.12;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: topSpacing),
              Center(
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColors.surfaceDark,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x6600FF9D),
                        blurRadius: 40,
                        offset: Offset(0, 18),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.language,
                    color: AppColors.neonGreen,
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Choose Your Language',
                textAlign: TextAlign.center,
                style: AppTypography.h2,
              ),
              const SizedBox(height: 4),
              Text(
                'अपनी भाषा चुनें',
                textAlign: TextAlign.center,
                style: AppTypography.body,
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: languages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final text = languages[index];
                    return _LanguageTile(
                      label: text,
                      onTap: () {
                        vm.onLanguageSelected(context, const Locale('en'));
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.borderDefault,
            width: 1.1,
          ),
          color: AppColors.surfaceCard,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Text(
            label,
            style: AppTypography.body.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
