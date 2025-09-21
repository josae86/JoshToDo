import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/navigation_cubit.dart';
import '../services/storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final storageController = StorageService();

  @override
  void initState() {
    super.initState();
    _checkUserStatus();

    // Timer(const Duration(seconds: 2), () {
    //   if (storageController.isNewUser()) {
    //     context.read<NavigationCubit>().goToGetStarted();
    //   } else {
    //     context.read<NavigationCubit>().goToDashboard();
    //   }
    // }
    // );
  }
  void _checkUserStatus() async {
    await Future.delayed(const Duration(seconds: 2)); // splash timer

    bool isNewUser = await storageController.isNewUser();

    if (isNewUser) {
      context.read<NavigationCubit>().goToGetStarted();
    } else {
      context.read<NavigationCubit>().goToDashboard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
