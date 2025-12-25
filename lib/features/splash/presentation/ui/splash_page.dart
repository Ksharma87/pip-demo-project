import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../routes/go_router.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  void _startTimer(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) {
         getLoginFlag();
      }
    });
  }

  Future<void> getLoginFlag() async {
    final SharedPreferences prefs =
    await SharedPreferences.getInstance();

    final result = prefs.getBool('isLoggedIn') ?? false;
    if (result) {
      rootNavigatorKey.currentContext?.go('/login');
    } else {
      rootNavigatorKey.currentContext?.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {

      _startTimer(context);
    });
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/acc_logo.png',
          width: 320,
          height: 120,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
