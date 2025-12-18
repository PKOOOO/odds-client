import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:odds_app_client/api/firebase_api.dart';
import 'package:odds_app_client/pages/home_page.dart';
import 'package:odds_app_client/pages/legal_disclaimer.dart';
import 'package:odds_app_client/pages/odds_display_page.dart';
import 'package:odds_app_client/pages/terms_page.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();

  await Firebase.initializeApp(

      options: DefaultFirebaseOptions.currentPlatform,
    ).whenComplete(() {
      print("completedAppInitialize");
    });

    await FireBaseApi().initNotifications();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  runApp(const MyApp());
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 35, 133, 71)),
        useMaterial3: true,
      ),
       initialRoute: '/',
      routes: {
        '/': (context) => const HomePageScreen(),

        '/terms_screen': (context) => const TermsAndConditionPage(),
        '/odds_display_screen': (context) => const OddsDisplayScreen(),
        '/legal_disclaimer_screen': (context) => const LegalDisclaimerPage(),
        // '/odds_screen': (context) => IndexScreen(),
      },
    );
  }
}

