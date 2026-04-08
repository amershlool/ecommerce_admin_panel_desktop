import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_price_item_summary_tab_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_summary_card_order_details.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BuildSummaryTabOrderDetails extends StatelessWidget {
  final bool isDarkMode;
  final OrdersModel order;
  final List<OrdersDetailsModel> orderDetails;
  final double orderSubtotal;
  final double orderDiscount;
  final double deliveryPrice;
  final double taxAmount;
  final double orderTotal;

  const BuildSummaryTabOrderDetails({
    super.key,
    required this.isDarkMode,
    required this.order,
    required this.orderSubtotal,
    required this.orderDiscount,
    required this.deliveryPrice,
    required this.taxAmount,
    required this.orderTotal, required this.orderDetails,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // معلومات الطلب الأساسية
        _buildOrderBasicInfo(),

        const SizedBox(height: 20),

        // معلومات العميل الكاملة
        _buildCustomerInfo(),

        const SizedBox(height: 20),

        // معلومات التوصيل التفصيلية
        _buildDeliveryInfo(),

        const SizedBox(height: 20),

        // حالة الطلب وطريقة الدفع
        _buildOrderStatusAndPayment(),

        const SizedBox(height: 20),

        // تفاصيل السعر
        _buildPriceDetails(),
      ],
    );
  }

  Widget _buildOrderBasicInfo() {
    return BuildSummaryCardOrderDetails(
      title: 'معلومات الطلب الأساسية',
      icon: Icons.receipt_long,
      isDarkMode: isDarkMode,
      children: [
        // رقم الطلب مع أيقونة مميزة
        _buildInfoRowWithIcon(
          label: 'رقم الطلب',
          value: '#${order.ordersId}',
          icon: Icons.numbers,
          iconColor: Colors.blue,
          isImportant: true,
        ),

        // تاريخ الطلب
        _buildInfoRowWithIcon(
          label: 'تاريخ الطلب',
          value: _formatDateTime(orderDetails[0].orderCreatedAt ?? ''),
          icon: Icons.calendar_today,
          iconColor: Colors.green,
        ),

        // نوع الطلب
        if (order.ordersType != null)
          _buildInfoRowWithIcon(
            label: 'نوع الطلب',
            value: _getOrderTypeText(order.ordersType!),
            icon: Icons.category,
            iconColor: Colors.purple,
          ),

        // وقت التسليم
        if (orderDetails[0].orderDeliveryTime != null)
          _buildInfoRowWithIcon(
            label: 'وقت التسليم',
            value: _getDeliveryTimeText(orderDetails[0].orderDeliveryTime!),
            icon: Icons.access_time,
            iconColor: Colors.orange,
          ),

        // ملاحظات الطلب
        if (orderDetails[0].orderNotes != null && orderDetails[0].orderNotes!.isNotEmpty)
          _buildInfoRowWithIcon(
            label: 'ملاحظات',
            value: orderDetails[0].orderNotes!,
            icon: Icons.note,
            iconColor: Colors.brown,
            isMultiline: true,
          ),
      ],
    );
  }

  Widget _buildCustomerInfo() {
    return BuildSummaryCardOrderDetails(
      title: 'معلومات العميل',
      icon: Icons.person_outline,
      isDarkMode: isDarkMode,
      children: [
        // الاسم مع أيقونة
        _buildInfoRowWithIcon(
          label: 'اسم العميل',
          value: orderDetails[0].userName  ?? 'غير معروف',
          icon: Icons.person,
          iconColor: Colors.blue,
        ),

        // رقم الهاتف مع أيقونة وزر الاتصال
        _buildPhoneRow(),

        // البريد الإلكتروني مع أيقونة وزر الإرسال
        if (orderDetails[0].userName != null )
          _buildEmailRow(),

        // رقم العميل
        _buildInfoRowWithIcon(
          label: 'رقم العميل',
          value: order.ordersUsersid?.toString() ?? 'غير معروف',
          icon: Icons.badge,
          iconColor: Colors.grey,
        ),
      ],
    );
  }

  Widget _buildPhoneRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.phone,
                  color: Colors.blue,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'رقم الهاتف',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    orderDetails[0].userPhone?? 'غير معروف',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // if (orderDetails[0].userPhone != null )
          //   Container(
          //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //     decoration: BoxDecoration(
          //       color: Colors.green.withOpacity(0.1),
          //       borderRadius: BorderRadius.circular(20),
          //       border: Border.all(color: Colors.green.withOpacity(0.3)),
          //     ),
          //     child: Row(
          //       children: [
          //         Icon(
          //           Icons.call,
          //           color: Colors.green,
          //           size: 16,
          //         ),
          //         const SizedBox(width: 4),
          //         Text(
          //           'اتصال',
          //           style: TextStyle(
          //             color: Colors.green,
          //             fontSize: 12,
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
        ],
      ),
    );
  }

  Widget _buildEmailRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.email,
                  color: Colors.red,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'البريد الإلكتروني',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    orderDetails[0].userEmail!,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Container(
          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //   decoration: BoxDecoration(
          //     color: Colors.red.withOpacity(0.1),
          //     borderRadius: BorderRadius.circular(20),
          //     border: Border.all(color: Colors.red.withOpacity(0.3)),
          //   ),
          //   child: Row(
          //     children: [
          //       Icon(
          //         Icons.send,
          //         color: Colors.red,
          //         size: 16,
          //       ),
          //       const SizedBox(width: 4),
          //       Text(
          //         'إرسال',
          //         style: TextStyle(
          //           color: Colors.red,
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildDeliveryInfo() {
    return BuildSummaryCardOrderDetails(
      title: 'معلومات التوصيل',
      icon: Icons.local_shipping_outlined,
      isDarkMode: isDarkMode,
      children: [
        // العنوان الكامل
        if (orderDetails[0].deliveryFullAddress != null && orderDetails[0].deliveryFullAddress!.isNotEmpty)
          _buildInfoRowWithIcon(
            label: 'العنوان الكامل',
            value: orderDetails[0].deliveryFullAddress!,
            icon: Icons.location_on,
            iconColor: Colors.red,
            isMultiline: true,
          ),

        // تفاصيل العنوان
        Row(
          children: [
            // المدينة
            if (orderDetails[0].deliveryCity != null && orderDetails[0].deliveryCity!.isNotEmpty)
              Expanded(
                child: _buildInfoRowWithIcon(
                  label: 'المدينة',
                  value: orderDetails[0].deliveryCity!,
                  icon: Icons.location_city,
                  iconColor: Colors.blue,
                ),
              ),

            // الشارع
            if (orderDetails[0].deliveryStreet != null && orderDetails[0].deliveryStreet!.isNotEmpty)
              Expanded(
                child: _buildInfoRowWithIcon(
                  label: 'الشارع',
                  value: orderDetails[0].deliveryStreet!,
                  icon: Icons.streetview,
                  iconColor: Colors.green,
                ),
              ),
          ],
        ),

        // اسم الموقع
        if (orderDetails[0].deliveryLocationName != null && orderDetails[0].deliveryLocationName!.isNotEmpty)
          _buildInfoRowWithIcon(
            label: 'اسم الموقع',
            value: orderDetails[0].deliveryLocationName!,
            icon: Icons.place,
            iconColor: Colors.purple,
          ),

        // هاتف التوصيل
        if (orderDetails[0].deliveryPhone != null && orderDetails[0].deliveryPhone!.isNotEmpty)
          _buildInfoRowWithIcon(
            label: 'هاتف التوصيل',
            value: orderDetails[0].deliveryPhone!,
            icon: Icons.phone_android,
            iconColor: Colors.orange,
          ),
      ],
    );
  }

  Widget _buildOrderStatusAndPayment() {
    return BuildSummaryCardOrderDetails(
      title: 'حالة الطلب والدفع',
      icon: Icons.payment,
      isDarkMode: isDarkMode,
      children: [
        // حالة الطلب مع شريط ملون
        _buildStatusIndicator(),

        const SizedBox(height: 16),

        // طريقة الدفع
        _buildPaymentMethod(),
      ],
    );
  }

  Widget _buildStatusIndicator() {
    Color statusColor = _getStatusColor(order.ordersStatus ?? -1);
    String statusText = _getStatusText(order.ordersStatus ?? -1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getStatusIcon(order.ordersStatus ?? -1),
                    color: statusColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'حالة الطلب',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // شريط تقدم الحالة
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Text(
                _getStatusProgress(order.ordersStatus ?? -1),
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // خط التقدم
        LinearProgressIndicator(
          value: _getStatusProgressValue(order.ordersStatus ?? -1),
          backgroundColor: isDarkMode ? Colors.grey[700] : Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(statusColor),
          minHeight: 4,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }

  Widget _buildPaymentMethod() {
    String paymentText = _getPaymentMethodText(order.ordersPaymentmethod ?? 0);
    Color paymentColor = _getPaymentMethodColor(order.ordersPaymentmethod ?? 0);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: paymentColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getPaymentMethodIcon(order.ordersPaymentmethod ?? 0),
            color: paymentColor,
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'طريقة الدفع',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              Text(
                paymentText,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
        if (order.ordersPaymentmethod == 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.withOpacity(0.3)),
            ),
            child: Text(
              'عند الاستلام',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPriceDetails() {
    return BuildSummaryCardOrderDetails(
      title: 'تفاصيل السعر',
      icon: Icons.receipt_long_outlined,
      isDarkMode: isDarkMode,
      children: [
        BuildPriceItemSummaryTabOrderDetails(
          label: 'المجموع الفرعي قبل الخصم',
          amount: orderSubtotal,
          isDarkMode: isDarkMode,
        ),

        if (orderDiscount > 0)
          BuildPriceItemSummaryTabOrderDetails(
            label: 'الخصم',
            amount: -orderDiscount,
            isDiscount: true,
            isDarkMode: isDarkMode,
          ),

        if (deliveryPrice > 0)
          BuildPriceItemSummaryTabOrderDetails(
            label: 'رسوم التوصيل',
            amount: deliveryPrice,
            isDarkMode: isDarkMode,
          ),

        if (taxAmount > 0)
          BuildPriceItemSummaryTabOrderDetails(
            label: 'الضريبة',
            amount: taxAmount,
            isDarkMode: isDarkMode,
          ),

        const Divider(height: 20),

        BuildPriceItemSummaryTabOrderDetails(
          label: 'السعر الأجمالي بعد الخصم',
          amount: orderTotal,
          isTotal: true,
          isDarkMode: isDarkMode,
        ),

        const SizedBox(height: 16),

        // معلومات إضافية
        if (order.ordersPricedelivrey != null && order.ordersPricedelivrey! > 0)
          _buildInfoRowWithIcon(
            label: 'سعر التوصيل الأصلي',
            value: '${order.ordersPricedelivrey!.toStringAsFixed(2)} JD',
            icon: Icons.money,
            iconColor: Colors.green,
          ),

        if (order.taxAmount != null && order.taxAmount! > 0)
          _buildInfoRowWithIcon(
            label: 'نسبة الضريبة',
            value: '${((order.taxAmount! / orderSubtotal) * 100).toStringAsFixed(1)}%',
            icon: Icons.percent,
            iconColor: Colors.blue,
          ),
      ],
    );
  }

  // دالة مساعدة لعرض الصف مع أيقونة
  Widget _buildInfoRowWithIcon({
    required String label,
    required String value,
    required IconData icon,
    required Color iconColor,
    bool isImportant = false,
    bool isMultiline = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: isMultiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                if (isMultiline)
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isImportant ? FontWeight.bold : FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  )
                else
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isImportant ? FontWeight.bold : FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // دوال مساعدة
  String _formatDateTime(String dateTime) {
    try {
      DateTime date = DateTime.parse(dateTime);
      return DateFormat('dd/MM/yyyy - hh:mm a').format(date);
    } catch (e) {
      return dateTime;
    }
  }

  String _getOrderTypeText(int type) {
    switch (type) {
      case 0: return 'توصيل';
      case 1: return 'استلام من المتجر';
      default: return 'غير محدد';
    }
  }

  String _getDeliveryTimeText(int time) {
    switch (time) {
      case 1: return '8am - 12pm';
      case 2: return '12pm - 4pm';
      case 3: return '4pm - 8pm';
      default: return 'في اي وقت';
    }
  }

  Color _getStatusColor(int status) {
    switch (status) {
      case -1: return Colors.orange;
      case 0: return Colors.blue;
      case 1: return Colors.purple;
      case 2: return Colors.green;
      case 3: return Colors.red;
      default: return Colors.grey;
    }
  }

  String _getStatusText(int status) {
    switch (status) {
      case -1: return '⏳ في انتظار الموافقة';
      case 0: return '🔧 قيد التنفيذ';
      case 1: return '🚚 في الطريق';
      case 2: return '✅ تم التسليم';
      case 3: return '❌ ملغي';
      default: return '❓ غير معروف';
    }
  }

  IconData _getStatusIcon(int status) {
    switch (status) {
      case -1: return Icons.access_time;
      case 0: return Icons.build;
      case 1: return Icons.local_shipping;
      case 2: return Icons.check_circle;
      case 3: return Icons.cancel;
      default: return Icons.help_outline;
    }
  }

  String _getStatusProgress(int status) {
    switch (status) {
      case -1: return 'المرحلة 1/4';
      case 0: return 'المرحلة 2/4';
      case 1: return 'المرحلة 3/4';
      case 2: return 'مكتمل 4/4';
      case 3: return 'ملغي';
      default: return 'غير معروف';
    }
  }

  double _getStatusProgressValue(int status) {
    switch (status) {
      case -1: return 0.25;
      case 0: return 0.5;
      case 1: return 0.75;
      case 2: return 1.0;
      case 3: return 0.0;
      default: return 0.0;
    }
  }

  String _getPaymentMethodText(int method) {
    switch (method) {
      case 0: return 'دفع عند الاستلام';
      case 1: return 'الدفع إلكتروني';
      default: return 'غير محدد';
    }
  }

  Color _getPaymentMethodColor(int method) {
    switch (method) {
      case 0: return Colors.orange;
      case 1: return Colors.green;
      case 2: return Colors.blue;
      default: return Colors.grey;
    }
  }

  IconData _getPaymentMethodIcon(int method) {
    switch (method) {
      case 0: return Icons.money;
      case 1: return Icons.credit_card;
      case 2: return Icons.account_balance;
      default: return Icons.payment;
    }
  }
}