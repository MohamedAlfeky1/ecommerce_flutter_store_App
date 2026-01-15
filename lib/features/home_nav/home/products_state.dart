

import 'package:flutter/material.dart';

import '../../../models/products_model.dart';


@immutable
abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<Product> products;
  ProductsSuccess(this.products);
}

class ProductsFailure extends ProductsState {
  final String error;
  ProductsFailure(this.error);
}
