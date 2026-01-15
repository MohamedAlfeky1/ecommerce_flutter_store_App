import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/network/dio_helper.dart';
import '../../core/network/end_points.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());

  Future<void> getCategories() async {
    try {
      emit(CategoriesLoading());
      final Response response = await DioHelper.getResponse(
        endpoint: AppEndPoint.getAllCategories,
      );
      if (response.statusCode == 200) {
        final List<String> fetchedCategories = (response.data as List).map((e) => e.toString()).toList();
        final List<String> allCategories = ["All", ...fetchedCategories];
        emit(CategoriesSuccess(allCategories));
      } else {
        emit(CategoriesFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(CategoriesFailure(e.message ?? "A network error occurred."));
    } catch (e) {
      emit(CategoriesFailure(e.toString()));
    }
  }
}
