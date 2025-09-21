import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bloc/filter_cubit.dart';
import 'bloc/navigation_cubit.dart';
import 'bloc/task_cubit.dart';
import 'auth/get_started.dart';
import 'screens/splash_screen.dart';
import 'screens/dashboard_screen.dart';
import 'package:nepali_utils/nepali_utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp();

  NepaliUtils nepaliUtils = NepaliUtils();
  nepaliUtils.language = Language.nepali;

  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>(
          create: (_) => NavigationCubit(
            initialState: isFirstTime ? AppState.getStarted : AppState.dashboard,
          ),
        ),
        BlocProvider<TaskCubit>(
          create: (_) => TaskCubit(),
        ),
        BlocProvider<FilterCubit>(
          create: (_) => FilterCubit(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple App',
      debugShowCheckedModeBanner: false,
      home: BlocBuilder<NavigationCubit, AppState>(
        builder: (context, state) {
          switch (state) {
            case AppState.splash:
              return SplashScreen();
            case AppState.getStarted:
              return GetStarted();
            case AppState.dashboard:
              return DashboardScreen();
          }
        },
      ),
    );
  }
}
