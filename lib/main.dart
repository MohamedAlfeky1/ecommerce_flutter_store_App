
import 'package:e_coemmerce/features/splash/splash.dart';
import 'package:flutter/material.dart';
import 'core/network/dio_helper.dart';
import 'features/auth/auth_cubit.dart';
import 'features/home_nav/account/Account.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AuthCubit().login();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    // home: Cart(),
    );

  }
}
