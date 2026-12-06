import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'core/di/service_locator.dart';
import 'core/routes/app_router.dart';
import 'core/routes/session_controller.dart';
import 'core/services/local/shared_pref.dart';
import 'core/services/language_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/colors.dart';
import 'firebase_options.dart';
import 'i18n/strings.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Disable Firebase App Verification (reCAPTCHA) for local testing
  if (kDebugMode) {
    try {
      await FirebaseAuth.instance.setSettings(
        appVerificationDisabledForTesting: true,
      );
    } catch (e) {
      debugPrint('Could not disable app verification: $e');
    }
  }

  // Register services with get_it
  setupServiceLocator();

  // Initialize local preferences (onboarding flag, cached ids)
  await SharedPref.init();

  // Resolve the cached session so the first route guard already knows the role
  await sl<SessionController>().initialize();

  // Initialize slang locale: the user's in-app pick wins over the device locale
  final savedLanguage = sl<LanguageService>().savedLanguage;
  if (savedLanguage != null) {
    await LocaleSettings.setLocale(savedLanguage, listenToDeviceLocale: false);
  } else {
    await LocaleSettings.useDeviceLocale();
  }

  // Keep DateFormat month/weekday names in the app language.
  Intl.defaultLocale = LocaleSettings.currentLocale.languageCode;

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Run App
  runApp(TranslationProvider(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
        );
      },
    );
  }
}
