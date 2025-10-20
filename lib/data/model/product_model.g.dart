// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductListResponseModel _$ProductListResponseModelFromJson(
  Map<String, dynamic> json,
) => ProductListResponseModel(
  status: json['status'] as bool,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>)
      .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductListResponseModelToJson(
  ProductListResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

ProductDetailResponseModel _$ProductDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => ProductDetailResponseModel(
  status: json['status'] as bool,
  message: json['message'] as String,
  data: ProductDetailDataModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductDetailResponseModelToJson(
  ProductDetailResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

ProductDetailDataModel _$ProductDetailDataModelFromJson(
  Map<String, dynamic> json,
) => ProductDetailDataModel(
  product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
  productImage: (json['product_image'] as List<dynamic>)
      .map((e) => ProductImageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  productVariant: (json['product_variant'] as List<dynamic>)
      .map((e) => ProductVariantModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductDetailDataModelToJson(
  ProductDetailDataModel instance,
) => <String, dynamic>{
  'product': instance.product,
  'product_image': instance.productImage,
  'product_variant': instance.productVariant,
};

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: json['id'] as String,
  name: json['name'] as String,
  categoryName: json['category_name'] as String,
  minPrice: (json['min_price'] as num).toInt(),
  maxPrice: (json['max_price'] as num).toInt(),
  discount: (json['discount'] as num).toInt(),
  description: json['description'] as String,
  imageName: json['image_name'] as String,
  sold: json['sold'] as String,
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category_name': instance.categoryName,
      'min_price': instance.minPrice,
      'max_price': instance.maxPrice,
      'discount': instance.discount,
      'description': instance.description,
      'image_name': instance.imageName,
      'sold': instance.sold,
    };

ProductImageModel _$ProductImageModelFromJson(Map<String, dynamic> json) =>
    ProductImageModel(
      id: (json['id'] as num).toInt(),
      productId: json['product_id'] as String,
      name: json['name'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ProductImageModelToJson(ProductImageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'name': instance.name,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
    };

ProductVariantModel _$ProductVariantModelFromJson(Map<String, dynamic> json) =>
    ProductVariantModel(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toInt(),
      disc: (json['disc'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      sold: (json['sold'] as num).toInt(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ProductVariantModelToJson(
  ProductVariantModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'product_id': instance.productId,
  'name': instance.name,
  'price': instance.price,
  'disc': instance.disc,
  'weight': instance.weight,
  'sold': instance.sold,
  'status': instance.status,
  'created_at': instance.createdAt.toIso8601String(),
};
