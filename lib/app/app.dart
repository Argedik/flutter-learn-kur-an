/// Uygulama kök widget'ı ve tema/router bağlayıcısı.
import 'package:flutter/material.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class ElifBaApp extends StatelessWidget {
  const ElifBaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Elif-Ba Eğitim',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
