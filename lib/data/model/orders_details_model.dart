import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrdersDetailsModel {
  // حقول الأساسية من JSON
  int? cartUsersid;
  int? cartItemsid;
  int? cartSupItemsid;
  int? cartOrders;
  int? itemsCategories;
  String? itemBrand;
  String? nameAr;
  String? nameEn;
  String? descriptionAr;
  String? descriptionEn;
  String? imageUrl;
  int? discount;
  String? price;
  String? colorName;
  String? colorHex;
  String? itemSize;
  int? itemsActive;
  String? itemsCreateat;
  String? finalPrice;
  int? countItems;
  String? sumPriceItems;

  // الحقول الجديدة من JSON
  String? userName;
  String? userEmail;
  String? userPhone;
  int? orderId;
  int? orderType;
  int? orderStatus;
  double? orderTotalPrice;
  double? orderDeliveryPrice;
  int? orderPaymentMethod;
  String? orderCreatedAt;
  String? orderNotes;
  int? orderDeliveryTime;
  String? deliveryLocationName;
  String? deliveryStreet;
  String? deliveryCity;
  String? deliveryFullAddress;
  String? deliveryPhone;

  // حقول إضافية احترافية
  String? categoryNameAr;
  String? categoryNameEn;
  String? sku;
  int? stockQuantity;
  bool? isAvailable;
  double? weight;
  String? dimensions;
  String? manufacturer;
  String? countryOfOrigin;
  List<String>? additionalImages;
  Map<String, dynamic>? specifications;
  double? rating;
  int? reviewsCount;
  bool? isFeatured;
  bool? isOnSale;
  DateTime? saleEndDate;
  String? productCode;
  String? barcode;
  int? warrantyMonths;
  String? warrantyType;
  List<String>? tags;
  String? productType;
  int? minOrderQuantity;
  int? maxOrderQuantity;
  bool? isDigitalProduct;
  String? downloadLink;
  int? downloadCount;
  DateTime? createdAt;
  DateTime? updatedAt;

  // حقول خاصة بالطلب
  String? customerNote;
  double? customPrice;
  String? customizationOptions;
  String? giftMessage;
  bool? isGiftWrapped;
  String? wrapType;

  // حقول المراجعة والتقييم
  bool? isReviewed;
  String? reviewComment;
  int? reviewRating;
  DateTime? reviewDate;
  String? reviewResponse;

  // حقول التتبع والتسليم
  String? trackingNumber;
  String? shippingProvider;
  DateTime? estimatedDelivery;
  DateTime? actualDelivery;
  String? deliveryStatus;

  // حقول المخزون والمستودع
  String? warehouseLocation;
  String? shelfNumber;
  DateTime? lastRestocked;
  int? reorderLevel;

  // حقول الضرائب والمحاسبة
  double? taxRate;
  double? taxAmount;
  double? shippingCost;
  double? handlingFee;
  String? taxCode;

  // حقول التسعير المتقدم
  double? wholesalePrice;
  double? dealerPrice;
  double? costPrice;
  double? profitMargin;

  // الخصائص المحسوبة
  double get originalPrice => double.tryParse(price ?? '0') ?? 0;

  double get itemDiscountPercent => (discount ?? 0) / 100.0;

  double get discountedPrice {
    double original = originalPrice;
    return original - (original * itemDiscountPercent);
  }

  double get totalItemPrice {
    return discountedPrice * (countItems ?? 1);
  }

  double get totalOriginalPrice {
    return originalPrice * (countItems ?? 1);
  }

  double get totalDiscountAmount {
    return totalOriginalPrice - totalItemPrice;
  }

  double get totalSavings => totalDiscountAmount;

  double get totalWithTax {
    double total = totalItemPrice;
    if (taxAmount != null) total += taxAmount!;
    if (shippingCost != null) total += shippingCost!;
    if (handlingFee != null) total += handlingFee!;
    return total;
  }

  // خصائص التحقق
  bool get hasDiscount => (discount ?? 0) > 0;

  bool get isOutOfStock => (stockQuantity ?? 0) <= 0;

  bool get isLowStock => (stockQuantity ?? 0) > 0 && (stockQuantity ?? 0) <= 10;

  bool get needsReorder => (stockQuantity ?? 0) <= (reorderLevel ?? 5);

  bool get isDigital => isDigitalProduct == true;

  bool get isPhysical => !isDigital;

  bool get isGift => isGiftWrapped == true;

  bool get hasWarranty => warrantyMonths != null && warrantyMonths! > 0;

  bool get isExpiredSale {
    if (saleEndDate == null) return false;
    return saleEndDate!.isBefore(DateTime.now());
  }

  // خصائص العرض
  Color get colorFromHex {
    if (colorHex == null || colorHex!.isEmpty) return Colors.grey;

    try {
      String hex = colorHex!.replaceAll('#', '');
      if (hex.startsWith('0x')) {
        hex = hex.substring(2);
      }

      if (hex.length == 6) {
        return Color(int.parse('0xFF$hex'));
      } else if (hex.length == 8) {
        return Color(int.parse('0x$hex'));
      }
    } catch (e) {
      print('Error parsing color: $e');
    }

    return Colors.grey;
  }

  String get displayName {
    if (nameAr != null && nameAr!.isNotEmpty) return nameAr!;
    if (nameEn != null && nameEn!.isNotEmpty) return nameEn!;
    return 'منتج غير معروف';
  }

  String get displayDescription {
    if (descriptionAr != null && descriptionAr!.isNotEmpty) return descriptionAr!;
    if (descriptionEn != null && descriptionEn!.isNotEmpty) return descriptionEn!;
    return 'لا يوجد وصف';
  }

  String get categoryDisplayName {
    if (categoryNameAr != null && categoryNameAr!.isNotEmpty) return categoryNameAr!;
    if (categoryNameEn != null && categoryNameEn!.isNotEmpty) return categoryNameEn!;
    return 'غير مصنف';
  }

  String get formattedCreatedAt {
    if (createdAt == null) return 'غير معروف';
    return DateFormat('dd/MM/yyyy HH:mm').format(createdAt!);
  }

  String get formattedSaleEndDate {
    if (saleEndDate == null) return 'لا يوجد';
    return DateFormat('dd/MM/yyyy').format(saleEndDate!);
  }

  // حالة المخزون
  String get stockStatus {
    if (isOutOfStock) return '⛔ نفذ من المخزون';
    if (isLowStock) return '⚠️ كمية محدودة';
    if (needsReorder) return '🔄 يحتاج إعادة طلب';
    return '✅ متوفر';
  }

  Color get stockStatusColor {
    if (isOutOfStock) return Colors.red;
    if (isLowStock) return Colors.orange;
    if (needsReorder) return Colors.amber;
    return Colors.green;
  }

  IconData get stockStatusIcon {
    if (isOutOfStock) return Icons.error_outline;
    if (isLowStock) return Icons.warning;
    if (needsReorder) return Icons.refresh;
    return Icons.check_circle;
  }

  // حالة الطلب (مستخرجة من orderStatus)
  String get orderStatusText {
    switch (orderStatus) {
      case -1:
        return 'في انتظار الموافقة';
      case 0:
        return 'قيد التنفيذ';
      case 1:
        return 'في الطريق';
      case 2:
        return 'تم التسليم';
      case 3:
        return 'ملغي';
      default:
        return 'غير معروف';
    }
  }

  Color get orderStatusColor {
    switch (orderStatus) {
      case -1:
        return Colors.orange;
      case 0:
        return Colors.blue;
      case 1:
        return Colors.purple;
      case 2:
        return Colors.green;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData get orderStatusIcon {
    switch (orderStatus) {
      case -1:
        return Icons.access_time;
      case 0:
        return Icons.build;
      case 1:
        return Icons.local_shipping;
      case 2:
        return Icons.check_circle;
      case 3:
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }

  // طريقة الدفع
  String get paymentMethodText {
    switch (orderPaymentMethod) {
      case 0:
        return 'دفع عند الاستلام';
      case 1:
        return 'بطاقة ائتمان';
      case 2:
        return 'تحويل بنكي';
      default:
        return 'غير محدد';
    }
  }

  // تاريخ الطلب
  String get formattedOrderDate {
    if (orderCreatedAt == null || orderCreatedAt!.isEmpty) return 'غير معروف';
    try {
      DateTime date = DateTime.parse(orderCreatedAt!);
      return DateFormat('dd/MM/yyyy HH:mm').format(date);
    } catch (e) {
      return orderCreatedAt!;
    }
  }

  // وقت التسليم
  String get deliveryTimeText {
    if (orderDeliveryTime == null) return 'غير محدد';

    switch (orderDeliveryTime) {
      case 0:
        return 'خلال 24 ساعة';
      case 1:
        return 'خلال 48 ساعة';
      case 2:
        return 'خلال 72 ساعة';
      default:
        return 'خلال ${orderDeliveryTime} ساعة';
    }
  }

  // عنوان التوصيل الكامل
  String get fullDeliveryAddress {
    List<String> parts = [];

    if (deliveryStreet != null && deliveryStreet!.isNotEmpty) parts.add(deliveryStreet!);
    if (deliveryCity != null && deliveryCity!.isNotEmpty) parts.add(deliveryCity!);
    if (deliveryFullAddress != null && deliveryFullAddress!.isNotEmpty) parts.add(deliveryFullAddress!);

    if (parts.isEmpty) return 'لم يتم تحديد العنوان';
    return parts.join('، ');
  }

  // معلومات العميل
  String get customerInfo {
    List<String> info = [];

    if (userName != null && userName!.isNotEmpty) info.add('الاسم: $userName');
    if (userPhone != null && userPhone!.isNotEmpty) info.add('الهاتف: $userPhone');
    if (userEmail != null && userEmail!.isNotEmpty) info.add('البريد: $userEmail');

    return info.join(' | ');
  }

  // معلومات المنتج الكاملة
  String get productSummary {
    List<String> summary = [];

    summary.add('الكمية: ${countItems ?? 1}');

    if (itemSize != null && itemSize!.isNotEmpty) {
      summary.add('الحجم: $itemSize');
    }

    if (colorName != null && colorName!.isNotEmpty) {
      summary.add('اللون: $colorName');
    }

    if (itemBrand != null && itemBrand!.isNotEmpty) {
      summary.add('العلامة: $itemBrand');
    }

    if (categoryDisplayName != 'غير مصنف') {
      summary.add('الفئة: $categoryDisplayName');
    }

    return summary.join(' • ');
  }

  // معلومات التسعير
  String get priceSummary {
    if (hasDiscount) {
      return '${discountedPrice.toStringAsFixed(2)} ر.س (بدلاً من ${originalPrice.toStringAsFixed(2)} ر.س)';
    }
    return '${originalPrice.toStringAsFixed(2)} ر.س';
  }

  // بناء الجملة
  OrdersDetailsModel({
    this.cartUsersid,
    this.cartItemsid,
    this.cartSupItemsid,
    this.cartOrders,
    this.itemsCategories,
    this.itemBrand,
    this.nameAr,
    this.nameEn,
    this.descriptionAr,
    this.descriptionEn,
    this.imageUrl,
    this.discount,
    this.price,
    this.colorName,
    this.colorHex,
    this.itemSize,
    this.itemsActive,
    this.itemsCreateat,
    this.finalPrice,
    this.countItems,
    this.sumPriceItems,
    // الحقول الجديدة
    this.userName,
    this.userEmail,
    this.userPhone,
    this.orderId,
    this.orderType,
    this.orderStatus,
    this.orderTotalPrice,
    this.orderDeliveryPrice,
    this.orderPaymentMethod,
    this.orderCreatedAt,
    this.orderNotes,
    this.orderDeliveryTime,
    this.deliveryLocationName,
    this.deliveryStreet,
    this.deliveryCity,
    this.deliveryFullAddress,
    this.deliveryPhone,
    // حقول إضافية
    this.categoryNameAr,
    this.categoryNameEn,
    this.sku,
    this.stockQuantity,
    this.isAvailable,
    this.weight,
    this.dimensions,
    this.manufacturer,
    this.countryOfOrigin,
    this.additionalImages,
    this.specifications,
    this.rating,
    this.reviewsCount,
    this.isFeatured,
    this.isOnSale,
    this.saleEndDate,
    this.productCode,
    this.barcode,
    this.warrantyMonths,
    this.warrantyType,
    this.tags,
    this.productType,
    this.minOrderQuantity,
    this.maxOrderQuantity,
    this.isDigitalProduct,
    this.downloadLink,
    this.downloadCount,
    this.createdAt,
    this.updatedAt,
    this.customerNote,
    this.customPrice,
    this.customizationOptions,
    this.giftMessage,
    this.isGiftWrapped,
    this.wrapType,
    this.isReviewed,
    this.reviewComment,
    this.reviewRating,
    this.reviewDate,
    this.reviewResponse,
    this.trackingNumber,
    this.shippingProvider,
    this.estimatedDelivery,
    this.actualDelivery,
    this.deliveryStatus,
    this.warehouseLocation,
    this.shelfNumber,
    this.lastRestocked,
    this.reorderLevel,
    this.taxRate,
    this.taxAmount,
    this.shippingCost,
    this.handlingFee,
    this.taxCode,
    this.wholesalePrice,
    this.dealerPrice,
    this.costPrice,
    this.profitMargin,
  });

  factory OrdersDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrdersDetailsModel(
      cartUsersid: json['cart_usersid'],
      cartItemsid: json['cart_itemsid'],
      cartSupItemsid: json['cart_sup_itemsid'],
      cartOrders: json['cart_orders'],
      itemsCategories: json['items_categories'],
      itemBrand: json['item_brand'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      descriptionAr: json['description_ar'],
      descriptionEn: json['description_en'],
      imageUrl: json['image_url'],
      discount: json['discount'],
      price: json['price'],
      colorName: json['color_name'],
      colorHex: json['color_hex'],
      itemSize: json['item_size'],
      itemsActive: json['items_active'],
      itemsCreateat: json['items_createat'],
      finalPrice: json['final_price'],
      countItems: json['count_items'],
      sumPriceItems: json['sumPrice_items'],
      // الحقول الجديدة
      userName: json['user_name'],
      userEmail: json['user_email'],
      userPhone: json['user_phone'],
      orderId: json['order_id'],
      orderType: json['order_type'],
      orderStatus: json['order_status'],
      orderTotalPrice: (json['order_total_price'] ?? 0).toDouble(),
      orderDeliveryPrice: (json['order_delivery_price'] ?? 0).toDouble(),
      orderPaymentMethod: json['order_payment_method'],
      orderCreatedAt: json['order_created_at'],
      orderNotes: json['order_notes'],
      orderDeliveryTime: json['order_delivery_time'],
      deliveryLocationName: json['delivery_location_name'],
      deliveryStreet: json['delivery_street'],
      deliveryCity: json['delivery_city'],
      deliveryFullAddress: json['delivery_full_address'],
      deliveryPhone: json['delivery_phone'],
      // حقول إضافية
      categoryNameAr: json['category_name_ar'],
      categoryNameEn: json['category_name_en'],
      sku: json['sku'],
      stockQuantity: json['stock_quantity'],
      isAvailable: json['is_available'] ?? true,
      weight: (json['weight'] ?? 0).toDouble(),
      dimensions: json['dimensions'],
      manufacturer: json['manufacturer'],
      countryOfOrigin: json['country_of_origin'],
      additionalImages: json['additional_images'] != null
          ? List<String>.from(json['additional_images'])
          : null,
      specifications: json['specifications'],
      rating: (json['rating'] ?? 0).toDouble(),
      reviewsCount: json['reviews_count'],
      isFeatured: json['is_featured'] ?? false,
      isOnSale: json['is_on_sale'] ?? false,
      saleEndDate: json['sale_end_date'] != null
          ? DateTime.tryParse(json['sale_end_date'])
          : null,
      productCode: json['product_code'],
      barcode: json['barcode'],
      warrantyMonths: json['warranty_months'],
      warrantyType: json['warranty_type'],
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      productType: json['product_type'],
      minOrderQuantity: json['min_order_quantity'],
      maxOrderQuantity: json['max_order_quantity'],
      isDigitalProduct: json['is_digital_product'] ?? false,
      downloadLink: json['download_link'],
      downloadCount: json['download_count'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
      customerNote: json['customer_note'],
      customPrice: (json['custom_price'] ?? 0).toDouble(),
      customizationOptions: json['customization_options'],
      giftMessage: json['gift_message'],
      isGiftWrapped: json['is_gift_wrapped'] ?? false,
      wrapType: json['wrap_type'],
      isReviewed: json['is_reviewed'] ?? false,
      reviewComment: json['review_comment'],
      reviewRating: json['review_rating'],
      reviewDate: json['review_date'] != null
          ? DateTime.tryParse(json['review_date'])
          : null,
      reviewResponse: json['review_response'],
      trackingNumber: json['tracking_number'],
      shippingProvider: json['shipping_provider'],
      estimatedDelivery: json['estimated_delivery'] != null
          ? DateTime.tryParse(json['estimated_delivery'])
          : null,
      actualDelivery: json['actual_delivery'] != null
          ? DateTime.tryParse(json['actual_delivery'])
          : null,
      deliveryStatus: json['delivery_status'],
      warehouseLocation: json['warehouse_location'],
      shelfNumber: json['shelf_number'],
      lastRestocked: json['last_restocked'] != null
          ? DateTime.tryParse(json['last_restocked'])
          : null,
      reorderLevel: json['reorder_level'],
      taxRate: (json['tax_rate'] ?? 0).toDouble(),
      taxAmount: (json['tax_amount'] ?? 0).toDouble(),
      shippingCost: (json['shipping_cost'] ?? 0).toDouble(),
      handlingFee: (json['handling_fee'] ?? 0).toDouble(),
      taxCode: json['tax_code'],
      wholesalePrice: (json['wholesale_price'] ?? 0).toDouble(),
      dealerPrice: (json['dealer_price'] ?? 0).toDouble(),
      costPrice: (json['cost_price'] ?? 0).toDouble(),
      profitMargin: (json['profit_margin'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cart_usersid'] = cartUsersid;
    data['cart_itemsid'] = cartItemsid;
    data['cart_sup_itemsid'] = cartSupItemsid;
    data['cart_orders'] = cartOrders;
    data['items_categories'] = itemsCategories;
    data['item_brand'] = itemBrand;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['description_ar'] = descriptionAr;
    data['description_en'] = descriptionEn;
    data['image_url'] = imageUrl;
    data['discount'] = discount;
    data['price'] = price;
    data['color_name'] = colorName;
    data['color_hex'] = colorHex;
    data['item_size'] = itemSize;
    data['items_active'] = itemsActive;
    data['items_createat'] = itemsCreateat;
    data['final_price'] = finalPrice;
    data['count_items'] = countItems;
    data['sumPrice_items'] = sumPriceItems;

    // الحقول الجديدة
    data['user_name'] = userName;
    data['user_email'] = userEmail;
    data['user_phone'] = userPhone;
    data['order_id'] = orderId;
    data['order_type'] = orderType;
    data['order_status'] = orderStatus;
    data['order_total_price'] = orderTotalPrice;
    data['order_delivery_price'] = orderDeliveryPrice;
    data['order_payment_method'] = orderPaymentMethod;
    data['order_created_at'] = orderCreatedAt;
    data['order_notes'] = orderNotes;
    data['order_delivery_time'] = orderDeliveryTime;
    data['delivery_location_name'] = deliveryLocationName;
    data['delivery_street'] = deliveryStreet;
    data['delivery_city'] = deliveryCity;
    data['delivery_full_address'] = deliveryFullAddress;
    data['delivery_phone'] = deliveryPhone;

    // إضافة الحقول الإضافية
    data['category_name_ar'] = categoryNameAr;
    data['category_name_en'] = categoryNameEn;
    data['sku'] = sku;
    data['stock_quantity'] = stockQuantity;
    data['is_available'] = isAvailable;
    data['weight'] = weight;
    data['dimensions'] = dimensions;
    data['manufacturer'] = manufacturer;
    data['country_of_origin'] = countryOfOrigin;
    data['additional_images'] = additionalImages;
    data['specifications'] = specifications;
    data['rating'] = rating;
    data['reviews_count'] = reviewsCount;
    data['is_featured'] = isFeatured;
    data['is_on_sale'] = isOnSale;
    data['sale_end_date'] = saleEndDate?.toIso8601String();
    data['product_code'] = productCode;
    data['barcode'] = barcode;
    data['warranty_months'] = warrantyMonths;
    data['warranty_type'] = warrantyType;
    data['tags'] = tags;
    data['product_type'] = productType;
    data['min_order_quantity'] = minOrderQuantity;
    data['max_order_quantity'] = maxOrderQuantity;
    data['is_digital_product'] = isDigitalProduct;
    data['download_link'] = downloadLink;
    data['download_count'] = downloadCount;
    data['created_at'] = createdAt?.toIso8601String();
    data['updated_at'] = updatedAt?.toIso8601String();
    data['customer_note'] = customerNote;
    data['custom_price'] = customPrice;
    data['customization_options'] = customizationOptions;
    data['gift_message'] = giftMessage;
    data['is_gift_wrapped'] = isGiftWrapped;
    data['wrap_type'] = wrapType;
    data['is_reviewed'] = isReviewed;
    data['review_comment'] = reviewComment;
    data['review_rating'] = reviewRating;
    data['review_date'] = reviewDate?.toIso8601String();
    data['review_response'] = reviewResponse;
    data['tracking_number'] = trackingNumber;
    data['shipping_provider'] = shippingProvider;
    data['estimated_delivery'] = estimatedDelivery?.toIso8601String();
    data['actual_delivery'] = actualDelivery?.toIso8601String();
    data['delivery_status'] = deliveryStatus;
    data['warehouse_location'] = warehouseLocation;
    data['shelf_number'] = shelfNumber;
    data['last_restocked'] = lastRestocked?.toIso8601String();
    data['reorder_level'] = reorderLevel;
    data['tax_rate'] = taxRate;
    data['tax_amount'] = taxAmount;
    data['shipping_cost'] = shippingCost;
    data['handling_fee'] = handlingFee;
    data['tax_code'] = taxCode;
    data['wholesale_price'] = wholesalePrice;
    data['dealer_price'] = dealerPrice;
    data['cost_price'] = costPrice;
    data['profit_margin'] = profitMargin;

    return data;
  }

  // دالة جديدة لتحويل البيانات المكررة إلى OrdersModel
}