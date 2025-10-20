import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:meta/meta.dart';

@immutable
abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<ProductEntity> product;
  ProductSuccess(this.product);
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
