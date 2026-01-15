import 'package:dio/dio.dart';
import 'package:e_coemmerce/models/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/dio_helper.dart';
import '../../core/network/end_points.dart';
import '../../core/resources/cache_helper.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  TextEditingController userNameControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();
  TextEditingController emailControl = TextEditingController();

  Future<void> login() async {
    try {
      emit(LoginLoading());
      final Response response = await DioHelper.postRequest(
        endpoint: AppEndPoint.login,
        data: {
          'username': userNameControl.text,
          'password': passwordControl.text,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        UserModel model = UserModel.fromJson(response.data);

        if (model.token != null) {
          await CacheHelper.saveToken(token: model.token!);
        } else {
          emit(LoginFailure("No Token Found"));
        }
        emit(LoginSuccess(response.data.toString()));
      } else {
        emit(LoginFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(LoginFailure(e.message ?? ""));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> signup() async {
    try {
      emit(SignUpLoading());
      final Response response = await DioHelper.postRequest(
        endpoint: AppEndPoint.signup,
        data: {
          "id": 0,
          "username": userNameControl.text,
          "email": emailControl.text,
          "password": passwordControl.text,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        emit(SignUpSuccess());
      } else {
        emit(SignUpFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(SignUpFailure(e.message ?? ""));
    } catch (e) {
      emit(SignUpFailure(e.toString()));
    }
  }

  //
  // Future<void> signup() async {
  //   try {
  //     emit(LoginLoading());
  //     final Response response = await DioHelper.postRequest(
  //         endpoint: AppEndPoint.signup,
  //         data: {
  //           "id":0,
  //           "username": userNameControl.text,
  //           "email": emailControl.text,
  //           "password": passwordControl.text,
  //         }
  //   }
  // }
}
