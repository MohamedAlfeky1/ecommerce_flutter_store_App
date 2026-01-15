import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:e_coemmerce/core/resources/app_color.dart';
import 'package:e_coemmerce/features/auth/login/login.dart';
import 'package:e_coemmerce/features/home_nav/home_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/resources/app_field.dart';
import '../../../core/resources/custom_password_field.dart';
import '../../../core/resources/snack_bar.dart';
import '../../home_nav/home/Home.dart';
import '../auth_cubit.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is SignUpFailure) {
            showMySnackBar(
              msg: state.errMessage,
              type: AnimatedSnackBarType.error,
              context: context,
            );
          }

          if (state is SignUpSuccess) {
            showMySnackBar(
              msg: "Sign Up Successfully",
              type: AnimatedSnackBarType.success,
              context: context,
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const Login()),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 30),
                      Text(
                        "Create an account",
                        style: TextStyle(
                          color: AppColor.primary,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Let’s create your account.",
                        style: TextStyle(
                          color: AppColor.greyColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Full Name",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 6),
                      AppField(
                        controller: cubit.userNameControl,
                        hintText: "Enter your full name",
                        obscureText: false,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Email",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 6),
                      AppField(
                        controller: cubit.emailControl,
                        hintText: "Enter your email address",
                        obscureText: false,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Password",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 6),
                      CustomPasswordField(
                        controller: cubit.passwordControl,
                        hintText: "Enter your password",
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Confirm Password",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 6),
                      CustomPasswordField(
                        hintText: "Confirm your password",
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: state is SignUpLoading
                            ? null
                            : () => cubit.signup(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.secondary,
                          fixedSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: state is SignUpLoading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : const Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(fontSize: 16, color: AppColor.primary),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => const Login()),
                              );
                            },
                            child: Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColor.secondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}