

import 'package:dio/dio.dart';
import 'package:e_coemmerce/features/home_nav/home/products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/dio_helper.dart';
import '../../../core/network/end_points.dart';
import '../../../models/products_model.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());

  Future<void> getProducts() async {
    try {
      emit(ProductsLoading());
      const String targetEndpoint = AppEndPoint.getAllProducts;

      final Response response = await DioHelper.getResponse(
        endpoint: targetEndpoint,
      );

      if (response.statusCode == 200) {
        final List<Product> products = (response.data as List)
            .map((json) => Product.fromJson(json))
            .toList();
        emit(ProductsSuccess(products));
      } else {
        emit(ProductsFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(ProductsFailure(e.message ?? ''));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }
}
