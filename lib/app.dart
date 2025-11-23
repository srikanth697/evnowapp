import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/app/language_view_model.dart';
import 'controllers/app/theme_view_model.dart';
import 'utils/app_routes.dart';
import 'utils/app_theme.dart';

class EVNowApp extends StatelessWidget {
  const EVNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(create: (_) => LanguageViewModel()),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeVm, _) {
          return Consumer<LanguageViewModel>(
            builder: (context, langVm, __) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'EVNow',
                theme: AppTheme.darkTheme,
                locale: langVm.locale,
                initialRoute: AppRoutes.splash,
                onGenerateRoute: AppRoutes.onGenerateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
