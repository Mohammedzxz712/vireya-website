import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_screen.dart';
import 'l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VireyaApp());
}

class VireyaApp extends StatefulWidget {
  const VireyaApp({Key? key}) : super(key: key);

  @override
  State<VireyaApp> createState() => _VireyaAppState();
}

class _VireyaAppState extends State<VireyaApp> {
  Locale _locale = const Locale('ar');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VIREYA',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        primaryColor: const Color(0xFF00B4D8),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Arial', // استخدام فونت النظام بدل Google Fonts
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00B4D8),
          secondary: const Color(0xFF0077B6),
        ),
      ),
      home: HomeScreen(onLocaleChange: setLocale),
    );
  }
}