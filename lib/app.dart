import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final appRouter =
        getIt<AppRouter>();

    return MaterialApp.router(
      debugShowCheckedModeBanner:
          false,

      title:
          'نظام المطعم',

      locale:
          const Locale('ar'),

      supportedLocales:
          const [
        Locale('ar'),
      ],

      localizationsDelegates:
          const [
        GlobalMaterialLocalizations
            .delegate,

        GlobalWidgetsLocalizations
            .delegate,

        GlobalCupertinoLocalizations
            .delegate,
      ],

      theme:
          AppTheme.light,

      routerConfig:
          appRouter.router,

      builder: (
        context,
        child,
      ) {
        return Directionality(
          textDirection:
              TextDirection.rtl,

          child:
              child ??
                  const SizedBox
                      .shrink(),
        );
      },
    );
  }
}