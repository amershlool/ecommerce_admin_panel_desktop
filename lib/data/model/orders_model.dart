import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrdersModel {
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
  String? payentMethodId;

  // حقول جديدة للإحصائيات
  int? totalItemsCount;
  double? totalAfterDiscount;
  double? taxAmount;
  double? finalTotal;
  String? customerName;
  String? customerPhone;
  String? addressDetails;
  String? customerEmail;
  String? deliveryTime;

  // حالة الطلب كنص
  String get statusText {
    switch (ordersStatus) {
      case -1: return 'في انتظار الموافقة';
      case 0: return 'قيد التنفيذ';
      case 1: return 'في الطريق';
      case 2: return 'تم الاستلام';
      case 3: return 'ملغي';
      default: return 'غير معروف';
    }
  }

  // لون الحالة مع AppColor
  Color get statusColor {
    switch (ordersStatus) {
      case -1: return Colors.orange;
      case 0: return Colors.blue;
      case 1: return AppColor.primaryColor;
      case 2: return Colors.green;
      case 3: return AppColor.dangerColor;
      default: return AppColor.grey;
    }
  }

  // أيقونة الحالة
  IconData get statusIcon {
    switch (ordersStatus) {
      case -1: return Icons.access_time_filled;
      case 0: return Icons.build_circle;
      case 1: return Icons.delivery_dining;
      case 2: return Icons.check_circle_outline;
      case 3: return Icons.cancel_outlined;
      default: return Icons.help_outline;
    }
  }

  // تحقق إذا كان الطلب حديث
  bool get isRecentOrder {
    if (orderDatetime == null) return false;
    try {
      DateTime orderDate = DateTime.parse(orderDatetime!);
      DateTime now = DateTime.now();
      return now.difference(orderDate).inHours <= 24;
    } catch (e) {
      return false;
    }
  }

  // تحقق إذا كان الطلب يحتاج انتباه

  OrdersModel({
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
    this.payentMethodId,
    this.totalItemsCount,
    this.totalAfterDiscount,
    this.taxAmount,
    this.finalTotal,
    this.customerName,
    this.customerPhone,
    this.addressDetails,
    this.customerEmail,
    this.deliveryTime,
  });

  OrdersModel.fromJson(Map<String, dynamic> json) {
    ordersId = json['orders_id'];
    ordersUsersid = json['orders_usersid'];
    ordersAddress = json['orders_address'];
    ordersType = json['orders_type'];
    ordersPricedelivrey = json['orders_pricedelivrey'];
    ordersPrice = double.tryParse(json['orders_price']?.toString() ?? '0') ?? 0;
    ordersCoupon = json['orders_coupon'];
    ordersPaymentmethod = json['orders_paymentmethod'];
    ordersStatus = json['orders_status'];
    orderNotes = json['order_notes'];
    orderDeliveryDate = json['order_delivery_date'];
    orderDatetime = json['order_datetime'];
    payentMethodId = json['payentMethodId'];

    totalItemsCount = json['total_items_count'];
    totalAfterDiscount = double.tryParse(json['total_after_discount']?.toString() ?? '0') ?? 0;
    taxAmount = double.tryParse(json['tax_amount']?.toString() ?? '0') ?? 0;
    finalTotal = double.tryParse(json['final_total']?.toString() ?? '0') ?? 0;
    customerName = json['customer_name'];
    customerPhone = json['customer_phone'];
    addressDetails = json['address_details'];
    customerEmail = json['customer_email'];
    deliveryTime = json['delivery_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['orders_id'] = ordersId;
    data['orders_usersid'] = ordersUsersid;
    data['orders_address'] = ordersAddress;
    data['orders_type'] = ordersType;
    data['orders_pricedelivrey'] = ordersPricedelivrey;
    data['orders_price'] = ordersPrice;
    data['orders_coupon'] = ordersCoupon;
    data['orders_paymentmethod'] = ordersPaymentmethod;
    data['orders_status'] = ordersStatus;
    data['order_notes'] = orderNotes;
    data['order_delivery_date'] = orderDeliveryDate;
    data['order_datetime'] = orderDatetime;
    data['payentMethodId'] = payentMethodId;

    data['total_items_count'] = totalItemsCount;
    data['total_after_discount'] = totalAfterDiscount;
    data['tax_amount'] = taxAmount;
    data['final_total'] = finalTotal;
    data['customer_name'] = customerName;
    data['customer_phone'] = customerPhone;
    data['address_details'] = addressDetails;
    data['customer_email'] = customerEmail;
    data['delivery_time'] = deliveryTime;

    return data;
  }

  // دالة لعرض التاريخ بشكل منسق
  String get formattedDate {
    if (orderDatetime == null) return 'غير محدد';
    try {
      DateTime date = DateTime.parse(orderDatetime!);
      return DateFormat('dd/MM/yyyy - hh:mm a').format(date);
    } catch (e) {
      return orderDatetime!;
    }
  }

  // دالة لعرض طريقة الدفع
  String get paymentMethodText {
    switch (ordersPaymentmethod) {
      case 1: return 'كاش عند الاستلام';
      case 2: return 'بطاقة ائتمان';
      case 3: return 'محفظة إلكترونية';
      case 4: return 'تحويل بنكي';
      default: return 'غير معروف';
    }
  }

  // تحويل الحالة الرقمية إلى نص
  static String getStatusText(int status) {
    switch (status) {
      case -1: return 'في انتظار الموافقة';
      case 0: return 'قيد التنفيذ';
      case 1: return 'في الطريق';
      case 2: return 'تم الاستلام';
      case 3: return 'ملغي';
      default: return 'غير معروف';
    }
  }
}