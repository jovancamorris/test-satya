import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:meta/meta.dart';

@immutable
abstract class ProductDetailState {}

class ProductDetailInitial extends ProductDetailState {}

class ProductDetailLoading extends ProductDetailState {}

class ProductDetailSuccess extends ProductDetailState {
  final ProductEntity product;
  final List<ProductImageEntity> productImage;
  final List<ProductVariantEntity> productVariant;

  ProductDetailSuccess(this.product, this.productImage, this.productVariant);
}

class ProductDetailError extends ProductDetailState {
  final String message;
  ProductDetailError(this.message);
}
