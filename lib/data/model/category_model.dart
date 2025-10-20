import 'package:flutter_satya_test_code/domain/entities/category_entity.dart';

class CategoryModel {
  final String id;
  final String name;
  CategoryModel({required this.id, required this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? json['category_id'] ?? json['_id'] ?? '').toString();
    final name = (json['name'] ?? json['title'] ?? json['category_name'] ?? json['nama'] ?? '').toString();
    return CategoryModel(id: id, name: name);
  }

  CategoryEntity toEntity() {
    return CategoryEntity(id: id, name: name);
  }
}

class CategoryListResponseModel {
  final List<CategoryModel> data;
  CategoryListResponseModel({required this.data});

  factory CategoryListResponseModel.fromJson(dynamic json) {
    if (json is List) {
      return CategoryListResponseModel(data: json.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>)).toList());
    }
    if (json is Map && json['data'] != null) {
      final list = json['data'] as List;
      return CategoryListResponseModel(data: list.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>)).toList());
    }
    return CategoryListResponseModel(data: []);
  }

  List<CategoryEntity> toEntity() => data.map((e) => e.toEntity()).toList();
}
