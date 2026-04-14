import 'package:quran/constans.dart';
import 'package:quran/cubit/quran_cubit.dart';
import 'package:quran/cubit/quran_state.dart';
import 'package:quran/models/ayah.dart';
import 'package:quran/models/surah.dart';
import 'package:quran/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'firebase_options.dart';
import 'dart:ui';

Future<void> initOneSignal() async {
  OneSignal.initialize("7824d906-8cb6-4ddc-950d-9f09b172c2ef");

  OneSignal.Notifications.requestPermission(true);

  OneSignal.Notifications.addForegroundWillDisplayListener((event) {
    event.preventDefault();
    event.notification.display();
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await initOneSignal();

  await Hive.initFlutter();

  Hive.registerAdapter(SurahAdapter());
  Hive.registerAdapter(AyahAdapter());
  Hive.registerAdapter(AyahEnAdapter());
  await Hive.openBox<Surah>('Surah');
  await Hive.openBox<List>('AyahAr');
  await Hive.openBox<List>('AyahEn');
  await Hive.openBox('settings');

  runApp(BlocProvider(create: (_) => QuranCubit(), child: const QuranApp()));
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuranCubit, QuranState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
          home: SurahDec(),
        );
      },
    );
  }
}
