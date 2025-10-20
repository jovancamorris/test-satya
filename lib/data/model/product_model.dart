import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductListResponseModel {
  final bool status;
  final String message;
  final List<ProductModel> data;

  const ProductListResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProductListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductListResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductListResponseModelToJson(this);

  ProductListResponseEntity toEntity() => ProductListResponseEntity(
    status: status,
    message: message,
    data: data.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable()
class ProductDetailResponseModel {
  final bool status;
  final String message;
  final ProductDetailDataModel data;

  const ProductDetailResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProductDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailResponseModelToJson(this);

  ProductDetailResponseEntity toEntity() => ProductDetailResponseEntity(
    status: status,
    message: message,
    data: data.toEntity(),
  );
}

@JsonSerializable()
class ProductDetailDataModel {
  final ProductModel product;

  @JsonKey(name: 'product_image')
  final List<ProductImageModel> productImage;

  @JsonKey(name: 'product_variant')
  final List<ProductVariantModel> productVariant;

  const ProductDetailDataModel({
    required this.product,
    required this.productImage,
    required this.productVariant,
  });

  factory ProductDetailDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailDataModelToJson(this);

  ProductDetailDataEntity toEntity() => ProductDetailDataEntity(
    product: product.toEntity(),
    productImage: productImage.map((e) => e.toEntity()).toList(),
    productVariant: productVariant.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable()
class ProductModel {
  final String id;
  final String name;

  @JsonKey(name: 'category_name')
  final String categoryName;

  @JsonKey(name: 'min_price')
  final int minPrice;

  @JsonKey(name: 'max_price')
  final int maxPrice;

  final int discount;
  final String description;

  @JsonKey(name: 'image_name')
  final String imageName;

  final String sold;

  const ProductModel({
    required this.id,
    required this.name,
    required this.categoryName,
    required this.minPrice,
    required this.maxPrice,
    required this.discount,
    required this.description,
    required this.imageName,
    required this.sold,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  ProductEntity toEntity() => ProductEntity(
    id: id,
    name: name,
    categoryName: categoryName,
    minPrice: minPrice,
    maxPrice: maxPrice,
    discount: discount,
    description: description,
    imageName: imageName,
    sold: sold,
  );
}

@JsonSerializable()
class ProductImageModel {
  final int id;

  @JsonKey(name: 'product_id')
  final String productId;

  final String name;
  final String status;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  const ProductImageModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.status,
    required this.createdAt,
  });

  factory ProductImageModel.fromJson(Map<String, dynamic> json) =>
      _$ProductImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductImageModelToJson(this);

  ProductImageEntity toEntity() => ProductImageEntity(
    id: id,
    productId: productId,
    name: name,
    status: status,
    createdAt: createdAt,
  );
}

@JsonSerializable()
class ProductVariantModel {
  final String id;

  @JsonKey(name: 'product_id')
  final String productId;

  final String name;
  final int price;
  final int disc;
  final int weight;
  final int sold;
  final String status;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  const ProductVariantModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.disc,
    required this.weight,
    required this.sold,
    required this.status,
    required this.createdAt,
  });

  factory ProductVariantModel.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductVariantModelToJson(this);

  ProductVariantEntity toEntity() => ProductVariantEntity(
    id: id,
    productId: productId,
    name: name,
    price: price,
    disc: disc,
    weight: weight,
    sold: sold,
    status: status,
    createdAt: createdAt,
  );
}
