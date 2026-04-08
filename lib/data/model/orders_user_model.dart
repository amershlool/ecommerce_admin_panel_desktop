class OrdersUserModel {
  int? ordersId;
  int? ordersUsersid;
  int? ordersAddress;
  int? ordersType;
  int? ordersPricedelivrey;
  double? ordersPrice;
  int? ordersCoupon;
  int? ordersPaymentmethod;
  int? ordersStatus;
  String? orderNotes;
  int? orderDeliveryDate;
  String? orderDatetime;

  OrdersUserModel({
    this.ordersId,
    this.ordersUsersid,
    this.ordersAddress,
    this.ordersType,
    this.ordersPricedelivrey,
    this.ordersPrice,
    this.ordersCoupon,
    this.ordersPaymentmethod,
    this.ordersStatus,
    this.orderNotes,
    this.orderDeliveryDate,
    this.orderDatetime,
  });

  OrdersUserModel.fromJson(Map<String, dynamic> json) {
    ordersId = json['orders_id'];
    ordersUsersid = json['orders_usersid'];
    ordersAddress = json['orders_address'];
    ordersType = json['orders_type'];
    ordersPricedelivrey = json['orders_pricedelivrey'] != null
        ? (json['orders_pricedelivrey'] as num).toInt()
        : null;
    ordersPrice = json['orders_price'] != null
        ? (json['orders_price'] as num).toDouble()
        : null;
    ordersCoupon = json['orders_coupon'];
    ordersPaymentmethod = json['orders_paymentmethod'];
    ordersStatus = json['orders_status'];
    orderNotes = json['order_notes'];
    orderDeliveryDate = json['order_delivery_date'];
    orderDatetime = json['order_datetime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orders_id'] = this.ordersId;
    data['orders_usersid'] = this.ordersUsersid;
    data['orders_address'] = this.ordersAddress;
    data['orders_type'] = this.ordersType;
    data['orders_pricedelivrey'] = this.ordersPricedelivrey;
    data['orders_price'] = this.ordersPrice;
    data['orders_coupon'] = this.ordersCoupon;
    data['orders_paymentmethod'] = this.ordersPaymentmethod;
    data['orders_status'] = this.ordersStatus;
    data['order_notes'] = this.orderNotes;
    data['order_delivery_date'] = this.orderDeliveryDate;
    data['order_datetime'] = this.orderDatetime;
    return data;
  }

  // دالة مساعدة للحصول على تاريخ الطلب كـ DateTime
  DateTime? get orderDateTime {
    try {
      if (orderDatetime != null && orderDatetime!.isNotEmpty) {
        return DateTime.parse(orderDatetime!);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // دالة للحصول على حالة الطلب كنص
  String get statusText {
    switch (ordersStatus) {
      case 0:
        return 'قيد الانتظار';
      case 1:
        return 'قيد التنفيذ';
      case 2:
        return 'تم الشحن';
      case 3:
        return 'تم التسليم';
      case -1:
        return 'ملغي';
      default:
        return 'غير معروف';
    }
  }


  // دالة للحصول على السعر الإجمالي (السعر + توصيل)
  double get totalPrice {
    double price = ordersPrice ?? 0.0;
    int delivery = ordersPricedelivrey ?? 0;
    return price + delivery.toDouble();
  }
}


class OrderStatisticsHelper {
  // 1. دالة لحساب عدد الطلبات

  // 2. دالة لحساب إجمالي قيمة الطلبات
  static double getTotalSpent(List<OrdersUserModel> orders) {
    return orders.fold(0.0, (sum, order) {
      double price = order.ordersPrice ?? 0.0;
      int delivery = order.ordersPricedelivrey ?? 0;
      return sum + price + delivery.toDouble();
    });
  }

  // 3. دالة للحصول على تاريخ آخر طلب
  static DateTime? getLastOrderDate(List<OrdersUserModel> orders) {
    if (orders.isEmpty) return null;

    // ترتيب الطلبات حسب التاريخ (الأحدث أولاً)
    orders.sort((a, b) {
      final aDate = a.orderDateTime;
      final bDate = b.orderDateTime;

      if (aDate == null && bDate == null) return 0;
      if (aDate == null) return 1;
      if (bDate == null) return -1;

      return bDate.compareTo(aDate); // ترتيب تنازلي
    });

    return orders.first.orderDateTime;
  }

  // 4. دالة لحساب متوسط قيمة الطلب
  static double getAverageOrderValue(List<OrdersUserModel> orders) {
    if (orders.isEmpty) return 0.0;
    return getTotalSpent(orders) / orders.length;
  }


  // 6. دالة للحصول على آخر 5 طلبات
  static List<OrdersUserModel> getRecentOrders(List<OrdersUserModel> orders, {int limit = 5}) {
    if (orders.isEmpty) return [];

    // ترتيب حسب التاريخ (الأحدث أولاً)
    final sortedOrders = List<OrdersUserModel>.from(orders);
    sortedOrders.sort((a, b) {
      final aDate = a.orderDateTime;
      final bDate = b.orderDateTime;

      if (aDate == null && bDate == null) return 0;
      if (aDate == null) return 1;
      if (bDate == null) return -1;

      return bDate.compareTo(aDate);
    });

    return sortedOrders.take(limit).toList();
  }

  // 7. دالة للتحقق إذا كان العميل نشط
  static bool isCustomerActive(List<OrdersUserModel> orders) {
    if (orders.isEmpty) return false;

    final lastOrderDate = getLastOrderDate(orders);
    if (lastOrderDate == null) return false;

    // إذا كان آخر طلب منذ أقل من 30 يوم يعتبر نشط
    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    return lastOrderDate.isAfter(thirtyDaysAgo);
  }

  // 8. دالة للحصول على إحصائيات كاملة

  // 9. دالة لتنسيق التاريخ
  static String formatDate(DateTime? date) {
    if (date == null) return 'لا يوجد';

    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'اليوم';
    } else if (difference.inDays == 1) {
      return 'أمس';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} أيام';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return 'منذ $weeks أسبوع';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  // 10. دالة لتنسيق المبلغ
  static String formatPrice(double amount) {
    return '${amount.toStringAsFixed(2)} ر.س';
  }
}

