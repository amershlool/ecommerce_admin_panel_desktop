class OrdersStatistics {
  final int totalOrders;
  final int pendingOrders;
  final int inProgressOrders;
  final int inTheWayOrders;
  final int completedOrders;
  final int cancelledOrders;
  final double totalRevenue;
  final double monthlyRevenue;
  final double dailyRevenue;
  final double averageOrderValue;
  final Map<String, int> statusDistribution;
  final List<DailyRevenue> dailyRevenues;
  final List<CategoryStats> topCategories;
  final List<BestSellingProduct> bestSellingProducts;

  OrdersStatistics({
    required this.totalOrders,
    required this.pendingOrders,
    required this.inProgressOrders,
    required this.inTheWayOrders,
    required this.completedOrders,
    required this.cancelledOrders,
    required this.totalRevenue,
    required this.monthlyRevenue,
    required this.dailyRevenue,
    required this.averageOrderValue,
    required this.statusDistribution,
    required this.dailyRevenues,
    required this.topCategories,
    required this.bestSellingProducts,
  });

  // إنشاء إحصائيات أولية
  factory OrdersStatistics.initial() {
    return OrdersStatistics(
      totalOrders: 0,
      pendingOrders: 0,
      inProgressOrders: 0,
      inTheWayOrders: 0,
      completedOrders: 0,
      cancelledOrders: 0,
      totalRevenue: 0,
      monthlyRevenue: 0,
      dailyRevenue: 0,
      averageOrderValue: 0,
      statusDistribution: {
        'في انتظار الموافقة': 0,
        'قيد التنفيذ': 0,
        'في الطريق': 0,
        'تم الاستلام': 0,
        'ملغية': 0,
      },
      dailyRevenues: [],
      topCategories: [],
      bestSellingProducts: [],
    );
  }

  factory OrdersStatistics.fromJson(Map<String, dynamic> json) {
    return OrdersStatistics(
      totalOrders: json['total_orders'] ?? 0,
      pendingOrders: json['pending_orders'] ?? 0,
      inProgressOrders: json['in_progress_orders'] ?? 0,
      inTheWayOrders: json['in_the_way_orders'] ?? 0,
      completedOrders: json['completed_orders'] ?? 0,
      cancelledOrders: json['cancelled_orders'] ?? 0,
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
      monthlyRevenue: (json['monthly_revenue'] ?? 0).toDouble(),
      dailyRevenue: (json['daily_revenue'] ?? 0).toDouble(),
      averageOrderValue: (json['average_order_value'] ?? 0).toDouble(),
      statusDistribution: Map<String, int>.from(json['status_distribution'] ?? {}),
      dailyRevenues: (json['daily_revenues'] as List? ?? [])
          .map((e) => DailyRevenue.fromJson(e))
          .toList(),
      topCategories: (json['top_categories'] as List? ?? [])
          .map((e) => CategoryStats.fromJson(e))
          .toList(),
      bestSellingProducts: (json['best_selling_products'] as List? ?? [])
          .map((e) => BestSellingProduct.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_orders': totalOrders,
      'pending_orders': pendingOrders,
      'in_progress_orders': inProgressOrders,
      'in_the_way_orders': inTheWayOrders,
      'completed_orders': completedOrders,
      'cancelled_orders': cancelledOrders,
      'total_revenue': totalRevenue,
      'monthly_revenue': monthlyRevenue,
      'daily_revenue': dailyRevenue,
      'average_order_value': averageOrderValue,
      'status_distribution': statusDistribution,
      'daily_revenues': dailyRevenues.map((e) => e.toJson()).toList(),
      'top_categories': topCategories.map((e) => e.toJson()).toList(),
      'best_selling_products': bestSellingProducts.map((e) => e.toJson()).toList(),
    };
  }
}

class DailyRevenue {
  final String date;
  final double revenue;
  final int ordersCount;

  DailyRevenue({
    required this.date,
    required this.revenue,
    required this.ordersCount,
  });

  factory DailyRevenue.fromJson(Map<String, dynamic> json) {
    return DailyRevenue(
      date: json['date'] ?? '',
      revenue: (json['revenue'] ?? 0).toDouble(),
      ordersCount: json['orders_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'revenue': revenue,
      'orders_count': ordersCount,
    };
  }
}

class CategoryStats {
  final String categoryName;
  final int ordersCount;
  final double totalRevenue;

  CategoryStats({
    required this.categoryName,
    required this.ordersCount,
    required this.totalRevenue,
  });

  factory CategoryStats.fromJson(Map<String, dynamic> json) {
    return CategoryStats(
      categoryName: json['category_name'] ?? '',
      ordersCount: json['orders_count'] ?? 0,
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_name': categoryName,
      'orders_count': ordersCount,
      'total_revenue': totalRevenue,
    };
  }
}

class BestSellingProduct {
  final String productName;
  final int quantitySold;
  final double totalRevenue;

  BestSellingProduct({
    required this.productName,
    required this.quantitySold,
    required this.totalRevenue,
  });

  factory BestSellingProduct.fromJson(Map<String, dynamic> json) {
    return BestSellingProduct(
      productName: json['product_name'] ?? '',
      quantitySold: json['quantity_sold'] ?? 0,
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_name': productName,
      'quantity_sold': quantitySold,
      'total_revenue': totalRevenue,
    };
  }
}