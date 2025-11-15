import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'core/di/di.dart';
import 'core/gen/fonts.gen.dart';
import 'core/res/app_colors.dart';
import 'core/res/app_strings.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: FontFamily.poppins,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryColor,
        ),
      ),
      routerConfig: getIt.get<AppRouter>().config(),
    );
  }
}
