import 'package:intl/intl.dart';

class ProductModel {
  final int itemsId;
  final int itemsCategories;
  final String itemBrand;
  final String itemsNameAr;
  final String itemsNameEn;
  final String itemsDescriptionAr;
  final String itemsDescriptionEn;
  final String itemsImageUrl;
  final int itemsCount;
  final int itemsActive;
  final int itemsDiscount;
  final int itemReviewCount;
  final DateTime itemsCreateAt;
  final int isNew;
  final double itemsPrice;
  final double finalPrice;
  final String categoriesNameAr;
  final String categoriesNameEn;
  final int rating;

  ProductModel({
    required this.itemsId,
    required this.itemsCategories,
    required this.itemBrand,
    required this.itemsNameAr,
    required this.itemsNameEn,
    required this.itemsDescriptionAr,
    required this.itemsDescriptionEn,
    required this.itemsImageUrl,
    required this.itemsCount,
    required this.itemsActive,
    required this.itemsDiscount,
    required this.itemReviewCount,
    required this.itemsCreateAt,
    required this.isNew,
    required this.itemsPrice,
    required this.finalPrice,
    required this.categoriesNameAr,
    required this.categoriesNameEn,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      itemsId: json['items_id'] ?? 0,
      itemsCategories: json['items_categories'] ?? 0,
      itemBrand: json['item_brand'] ?? '',
      itemsNameAr: json['items_name_ar'] ?? '',
      itemsNameEn: json['items_name_en'] ?? '',
      itemsDescriptionAr: json['items_description_ar'] ?? '',
      itemsDescriptionEn: json['items_description_en'] ?? '',
      itemsImageUrl: json['items_imageURl'] ?? '',
      itemsCount: json['items_count'] ?? 0,
      itemsActive: json['items_active'] ?? 0,
      itemsDiscount: json['items_discount'] ?? 0,
      itemReviewCount: json['item_reviewCount'] ?? 0,
      itemsCreateAt: DateTime.parse(json['items_createat'] ?? DateTime.now().toString()),
      isNew: json['isNew'] ?? 0,
      itemsPrice: double.tryParse(json['items_price']?.toString() ?? '0') ?? 0.0,
      finalPrice: double.tryParse(json['final_price']?.toString() ?? '0') ?? 0.0,
      categoriesNameAr: json['categories_name_ar'] ?? '',
      categoriesNameEn: json['categories_name_en'] ?? '',
      rating: (double.tryParse(json['rating']?.toString() ?? '0') ?? 0).round(),
    );
  }

  bool get isActive => itemsActive == 1;
  bool get isNewProduct => isNew == 1;
  bool get isOutOfStock => itemsCount == 0;
  bool get hasDiscount => itemsDiscount > 0;
  String get formattedDate => DateFormat('yyyy-MM-dd').format(itemsCreateAt);
  String get formattedPrice => NumberFormat('#,##0.00').format(finalPrice);
  String get originalPrice => NumberFormat('#,##0.00').format(itemsPrice);
  String get discountPercentage => '$itemsDiscount%';

  double get discountAmount {
    if (itemsPrice > 0 && finalPrice > 0) {
      return itemsPrice - finalPrice;
    }
    return 0.0;
  }
}