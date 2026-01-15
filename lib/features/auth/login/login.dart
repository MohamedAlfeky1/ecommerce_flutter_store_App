import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:e_coemmerce/core/resources/snack_bar.dart';
import 'package:e_coemmerce/features/auth/auth_cubit.dart';
import 'package:e_coemmerce/features/home_nav/home_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/resources/app_color.dart';
import '../../../core/resources/app_field.dart';
import '../../../core/resources/custom_password_field.dart';
import '../../home_nav/home/Home.dart';
import '../signup/signup.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            showMySnackBar(
              msg: state.errMessage,
              type: AnimatedSnackBarType.error,
              context: context,
            );
          }

          if (state is LoginSuccess) {
            showMySnackBar(
              msg: "Log In Successfully",
              type: AnimatedSnackBarType.success,
              context: context,
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const HomeNav()),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();

          return Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Login to your account",
                      style: TextStyle(
                        color: AppColor.primary,
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "It’s great to see you again.",
                      style: TextStyle(
                        color: AppColor.greyColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 29),
                    const Text(
                      "User Name",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    AppField(
                      controller: cubit.userNameControl,
                      hintText: "Enter your user name",
                      obscureText: false,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomPasswordField(
                      controller: cubit.passwordControl,
                      hintText: "Enter your password",
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: state is LoginLoading
                          ? null
                          : () => cubit.login(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.secondary,
                        fixedSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: state is LoginLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Text(
                        "Sign In",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.primary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (context) => const Signup()),
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColor.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}