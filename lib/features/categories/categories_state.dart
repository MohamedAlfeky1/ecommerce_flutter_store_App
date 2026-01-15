
import 'package:flutter/cupertino.dart';

sealed class CategoriesState {}
final class CategoriesInitial extends CategoriesState {}
final class CategoriesLoading extends CategoriesState {}
final class CategoriesSuccess extends CategoriesState {
  final List<String> catrgories;
  CategoriesSuccess(this.catrgories);
}
final class CategoriesFailure extends CategoriesState {
  final String errMessage;
  CategoriesFailure(this.errMessage);
}

