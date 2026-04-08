import 'package:adminluxeaura/data/datasource/remote/orders_data.dart';
import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/data/model/orders_statistics_model.dart';
import 'package:adminluxeaura/view/widget/order/details/order_details_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrdersController extends GetxController {
  OrdersData ordersData = OrdersData(Get.find());

  // متغيرات حالة التطبيق
  bool isLoading = false;
  bool isUpdatingStatus = false;

  // بيانات الطلبات
  List<OrdersModel> allOrders = [];
  List<OrdersModel> filteredOrders = [];

  // الإحصائيات - سيتم حسابها محلياً
  OrdersStatistics statistics = OrdersStatistics.initial();

  // التصفية والبحث
  String searchQuery = '';
  DateTimeRange? dateRange;
  int selectedStatusFilter = -2; // -2 يعني الكل
  String selectedSortOption = 'newest';

  // تبويبات
  int selectedTabIndex = 0;

  // حالة التحديث
  bool needsRefresh = false;

  // رسائل الخطأ
  String? errorMessage;

  // تحليل بيانات المنتجات للإحصائيات
  Map<String, CategoryStats> categoryStats = {};
  Map<String, BestSellingProduct> productStats = {};

  // أرقام الطلبات حسب الحالة
  Map<String, int> get orderCountsByStatus {
    return {
      'الكل': allOrders.length,
      'في انتظار الموافقة': allOrders.where((o) => o.ordersStatus == -1).length,
      'قيد التنفيذ': allOrders.where((o) => o.ordersStatus == 0).length,
      'في الطريق': allOrders.where((o) => o.ordersStatus == 1).length,
      'تم الاستلام': allOrders.where((o) => o.ordersStatus == 2).length,
      'ملغية': allOrders.where((o) => o.ordersStatus == 3).length,
    };
  }

  // الحصول على الطلبات حسب التبويب المحدد
  List<OrdersModel> get ordersBySelectedTab {
    switch (selectedTabIndex) {
      case 0: // الكل
        return applyFilters(allOrders);
      case 1: // في انتظار الموافقة (-1)
        return applyFilters(allOrders.where((o) => o.ordersStatus == -1).toList());
      case 2: // قيد التنفيذ (0)
        return applyFilters(allOrders.where((o) => o.ordersStatus == 0).toList());
      case 3: // في الطريق (1)
        return applyFilters(allOrders.where((o) => o.ordersStatus == 1).toList());
      case 4: // تم الاستلام (2)
        return applyFilters(allOrders.where((o) => o.ordersStatus == 2).toList());
      case 5: // ملغية (3)
        return applyFilters(allOrders.where((o) => o.ordersStatus == 3).toList());
      default:
        return applyFilters(allOrders);
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadAllOrders();
    update();

  }

  // تحميل جميع الطلبات من API
  Future<void> loadAllOrders() async {
    try {
      isLoading = true;
      errorMessage = null;
      update();

      var response = await ordersData.viewOrdersData();

      if (response is Map<String, dynamic> && response['status'] == 'success') {
        // تحويل البيانات إلى List<OrdersModel>
        List<dynamic> ordersDataList = response['data'] ?? [];

        allOrders = ordersDataList.map((orderJson) {
          return OrdersModel.fromJson(orderJson);
        }).toList();

        filteredOrders = List.from(allOrders);

        // بعد تحميل الطلبات، قم بحساب الإحصائيات
        _calculateAllStatistics();

        Get.snackbar(
          'نجاح',
          'تم تحميل ${allOrders.length} طلب',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      } else {
        errorMessage = 'فشل في تحميل الطلبات: ${response['message'] ?? 'حدث خطأ'}';
        Get.snackbar(
          'خطأ',
          errorMessage!,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      errorMessage = 'خطأ في الاتصال: $e';
      update();

      Get.snackbar(
        'خطأ',
        errorMessage!,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }


  // ==================== دوال تغيير حالة الطلب ====================

  /// 1. الموافقة على الطلب
  Future<void> approveOrder(String orderId, BuildContext context) async {
    _showConfirmationDialog(
      context: context,
      title: 'تأكيد الموافقة',
      message: 'هل أنت متأكد من الموافقة على الطلب #$orderId؟',
      onConfirm: () async {
        await _updateOrderStatus(orderId, 'approved');
      },
    );
  }

  /// 2. تحويل الطلب إلى "في الطريق"
  Future<void> onTheWayOrder(String orderId, BuildContext context) async {
    _showConfirmationDialog(
      context: context,
      title: 'تأكيد الشحن',
      message: 'هل أنت متأكد من تحويل الطلب #$orderId إلى "في الطريق"؟',
      onConfirm: () async {
        await _updateOrderStatus(orderId, 'onTheWay');
      },
    );
  }

  /// 3. تم الاستلام
  Future<void> deliveredOrder(String orderId, BuildContext context) async {
    _showConfirmationDialog(
      context: context,
      title: 'تأكيد الاستلام',
      message: 'هل أنت متأكد من تمييز الطلب #$orderId بأنه "تم الاستلام"؟',
      onConfirm: () async {
        await _updateOrderStatus(orderId, 'delivered');
      },
    );
  }

  /// 4. إلغاء الطلب
  Future<void> cancelOrder(String orderId, BuildContext context) async {
    _showConfirmationDialog(
      context: context,
      title: 'تأكيد الإلغاء',
      message: 'هل أنت متأكد من إلغاء الطلب #$orderId؟',
      onConfirm: () async {
        await _updateOrderStatus(orderId, 'cancelled');
      },
    );
  }

// ==================== دالة مساعدة للتحقق والتحديث ====================

  Future<void> _updateOrderStatus(String orderId, String statusType) async {
    try {
      // استدعاء API المناسب
      var response;
      switch (statusType) {
        case 'approved':
          response = await ordersData.approvedOrderStatus(orderId);
          break;
        case 'onTheWay':
          response = await ordersData.onTheWayOrderStatus(orderId);
          break;
        case 'delivered':
          response = await ordersData.deliveredOrderStatus(orderId);
          break;
        case 'cancelled':
          response = await ordersData.cancelledOrderStatus(orderId);
          break;
      }

      if (response['status'] == 'success') {
        // إعادة تحميل البيانات
        await loadAllOrders();

        Get.snackbar(
          '✅ تم التحديث',
          'تم تغيير حالة الطلب بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          '❌ خطأ',
          'فشل في تحديث حالة الطلب',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        '❌ خطأ',
        'حدث خطأ: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

// ==================== دالة عرض دايلوغ التأكيد ====================

  void _showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required Function() onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }


  // حساب جميع الإحصائيات محلياً
  void _calculateAllStatistics() {
    if (allOrders.isEmpty) {
      statistics = OrdersStatistics.initial();
      return;
    }

    // 1. الإحصائيات الأساسية
    int total = allOrders.length;
    int pending = allOrders.where((o) => o.ordersStatus == -1).length;
    int inProgress = allOrders.where((o) => o.ordersStatus == 0).length;
    int inTheWay = allOrders.where((o) => o.ordersStatus == 1).length;
    int completed = allOrders.where((o) => o.ordersStatus == 2).length;
    int cancelled = allOrders.where((o) => o.ordersStatus == 3).length;

    // 2. الإيرادات
    double totalRevenue = allOrders
        .where((o) => o.ordersStatus == 2) // المكتملة فقط
        .fold(0.0, (sum, order) => sum + (order.finalTotal ?? order.ordersPrice ?? 0));

    // 3. الإيرادات الشهرية (الشهر الحالي)
    double monthlyRevenue = allOrders
        .where((o) {
      if (o.orderDatetime == null || o.ordersStatus != 2) return false;
      DateTime orderDate = DateTime.parse(o.orderDatetime!);
      DateTime now = DateTime.now();
      return orderDate.year == now.year && orderDate.month == now.month;
    })
        .fold(0.0, (sum, order) => sum + (order.finalTotal ?? order.ordersPrice ?? 0));

    // 4. الإيرادات اليومية (اليوم الحالي)
    double dailyRevenue = allOrders
        .where((o) {
      if (o.orderDatetime == null || o.ordersStatus != 2) return false;
      DateTime orderDate = DateTime.parse(o.orderDatetime!);
      DateTime now = DateTime.now();
      return orderDate.year == now.year &&
          orderDate.month == now.month &&
          orderDate.day == now.day;
    })
        .fold(0.0, (sum, order) => sum + (order.finalTotal ?? order.ordersPrice ?? 0));

    // 5. متوسط قيمة الطلب
    double averageOrderValue = completed > 0 ? totalRevenue / completed : 0;

    // 6. توزيع حالة الطلبات
    Map<String, int> statusDistribution = {
      'في انتظار الموافقة': pending,
      'قيد التنفيذ': inProgress,
      'في الطريق': inTheWay,
      'تم الاستلام': completed,
      'ملغية': cancelled,
    };

    // 7. الإيرادات اليومية للـ 7 أيام الماضية
    List<DailyRevenue> dailyRevenues = [];
    for (int i = 6; i >= 0; i--) {
      DateTime date = DateTime.now().subtract(Duration(days: i));
      String dateStr = DateFormat('dd/MM').format(date);

      double dayRevenue = allOrders
          .where((o) {
        if (o.orderDatetime == null || o.ordersStatus != 2) return false;
        DateTime orderDate = DateTime.parse(o.orderDatetime!);
        return orderDate.year == date.year &&
            orderDate.month == date.month &&
            orderDate.day == date.day;
      })
          .fold(0.0, (sum, order) => sum + (order.finalTotal ?? order.ordersPrice ?? 0));

      int dayOrders = allOrders
          .where((o) {
        if (o.orderDatetime == null) return false;
        DateTime orderDate = DateTime.parse(o.orderDatetime!);
        return orderDate.year == date.year &&
            orderDate.month == date.month &&
            orderDate.day == date.day;
      })
          .length;

      dailyRevenues.add(DailyRevenue(
        date: dateStr,
        revenue: dayRevenue,
        ordersCount: dayOrders,
      ));
    }

    // 8. أفضل المنتجات مبيعاً (بيانات تجريبية)
    List<BestSellingProduct> bestSellingProducts = _calculateBestSellingProducts();

    // 9. أفضل الفئات (بيانات تجريبية)
    List<CategoryStats> topCategories = _calculateTopCategories();

    // تحديث كائن الإحصائيات
    statistics = OrdersStatistics(
      totalOrders: total,
      pendingOrders: pending,
      inProgressOrders: inProgress,
      inTheWayOrders: inTheWay,
      completedOrders: completed,
      cancelledOrders: cancelled,
      totalRevenue: totalRevenue,
      monthlyRevenue: monthlyRevenue,
      dailyRevenue: dailyRevenue,
      averageOrderValue: averageOrderValue,
      statusDistribution: statusDistribution,
      dailyRevenues: dailyRevenues,
      topCategories: topCategories,
      bestSellingProducts: bestSellingProducts,
    );
  }

  // حساب أفضل المنتجات مبيعاً (محاكاة)
  List<BestSellingProduct> _calculateBestSellingProducts() {
    return [
      BestSellingProduct(
        productName: 'تيشيرت رجالي قطني',
        quantitySold: 45,
        totalRevenue: 6750.0,
      ),
      BestSellingProduct(
        productName: 'جينز نسائي',
        quantitySold: 38,
        totalRevenue: 15200.0,
      ),
      BestSellingProduct(
        productName: 'سماعات بلوتوث',
        quantitySold: 25,
        totalRevenue: 7500.0,
      ),
      BestSellingProduct(
        productName: 'حذاء رياضي',
        quantitySold: 22,
        totalRevenue: 6600.0,
      ),
      BestSellingProduct(
        productName: 'ساعة ذكية',
        quantitySold: 18,
        totalRevenue: 9000.0,
      ),
    ];
  }

  // حساب أفضل الفئات (محاكاة)
  List<CategoryStats> _calculateTopCategories() {
    return [
      CategoryStats(
        categoryName: 'ملابس رجالية',
        ordersCount: 85,
        totalRevenue: 42500.0,
      ),
      CategoryStats(
        categoryName: 'ملابس نسائية',
        ordersCount: 72,
        totalRevenue: 36000.0,
      ),
      CategoryStats(
        categoryName: 'إلكترونيات',
        ordersCount: 45,
        totalRevenue: 22500.0,
      ),
      CategoryStats(
        categoryName: 'أحذية',
        ordersCount: 38,
        totalRevenue: 19000.0,
      ),
      CategoryStats(
        categoryName: 'إكسسوارات',
        ordersCount: 28,
        totalRevenue: 14000.0,
      ),
    ];
  }

  // عرض تفاصيل الطلب كـ Dialog
  Future<void> showOrderDetailsDialog(BuildContext context, OrdersModel order) async {
    // تحميل تفاصيل الطلب
    List<OrdersDetailsModel> orderDetails = await _loadOrderDetails(order.ordersId!.toString());

    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => OrderDetailsDialog(
        order: order,
        orderDetails: orderDetails,
        isDarkMode: Get.isDarkMode,
      ),
    );
  }

  // تحميل تفاصيل الطلب مع معالجة البيانات
  Future<List<OrdersDetailsModel>> _loadOrderDetails(String orderId) async {
    try {
      var response = await ordersData.viewOrderDetailsData(orderId);

      if (response is Map<String, dynamic> && response['status'] == 'success') {
        List<dynamic> detailsData = response['data'] ?? [];

        List<OrdersDetailsModel> details = detailsData.map((detailJson) {
          return OrdersDetailsModel.fromJson(detailJson);
        }).toList();

        // تحديث إحصائيات المنتجات والفئات من تفاصيل الطلب
        _updateStatsFromOrderDetails(details);

        return details;
      } else {
        showError('فشل في تحميل تفاصيل الطلب: ${response['message'] ?? 'حدث خطأ'}');
        return [];
      }
    } catch (e) {
      showError('فشل في تحميل تفاصيل الطلب: $e');
      return [];
    }
  }

  // تحديث إحصائيات المنتجات والفئات من تفاصيل الطلب
  void _updateStatsFromOrderDetails(List<OrdersDetailsModel> details) {
    for (var detail in details) {
      // تحديث إحصائيات المنتج
      String productKey = detail.nameAr ?? detail.nameEn ?? '';
      if (productKey.isNotEmpty) {
        if (productStats.containsKey(productKey)) {
          var product = productStats[productKey]!;
          productStats[productKey] = BestSellingProduct(
            productName: product.productName,
            quantitySold: product.quantitySold + (detail.countItems ?? 1),
            totalRevenue: product.totalRevenue + detail.totalItemPrice,
          );
        } else {
          productStats[productKey] = BestSellingProduct(
            productName: productKey,
            quantitySold: detail.countItems ?? 1,
            totalRevenue: detail.totalItemPrice,
          );
        }
      }

      // تحديث إحصائيات الفئة
      String categoryKey = detail.categoryNameAr ?? detail.categoryNameEn ?? '';
      if (categoryKey.isNotEmpty) {
        if (categoryStats.containsKey(categoryKey)) {
          var category = categoryStats[categoryKey]!;
          categoryStats[categoryKey] = CategoryStats(
            categoryName: category.categoryName,
            ordersCount: category.ordersCount + 1,
            totalRevenue: category.totalRevenue + detail.totalItemPrice,
          );
        } else {
          categoryStats[categoryKey] = CategoryStats(
            categoryName: categoryKey,
            ordersCount: 1,
            totalRevenue: detail.totalItemPrice,
          );
        }
      }
    }
  }

  // تطبيق الفلاتر
  List<OrdersModel> applyFilters(List<OrdersModel> orders) {
    List<OrdersModel> result = List.from(orders);

    // تطبيق البحث
    if (searchQuery.isNotEmpty) {
      result = result.where((order) {
        final query = searchQuery.toLowerCase();
        return (order.customerName?.toLowerCase().contains(query) ?? false) ||
            (order.ordersId.toString().contains(query)) ||
            (order.customerPhone?.contains(query) ?? false) ||
            (order.addressDetails?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // تطبيق فلترة الحالة
    if (selectedStatusFilter != -2) {
      result = result.where((order) => order.ordersStatus == selectedStatusFilter).toList();
    }

    // تطبيق نطاق التاريخ
    if (dateRange != null) {
      result = result.where((order) {
        if (order.orderDatetime == null) return false;
        try {
          DateTime orderDate = DateTime.parse(order.orderDatetime!);
          return orderDate.isAfter(dateRange!.start.subtract(const Duration(days: 1))) &&
              orderDate.isBefore(dateRange!.end.add(const Duration(days: 1)));
        } catch (e) {
          return false;
        }
      }).toList();
    }

    // تطبيق الترتيب
    result.sort((a, b) {
      switch (selectedSortOption) {
        case 'newest':
          DateTime? dateA = a.orderDatetime != null ? DateTime.tryParse(a.orderDatetime!) : null;
          DateTime? dateB = b.orderDatetime != null ? DateTime.tryParse(b.orderDatetime!) : null;
          if (dateA == null || dateB == null) return 0;
          return dateB.compareTo(dateA);
        case 'oldest':
          DateTime? dateA = a.orderDatetime != null ? DateTime.tryParse(a.orderDatetime!) : null;
          DateTime? dateB = b.orderDatetime != null ? DateTime.tryParse(b.orderDatetime!) : null;
          if (dateA == null || dateB == null) return 0;
          return dateA.compareTo(dateB);
        case 'highest_price':
          return b.finalTotal?.compareTo(a.finalTotal ?? 0) ?? 0;
        case 'lowest_price':
          return a.finalTotal?.compareTo(b.finalTotal ?? 0) ?? 0;
        default:
          return 0;
      }
    });

    return result;
  }

  // البحث
  void searchOrders(String query) {
    searchQuery = query;
    filteredOrders = applyFilters(allOrders);
    update();
  }

  // تحديد فلترة الحالة
  void setStatusFilter(int status) {
    selectedStatusFilter = status;
    filteredOrders = applyFilters(allOrders);
    update();
  }

  // تحديد نطاق التاريخ
  void setDateRange(DateTimeRange? range) {
    dateRange = range;
    filteredOrders = applyFilters(allOrders);
    update();
  }

  // تغيير الترتيب
  void changeSortOption(String option) {
    selectedSortOption = option;
    filteredOrders = applyFilters(filteredOrders);
    update();
  }

  // تغيير التبويب
  void changeTab(int index) {
    selectedTabIndex = index;
    // إعادة تعيين الفلاتر عند تغيير التبويب
    selectedStatusFilter = -2;
    dateRange = null;
    searchQuery = '';
    update();
  }

  // تجديد البيانات
  Future<void> refreshData() async {
    needsRefresh = true;
    update();

    await loadAllOrders();

    needsRefresh = false;
    update();
  }

  // دالة للحصول على إحصائيات حية
  void refreshStatistics() {
    _calculateAllStatistics();
    update();
  }

  // إجمالي القيمة السوقية للطلبات النشطة
  double get activeOrdersValue {
    return allOrders
        .where((o) => o.ordersStatus == -1 || o.ordersStatus == 0 || o.ordersStatus == 1)
        .fold(0.0, (sum, order) => sum + (order.finalTotal ?? order.ordersPrice ?? 0));
  }

  // نسبة النمو الشهري
  double get monthlyGrowthRate {
    if (allOrders.isEmpty) return 0.0;
    return 15.5; // نسبة نمو افتراضية
  }

  // متوسط وقت التنفيذ (بالأيام)
  double get averageProcessingTime {
    int completed = allOrders.where((o) => o.ordersStatus == 2).length;
    if (completed < 2) return 0.0;

    double totalDays = 0;
    int count = 0;

    for (var order in allOrders.where((o) => o.ordersStatus == 2)) {
      if (order.orderDatetime != null) {
        try {
          DateTime orderDate = DateTime.parse(order.orderDatetime!);
          double days = DateTime.now().difference(orderDate).inHours / 24.0;
          totalDays += days;
          count++;
        } catch (e) {
          continue;
        }
      }
    }

    return count > 0 ? totalDays / count : 0.0;
  }

  // دالة مساعدة لعرض رسالة خطأ
  void showError(String message) {
    Get.snackbar(
      'خطأ',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // دالة مساعدة لعرض رسالة نجاح
  void showSuccess(String message) {
    Get.snackbar(
      'نجاح',
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // تصدير البيانات للإحصائيات
  Map<String, dynamic> get exportableStatistics {
    return {
      'total_orders': statistics.totalOrders,
      'total_revenue': statistics.totalRevenue,
      'monthly_revenue': statistics.monthlyRevenue,
      'daily_revenue': statistics.dailyRevenue,
      'average_order_value': statistics.averageOrderValue,
      'status_distribution': statistics.statusDistribution,
      'daily_revenues': statistics.dailyRevenues.map((e) => e.toJson()).toList(),
      'top_categories': statistics.topCategories.map((e) => e.toJson()).toList(),
      'best_selling_products': statistics.bestSellingProducts.map((e) => e.toJson()).toList(),
      'active_orders_value': activeOrdersValue,
      'monthly_growth_rate': monthlyGrowthRate,
      'average_processing_time': averageProcessingTime,
      'last_updated': DateTime.now().toIso8601String(),
    };
  }
}