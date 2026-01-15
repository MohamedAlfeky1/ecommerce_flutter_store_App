import 'package:dio/dio.dart';
import 'package:e_coemmerce/core/network/end_points.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  static Dio? dio;
  static void initDio() {
    dio ??= Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        baseUrl: AppEndPoint.baseUrl,
      ),
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  static Future<Response> getResponse({required String endpoint}) async {
    try {
      Response response = await dio!.get(endpoint);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Response> postRequest({
    required String endpoint,
    Map<String, dynamic>? data,
  }) async {
    try {
      Response response = await dio!.post(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
