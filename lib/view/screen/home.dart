import 'package:adminluxeaura/controller/home_controller.dart';
import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_customers_tab.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_dashboard_tab.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_main_tabs.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_marketing_tab.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_orders_tab.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_products_tab.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_settings_tab.dart';
import 'package:adminluxeaura/view/widget/quickActionsFab/build_quick_actions_fab.dart';
import 'package:adminluxeaura/view/widget/quickActionsFab/show_quick_actions_menu.dart';
import 'package:adminluxeaura/view/widget/sidebar/build_sidebar.dart';
import 'package:adminluxeaura/view/widget/statsGrid/build_stats_grid.dart';
import 'package:adminluxeaura/view/widget/topAppbar/build_top_appBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  // متغيرات التحكم الأساسية
  late TabController _mainTabController;
  late TabController _productsTabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  // حالة التطبيق

  // محاكاة البيانات
  final List<Map<String, dynamic>> _recentOrders = [
    {
      'id': '#ORD-7841',
      'customer': 'Ahmed Ali',
      'amount': 245.99,
      'status': -1,
      'date': 'Today, 10:30 AM',
    },
    {
      'id': '#ORD-7840',
      'customer': 'Sarah Mohammed',
      'amount': 129.50,
      'status': 0,
      'date': 'Today, 09:15 AM',
    },
    {
      'id': '#ORD-7839',
      'customer': 'Omar Hassan',
      'amount': 89.99,
      'status': 1,
      'date': 'Yesterday',
    },
    {
      'id': '#ORD-7838',
      'customer': 'Fatima Khalid',
      'amount': 320.00,
      'status': 2,
      'date': '2 days ago',
    },
    {
      'id': '#ORD-7837',
      'customer': 'Khalid Saleh',
      'amount': 56.75,
      'status': 3,
      'date': '3 days ago',
    },
  ];

  final List<Map<String, dynamic>> _topProducts = [
    {
      'name': 'iPhone 14 Pro',
      'category': 'Electronics',
      'sales': 245,
      'stock': 42,
      'price': 1299.99,
    },
    {
      'name': 'Nike Air Max',
      'category': 'Shoes',
      'sales': 189,
      'stock': 15,
      'price': 129.99,
    },
    {
      'name': 'Samsung QLED TV',
      'category': 'Electronics',
      'sales': 87,
      'stock': 8,
      'price': 1499.99,
    },
    {
      'name': 'Leather Jacket',
      'category': 'Fashion',
      'sales': 156,
      'stock': 23,
      'price': 199.99,
    },
    {
      'name': 'Coffee Machine',
      'category': 'Home Appliances',
      'sales': 92,
      'stock': 12,
      'price': 299.99,
    },
  ];

  final List<Map<String, dynamic>> _recentCustomers = [
    {
      'name': 'Mohammed Ahmed',
      'email': 'm.ahmed@email.com',
      'orders': 12,
      'joined': '2 days ago',
    },
    {
      'name': 'Layla Hassan',
      'email': 'layla.h@email.com',
      'orders': 5,
      'joined': '1 week ago',
    },
    {
      'name': 'Yousef Omar',
      'email': 'yousef.o@email.com',
      'orders': 23,
      'joined': '3 weeks ago',
    },
    {
      'name': 'Noura Khalid',
      'email': 'n.khalid@email.com',
      'orders': 8,
      'joined': '1 month ago',
    },
    {
      'name': 'Faisal Ali',
      'email': 'faisal.a@email.com',
      'orders': 31,
      'joined': '2 months ago',
    },
  ];
  final List<Map<String, dynamic>> activities = [
    {
      'action': 'طلب جديد',
      'details': 'تم استلام طلب #ORD-7841',
      'time': 'منذ 10 دقائق',
      'user': 'Ahmed Ali',
    },
    {
      'action': 'منتج جديد',
      'details': 'تم إضافة iPhone 14 Pro',
      'time': 'منذ ساعة',
      'user': 'Sarah Manager',
    },
    {
      'action': 'تحديث السعر',
      'details': 'تم تحديث سعر Nike Air Max',
      'time': 'منذ 3 ساعات',
      'user': 'Omar Admin',
    },
    {
      'action': 'تسجيل عميل',
      'details': 'عميل جديد: Mohammed Ahmed',
      'time': 'منذ 5 ساعات',
      'user': 'System',
    },
  ];

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 6, vsync: this);
    _productsTabController = TabController(length: 6, vsync: this);

    // إضافة مستمع لتغيرات التبويب
    _mainTabController.addListener(_handleTabChange);

    // تهيئة النظام
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  void _handleTabChange() {
    if (_mainTabController.indexIsChanging) {
      // تحديث حالة التبويب في الـ Controller
      Get.find<HomeControllerImp>().changeTab(_mainTabController.index);
    }
  }

  @override
  void dispose() {
    // إزالة المستمع قبل التخلص من الـ Controller
    _mainTabController.removeListener(_handleTabChange);
    _mainTabController.dispose();
    _productsTabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ItemControllerImp itemControllerImp = Get.find();
    final OrdersController  ordersController = Get.find();
    final UsersManagementControllerImp  usersManagementControllerImp = Get.find();

    return GetBuilder<HomeControllerImp>(
        builder: (homeControllerImp) {
          // مزامنة حالة الـ TabController مع حالة HomeController
          if (_mainTabController.index != homeControllerImp.currentTabIndex) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (homeControllerImp.currentTabIndex < _mainTabController.length) {
                _mainTabController.animateTo(homeControllerImp.currentTabIndex);
              }
            });
          }

          return Scaffold(
            key: _scaffoldKey,
            backgroundColor: homeControllerImp.isDarkMode
                ? Colors.grey[900]
                : Colors.grey[50],
            body: Row(
              children: [
                // الشريط الجانبي
                BuildSidebar(isDarkMode: homeControllerImp.isDarkMode),

                // المحتوى الرئيسي
                Expanded(
                  child: Column(
                    children: [
                      // شريط الأدوات العلوي
                      BuildTopAppbar(isDarkMode: homeControllerImp.isDarkMode),

                      // المحتوى الرئيسي
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 24, ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // بطاقات الإحصائيات
                              BuildStatsGrid(
                                totalRevenue: "4787.65",
                                totalOrders: ordersController.allOrders.length.toString() ,
                                totalProducts: "${itemControllerImp.data.length}",
                                totalCustomers: usersManagementControllerImp.usersList.length.toString(),
                              ),


                              // علامات التبويب الرئيسية
                              BuildMainTabs(
                                mainTabController: _mainTabController,
                                isDarkMode: homeControllerImp.isDarkMode,
                              ),

                              // محتوى علامات التبويب
                              Expanded(
                                child: TabBarView(
                                  controller: _mainTabController,
                                  children: [
                                    BuildDashboardTab(
                                      recentOrders: _recentOrders,
                                      topProducts: _topProducts,
                                      isDarkMode: homeControllerImp.isDarkMode,
                                      recentCustomers: _recentCustomers,
                                      activities: activities,
                                    ),
                                    BuildProductsTab(
                                      isDarkMode: homeControllerImp.isDarkMode,
                                      productsTabController: _productsTabController,
                                    ),
                                    OrdersTab(isDarkMode: homeControllerImp.isDarkMode),
                                    BuildCustomersTab(isDarkMode: homeControllerImp.isDarkMode),
                                    BuildMarketingTab(isDarkMode: homeControllerImp.isDarkMode),
                                    BuildSettingsTab(isDarkMode: homeControllerImp.isDarkMode),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // زر الإضافة السريع
            floatingActionButton: BuildQuickActionsFab(
              isDarkMode: homeControllerImp.isDarkMode,
              onPressed: () {
                Get.dialog(
                    useSafeArea: true,
                    ShowQuickActionsMenu(isDarkMode: homeControllerImp.isDarkMode)
                );
              },
            ),
          );
        }
    );
  }
}