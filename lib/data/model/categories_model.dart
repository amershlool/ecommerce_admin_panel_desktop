import 'dart:convert';

class CategoriesModel {
  final int? categoriesId;
  final String? categoriesNameAr;
  final String? categoriesNameEn;
  final String? categoriesDescriptionAr;
  final String? categoriesDescriptionEn;
  final String? categoriesImageURL;
  final DateTime? categoriesCreatedAt;
  final DateTime? categoriesUpdatedAt;
  final bool? isActive;

  CategoriesModel({
    this.categoriesId,
    this.categoriesNameAr,
    this.categoriesNameEn,
    this.categoriesDescriptionAr,
    this.categoriesDescriptionEn,
    this.categoriesImageURL,
    this.categoriesCreatedAt,
    this.categoriesUpdatedAt,
    this.isActive,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      categoriesId: _parseInt(json['categories_id']),
      categoriesNameAr: json['categories_name_ar']?.toString(),
      categoriesNameEn: json['categories_name_en']?.toString(),
      categoriesDescriptionAr: json['categories_description_ar']?.toString(),
      categoriesDescriptionEn: json['categories_description_en']?.toString(),
      categoriesImageURL: json['categories_imageURL']?.toString(),
      categoriesCreatedAt: _parseDateTime(json['categories_createdAt']),
      categoriesUpdatedAt: _parseDateTime(json['categories_updatedAt']),
      isActive: _parseBool(json['is_active']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categories_id': categoriesId,
      'categories_name_ar': categoriesNameAr,
      'categories_name_en': categoriesNameEn,
      'categories_description_ar': categoriesDescriptionAr,
      'categories_description_en': categoriesDescriptionEn,
      'categories_imageURL': categoriesImageURL,
      'categories_createdAt': categoriesCreatedAt?.toIso8601String(),
      'categories_updatedAt': categoriesUpdatedAt?.toIso8601String(),
      'is_active': isActive,
    };
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    if (value is double) return value.toInt();
    return null;
  }

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  static bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    if (value is int) return value == 1;
    return false;
  }

  // Getters مفيدة
  String get displayName {
    return categoriesNameAr ?? categoriesNameEn ?? 'بدون اسم';
  }

  String get displayDescription {
    return categoriesDescriptionAr ?? categoriesDescriptionEn ?? 'لا يوجد وصف';
  }

  bool get isSvgImage {
    if (categoriesImageURL == null) return false;
    return categoriesImageURL!.toLowerCase().endsWith('.svg');
  }

  bool get hasImage => categoriesImageURL != null && categoriesImageURL!.isNotEmpty;

  bool get isActiveStatus => isActive ?? true;

  bool get isNew {
    if (categoriesCreatedAt == null) return false;
    final now = DateTime.now();
    final difference = now.difference(categoriesCreatedAt!);
    return difference.inDays <= 7;
  }

  // Methods
  CategoriesModel copyWith({
    int? categoriesId,
    String? categoriesNameAr,
    String? categoriesNameEn,
    String? categoriesDescriptionAr,
    String? categoriesDescriptionEn,
    String? categoriesImageURL,
    DateTime? categoriesCreatedAt,
    DateTime? categoriesUpdatedAt,
    bool? isActive,
  }) {
    return CategoriesModel(
      categoriesId: categoriesId ?? this.categoriesId,
      categoriesNameAr: categoriesNameAr ?? this.categoriesNameAr,
      categoriesNameEn: categoriesNameEn ?? this.categoriesNameEn,
      categoriesDescriptionAr: categoriesDescriptionAr ?? this.categoriesDescriptionAr,
      categoriesDescriptionEn: categoriesDescriptionEn ?? this.categoriesDescriptionEn,
      categoriesImageURL: categoriesImageURL ?? this.categoriesImageURL,
      categoriesCreatedAt: categoriesCreatedAt ?? this.categoriesCreatedAt,
      categoriesUpdatedAt: categoriesUpdatedAt ?? this.categoriesUpdatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  String toJsonString() => json.encode(toJson());

  @override
  String toString() {
    return 'Category(id: $categoriesId, name: $displayName, active: $isActiveStatus)';
  }
}