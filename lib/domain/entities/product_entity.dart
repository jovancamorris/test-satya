class ProductListResponseEntity {
  final bool status;
  final String message;
  final List<ProductEntity> data;

  const ProductListResponseEntity({
    required this.status,
    required this.message,
    required this.data,
  });
}

class ProductDetailResponseEntity {
  final bool status;
  final String message;
  final ProductDetailDataEntity data;

  const ProductDetailResponseEntity({
    required this.status,
    required this.message,
    required this.data,
  });
}

class ProductDetailDataEntity {
  final ProductEntity product;
  final List<ProductImageEntity> productImage;
  final List<ProductVariantEntity> productVariant;

  const ProductDetailDataEntity({
    required this.product,
    required this.productImage,
    required this.productVariant,
  });
}

class ProductEntity {
  final String id;
  final String name;
  final String categoryName;
  final int minPrice;
  final int maxPrice;
  final int discount;
  final String description;
  final String imageName;
  final String sold;

  const ProductEntity({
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
}

class ProductImageEntity {
  final int id;
  final String productId;
  final String name;
  final String status;
  final DateTime createdAt;

  const ProductImageEntity({
    required this.id,
    required this.productId,
    required this.name,
    required this.status,
    required this.createdAt,
  });
}

class ProductVariantEntity {
  final String id;
  final String productId;
  final String name;
  final int price;
  final int disc;
  final int weight;
  final int sold;
  final String status;
  final DateTime createdAt;

  const ProductVariantEntity({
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
}
