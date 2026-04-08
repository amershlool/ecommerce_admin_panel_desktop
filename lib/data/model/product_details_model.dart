class ProductDetailsModel {
  Product? product;
  List<ImagesModel>? images;
  List<ColorsModel>? colors;
  List<SizesModel>? sizes;
  Rating? rating;

  ProductDetailsModel({
    this.product,
    this.images,
    this.colors,
    this.sizes,
    this.rating,
  });

  ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    // ملاحظة: JSON يأتي داخل كائن data
    final data = json['data'];

    if (data != null) {
      product = data['product'] != null ? Product.fromJson(data['product']) : null;

      if (data['images'] != null) {
        images = <ImagesModel>[];
        data['images'].forEach((v) {
          images!.add(ImagesModel.fromJson(v));
        });
      }

      if (data['colors'] != null) {
        colors = <ColorsModel>[];
        data['colors'].forEach((v) {
          colors!.add(ColorsModel.fromJson(v));
        });
      }

      if (data['sizes'] != null) {
        sizes = <SizesModel>[];
        data['sizes'].forEach((v) {
          sizes!.add(SizesModel.fromJson(v));
        });
      }

      rating = data['rating'] != null ? Rating.fromJson(data['rating']) : null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    if (product != null) {
      data['product'] = product!.toJson();
    }
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    if (colors != null) {
      data['colors'] = colors!.map((v) => v.toJson()).toList();
    }
    if (sizes != null) {
      data['sizes'] = sizes!.map((v) => v.toJson()).toList();
    }

    return {'data': data, 'status': 'success'};
  }
}

class Product {
  int? itemsId;
  int? itemsCategories;
  String? itemBrand;
  String? itemsNameAr;
  String? itemsNameEn;
  String? itemsDescriptionAr;
  String? itemsDescriptionEn;
  String? itemsImageURl;
  int? itemsCount;
  int? itemsActive;
  String? itemsPrice;
  double? superPrice;
  int? countSuperPrice;
  int? itemsDiscount;
  String? itemsColorName;
  String? itemsColorCode;
  String? itemsSizeName;
  int? itemReviewCount;
  String? itemsCreateat;
  int? isNew;
  int? isFeatured;
  String? finalPrice;
  String? categoriesNameAr;
  String? categoriesNameEn;

  Product({
    this.itemsId,
    this.itemsCategories,
    this.itemBrand,
    this.itemsNameAr,
    this.itemsNameEn,
    this.itemsDescriptionAr,
    this.itemsDescriptionEn,
    this.itemsImageURl,
    this.itemsCount,
    this.itemsActive,
    this.itemsPrice,
    this.superPrice,
    this.countSuperPrice,
    this.itemsDiscount,
    this.itemsColorName,
    this.itemsColorCode,
    this.itemsSizeName,
    this.itemReviewCount,
    this.itemsCreateat,
    this.isNew,
    this.isFeatured,
    this.finalPrice,
    this.categoriesNameAr,
    this.categoriesNameEn,
  });

  Product.fromJson(Map<String, dynamic> json) {
    itemsId = json['items_id'];
    itemsCategories = json['items_categories'];
    itemBrand = json['item_brand'];
    itemsNameAr = json['items_name_ar'];
    itemsNameEn = json['items_name_en'];
    itemsDescriptionAr = json['items_description_ar'];
    itemsDescriptionEn = json['items_description_en'];
    itemsImageURl = json['items_imageURl'];
    itemsCount = json['items_count'];
    itemsActive = json['items_active'];
    itemsPrice = json['items_price'];
    superPrice = json['super_price'] != null
        ? (json['super_price'] is String
        ? double.tryParse(json['super_price'])
        : json['super_price'].toDouble())
        : 0.0;
    countSuperPrice = json['count_super_price'];
    itemsDiscount = json['items_discount'];
    itemsColorName = json['items_color_name'];
    itemsColorCode = json['items_color_code'];
    itemsSizeName = json['items_size_name'];
    itemReviewCount = json['item_reviewCount'];
    itemsCreateat = json['items_createat'];
    isNew = json['isNew'];
    isFeatured = json['isFeatured'];
    finalPrice = json['final_price'];
    categoriesNameAr = json['categories_name_ar'];
    categoriesNameEn = json['categories_name_en'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['items_id'] = this.itemsId;
    data['items_categories'] = this.itemsCategories;
    data['item_brand'] = this.itemBrand;
    data['items_name_ar'] = this.itemsNameAr;
    data['items_name_en'] = this.itemsNameEn;
    data['items_description_ar'] = this.itemsDescriptionAr;
    data['items_description_en'] = this.itemsDescriptionEn;
    data['items_imageURl'] = this.itemsImageURl;
    data['items_count'] = this.itemsCount;
    data['items_active'] = this.itemsActive;
    data['items_price'] = this.itemsPrice;
    data['super_price'] = this.superPrice;
    data['count_super_price'] = this.countSuperPrice;
    data['items_discount'] = this.itemsDiscount;
    data['items_color_name'] = this.itemsColorName;
    data['items_color_code'] = this.itemsColorCode;
    data['items_size_name'] = this.itemsSizeName;
    data['item_reviewCount'] = this.itemReviewCount;
    data['items_createat'] = this.itemsCreateat;
    data['isNew'] = this.isNew;
    data['isFeatured'] = this.isFeatured;
    data['final_price'] = this.finalPrice;
    data['categories_name_ar'] = this.categoriesNameAr;
    data['categories_name_en'] = this.categoriesNameEn;
    return data;
  }
}

class ImagesModel {
  int? imageId;
  int? itemId;
  String? imageUrl;
  String? imageNameAr;
  String? imageNameEn;
  String? imageDescriptionAr;
  String? imageDescriptionEn;
  String? imagePrice;
  double? superPrice;
  int? countSuperPrice;
  int? imageDiscount;
  String? imageColor;
  String? imageSize;
  int? imageCount;
  int? itemsActive;
  int? isNew;

  ImagesModel({
    this.imageId,
    this.itemId,
    this.imageUrl,
    this.imageNameAr,
    this.imageNameEn,
    this.imageDescriptionAr,
    this.imageDescriptionEn,
    this.imagePrice,
    this.superPrice,
    this.countSuperPrice,
    this.imageDiscount,
    this.imageColor,
    this.imageSize,
    this.imageCount,
    this.itemsActive,
    this.isNew,
  });

  ImagesModel.fromJson(Map<String, dynamic> json) {
    imageId = json['image_id'];
    itemId = json['item_id'];
    imageUrl = json['image_url'];
    imageNameAr = json['image_name_ar'];
    imageNameEn = json['image_name_en'];
    imageDescriptionAr = json['image_description_ar'];
    imageDescriptionEn = json['image_description_en'];
    imagePrice = json['image_price'];
    superPrice = json['super_price'] != null
        ? (json['super_price'] is String
        ? double.tryParse(json['super_price'])
        : json['super_price'].toDouble())
        : 0.0;
    countSuperPrice = json['count_super_price'];
    imageDiscount = json['image_discount'];
    imageColor = json['image_color'];
    imageSize = json['image_size'];
    imageCount = json['image_count'];
    itemsActive = json['items_active'];
    isNew = json['isNew'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image_id'] = this.imageId;
    data['item_id'] = this.itemId;
    data['image_url'] = this.imageUrl;
    data['image_name_ar'] = this.imageNameAr;
    data['image_name_en'] = this.imageNameEn;
    data['image_description_ar'] = this.imageDescriptionAr;
    data['image_description_en'] = this.imageDescriptionEn;
    data['image_price'] = this.imagePrice;
    data['super_price'] = this.superPrice;
    data['count_super_price'] = this.countSuperPrice;
    data['image_discount'] = this.imageDiscount;
    data['image_color'] = this.imageColor;
    data['image_size'] = this.imageSize;
    data['image_count'] = this.imageCount;
    data['items_active'] = this.itemsActive;
    data['isNew'] = this.isNew;
    return data;
  }
}

class ColorsModel {
  String? colorName;
  String? colorHex;

  ColorsModel({
    this.colorName,
    this.colorHex,
  });

  ColorsModel.fromJson(Map<String, dynamic> json) {
    colorName = json['color_name'];
    colorHex = json['color_hex'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['color_name'] = this.colorName;
    data['color_hex'] = this.colorHex;
    return data;
  }
}

class SizesModel {
  String? sizeName;

  SizesModel({
    this.sizeName,
  });

  SizesModel.fromJson(Map<String, dynamic> json) {
    sizeName = json['size_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['size_name'] = this.sizeName;
    return data;
  }
}

class Rating {
  int totalRatings;
  int averageRating; // نخزنها Integer بعد التقريب

  Rating({
    required this.totalRatings,
    required this.averageRating,
  });

  factory Rating.fromJson(Map<String, dynamic> json) {
    final avg = json['average_rating'];

    final double parsed = avg == null
        ? 0.0
        : avg is String
        ? double.tryParse(avg) ?? 0.0
        : (avg as num).toDouble();

    return Rating(
      totalRatings: json['total_ratings'] ?? 0,
      averageRating: parsed.round(), // هنا يتم التقريب الصحيح
    );
  }
}

extension ProductDetailsExtensions on ProductDetailsModel {
  bool get isActive => (product?.itemsActive ?? 0) == 1;
  bool get isNew => (product?.isNew ?? 0) == 1;
  bool get isFeatured => (product?.isFeatured ?? 0) == 1;

  double get itemsPriceAsDouble {
    if (product?.itemsPrice == null) return 0.0;
    return double.tryParse(product!.itemsPrice!) ?? 0.0;
  }
  int get ratingAsInt {
    return rating?.averageRating ?? 0;
  }

  double get finalPriceAsDouble {
    if (product?.finalPrice == null) return 0.0;
    return double.tryParse(product!.finalPrice!) ?? 0.0;
  }


  double get superPriceAsDouble => product?.superPrice ?? 0.0;

  int get countSuperPriceAsInt => product?.countSuperPrice ?? 0;

  Map<String, dynamic> getColorAndSizeData() {
    String colorName = '';
    String colorCode = '';
    String sizeName = '';

    // الأولوية للحقول الفردية
    if (product?.itemsColorName != null && product!.itemsColorName!.isNotEmpty) {
      colorName = product!.itemsColorName!;
    } else if (colors != null && colors!.isNotEmpty) {
      colorName = colors![0].colorName ?? '';
    }

    if (product?.itemsColorCode != null && product!.itemsColorCode!.isNotEmpty) {
      colorCode = product!.itemsColorCode!;
    } else if (colors != null && colors!.isNotEmpty) {
      colorCode = colors![0].colorHex ?? '';
    }

    if (product?.itemsSizeName != null && product!.itemsSizeName!.isNotEmpty) {
      sizeName = product!.itemsSizeName!;
    } else if (sizes != null && sizes!.isNotEmpty) {
      sizeName = sizes![0].sizeName ?? '';
    }

    return {
      'colorName': colorName,
      'colorCode': colorCode,
      'sizeName': sizeName,
    };
  }
}