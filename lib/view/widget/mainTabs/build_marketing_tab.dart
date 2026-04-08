// lib/view/widget/mainTabs/build_marketing_tab.dart
import 'package:adminluxeaura/controller/marketing_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/marketing_model.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:adminluxeaura/view/widget/marketing/add_marketing_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildMarketingTab extends StatefulWidget {
  final bool isDarkMode;

  const BuildMarketingTab({super.key, required this.isDarkMode});

  @override
  State<BuildMarketingTab> createState() => _BuildMarketingTabState();
}

class _BuildMarketingTabState extends State<BuildMarketingTab> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  late MarketingControllerImp _controller;
  String _searchQuery = '';
  int _currentView = 0; // 0: Grid, 1: List

  @override
  void initState() {
    super.initState();
    _controller = Get.find<MarketingControllerImp>();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MarketingControllerImp>(
      builder: (controller) {
        final filteredAds = _filterAdvertisements(controller.advertisements);

        return Scaffold(
          body: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Section
                _buildHeaderSection(controller),

                // Statistics Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: _buildStatisticsCards(controller),
                ),

                // Search and Filter Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _buildSearchFilterBar(),
                ),

                // Advertisements Grid/List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _buildAdvertisementsView(controller, filteredAds),
                ),

                const SizedBox(height: 30), // مسافة نهائية للتمرير
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(MarketingControllerImp controller) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColor.primaryColor, Colors.purple.shade600],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.campaign, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'إدارة الإعلانات',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: widget.isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        'إدارة وعرض جميع الإعلانات الترويجية',
                        style: TextStyle(
                          fontSize: 14,
                          color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),

          Row(
            children: [
              // Refresh Button
              Container(
                decoration: BoxDecoration(
                  color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  onPressed: () {
                    controller.viewMarketing();
                    Get.snackbar(
                      'تم التحديث',
                      'تم تحديث قائمة الإعلانات',
                      backgroundColor: Colors.green,
                      colorText: Colors.white,
                    );
                  },
                  icon: Icon(
                    Icons.refresh,
                    color: widget.isDarkMode ? Colors.white70 : Colors.grey[700],
                  ),
                  tooltip: 'تحديث',
                ),
              ),
              const SizedBox(width: 12),

              // Add Button
              ElevatedButton.icon(
                onPressed: () {
                  Get.dialog(
                    MarketingDialog(isDarkMode: widget.isDarkMode),
                    barrierDismissible: false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  shadowColor: AppColor.primaryColor.withOpacity(0.3),
                ),
                icon: const Icon(Icons.add, size: 20),
                label: const Text(
                  'إعلان جديد',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards(MarketingControllerImp controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard(
            icon: Icons.campaign,
            title: 'إجمالي الإعلانات',
            value: controller.advertisements.length.toString(),
            subTitle: 'إعلان نشط',
            color: Colors.blue,
            percent: 100,
          ),
          const SizedBox(width: 16),
          _buildStatCard(
            icon: Icons.image,
            title: 'الصور المرفوعة',
            value: controller.advertisements.length.toString(),
            subTitle: 'صورة',
            color: Colors.purple,
            percent: 100,
          ),
          const SizedBox(width: 16),
          _buildStatCard(
            icon: Icons.analytics,
            title: 'الأكثر مشاهدة',
            value: '245',
            subTitle: 'مشاهدة',
            color: Colors.green,
            percent: 85,
          ),
          const SizedBox(width: 16),
          _buildStatCard(
            icon: Icons.trending_up,
            title: 'نسبة النجاح',
            value: '92%',
            subTitle: 'تأثير فعال',
            color: Colors.orange,
            percent: 92,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required String subTitle,
    required Color color,
    required int percent,
  }) {
    return Container(
      width: 250, // تحديد عرض ثابت للبطاقات
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: widget.isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      value: percent / 100,
                      strokeWidth: 6,
                      backgroundColor: widget.isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      color: color,
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: widget.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                subTitle,
                style: TextStyle(
                  fontSize: 11,
                  color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchFilterBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Icon(
                    Icons.search,
                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[500],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'ابحث عن إعلان...',
                        hintStyle: TextStyle(
                          color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
                        ),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                      icon: Icon(
                        Icons.clear,
                        color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[500],
                      ),
                    ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),

          // View Toggle
          Container(
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentView = 0;
                    });
                  },
                  icon: Icon(
                    Icons.grid_view,
                    color: _currentView == 0
                        ? AppColor.primaryColor
                        : widget.isDarkMode ? Colors.grey[400] : Colors.grey[500],
                  ),
                  tooltip: 'عرض شبكي',
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentView = 1;
                    });
                  },
                  icon: Icon(
                    Icons.view_list,
                    color: _currentView == 1
                        ? AppColor.primaryColor
                        : widget.isDarkMode ? Colors.grey[400] : Colors.grey[500],
                  ),
                  tooltip: 'عرض قائمة',
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Filter Button
          // PopupMenuButton<int>(
          //   shape: RoundedRectangleBorder(
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
          //   onSelected: (value) {
          //     // Handle filter selection
          //   },
          //   itemBuilder: (context) => [
          //     PopupMenuItem(
          //       value: 0,
          //       child: Row(
          //         children: [
          //           // Icon(
          //           //   Icons.filter_alt,
          //           //   color: widget.isDarkMode ? Colors.white : Colors.black,
          //           //   size: 18,
          //           // ),
          //           const SizedBox(width: 8),
          //           Text(
          //             'الكل',
          //             style: TextStyle(
          //               color: widget.isDarkMode ? Colors.white : Colors.black,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //     const PopupMenuDivider(),
          //     PopupMenuItem(
          //       value: 1,
          //       child: Text(
          //         'الأحدث',
          //         style: TextStyle(
          //           color: widget.isDarkMode ? Colors.white : Colors.black,
          //         ),
          //       ),
          //     ),
          //     PopupMenuItem(
          //       value: 2,
          //       child: Text(
          //         'الأقدم',
          //         style: TextStyle(
          //           color: widget.isDarkMode ? Colors.white : Colors.black,
          //         ),
          //       ),
          //     ),
          //   ],
          //   child: Container(
          //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          //     decoration: BoxDecoration(
          //       color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
          //       borderRadius: BorderRadius.circular(10),
          //     ),
          //     child: Row(
          //       children: [
          //         Icon(
          //           Icons.filter_list,
          //           color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
          //           size: 20,
          //         ),
          //         const SizedBox(width: 8),
          //         Text(
          //           'فلتر',
          //           style: TextStyle(
          //             color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildAdvertisementsView(MarketingControllerImp controller, List<MarketingModel> filteredAds) {
    if (controller.isLoading) {
      return Container(
        height: 300,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: AppColor.primaryColor,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'جاري تحميل الإعلانات...',
                style: TextStyle(
                  fontSize: 16,
                  color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (filteredAds.isEmpty) {
      return Container(
        height: 400,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.campaign_outlined,
                  size: 60,
                  color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _searchQuery.isEmpty ? 'لا توجد إعلانات' : 'لم يتم العثور على نتائج',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _searchQuery.isEmpty
                    ? 'انقر على زر "إعلان جديد" لبدء إضافة الإعلانات الأولى'
                    : 'حاول البحث بكلمات مختلفة أو قم بإضافة إعلان جديد',
                style: TextStyle(
                  fontSize: 14,
                  color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              if (_searchQuery.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.dialog(
                        MarketingDialog(isDarkMode: widget.isDarkMode),
                        barrierDismissible: false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.add, size: 20),
                    label: const Text('إضافة أول إعلان'),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return _currentView == 0
        ? _buildGridView(filteredAds, controller)
        : _buildListView(filteredAds, controller);
  }

  Widget _buildGridView(List<MarketingModel> ads, MarketingControllerImp controller) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.85,
      ),
      itemCount: ads.length,
      itemBuilder: (context, index) {
        return _buildAdvertisementCard(ads[index], controller, index);
      },
    );
  }

  Widget _buildListView(List<MarketingModel> ads, MarketingControllerImp controller) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: ads.length,
      itemBuilder: (context, index) {
        return _buildAdvertisementListItem(ads[index], controller, index);
      },
    );
  }

  Widget _buildAdvertisementCard(MarketingModel ad, MarketingControllerImp controller, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image Section
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 200,
              child: Stack(
                children: [
                  // عرض الصورة باستخدام CachedNetworkImage
                  ad.marketingImage.isNotEmpty
                      ? CachedNetworkImage(
                    imageUrl: "${AppLink.imageAdvertisements}/${ad.marketingImage}",
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported_outlined,
                              size: 50,
                              color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'تعذر تحميل الصورة',
                              style: TextStyle(
                                fontSize: 12,
                                color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                      : Container(
                    color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                    child: Center(
                      child: Icon(
                        Icons.image_outlined,
                        size: 80,
                        color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                      ),
                    ),
                  ),

                  // رقم الإعلان
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '#${ad.marketingId}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ad.marketingTitleAr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ad.marketingTitleEn,
                      style: TextStyle(
                        fontSize: 12,
                        color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  ad.marketingSubtitleAr,
                  style: TextStyle(
                    fontSize: 11,
                    color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[700],
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),

          // Actions Section
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.grey[900] : Colors.grey[50],
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
              border: Border(
                top: BorderSide(
                  color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  icon: Icons.visibility_outlined,
                  label: 'معاينة',
                  color: widget.isDarkMode ? Colors.grey[400]! : Colors.grey[600]!,
                  onTap: () {
                    _previewAdvertisement(ad);
                  },
                ),
                _buildActionButton(
                  icon: Icons.edit_outlined,
                  label: 'تعديل',
                  color: AppColor.primaryColor,
                  onTap: () {
                    _editAdvertisement(ad);
                  },
                ),
                _buildActionButton(
                  icon: Icons.delete_outline,
                  label: 'حذف',
                  color: AppColor.dangerColor,
                  onTap: () {
                    _showDeleteConfirmation(controller, ad.marketingId.toString());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvertisementListItem(MarketingModel ad, MarketingControllerImp controller, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image
          Container(
            width: 100,
            height: 100,
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ad.marketingImage.isNotEmpty
                  ? CachedNetworkImage(
                imageUrl: "${AppLink.imageAdvertisements}/${ad.marketingImage}",
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  child: Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      size: 30,
                      color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                    ),
                  ),
                ),
              )
                  : Container(
                color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 40,
                    color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                  ),
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '#${ad.marketingId}',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColor.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          ad.marketingTitleAr,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: widget.isDarkMode ? Colors.white : Colors.black,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ad.marketingTitleEn,
                    style: TextStyle(
                      fontSize: 13,
                      color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ad.marketingSubtitleAr,
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[700],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          // Actions
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                IconButton(
                  onPressed: () {
                    _previewAdvertisement(ad);
                  },
                  icon: Icon(
                    Icons.visibility_outlined,
                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    size: 20,
                  ),
                  tooltip: 'معاينة',
                ),
                IconButton(
                  onPressed: () {
                    _editAdvertisement(ad);
                  },
                  icon: Icon(
                    Icons.edit_outlined,
                    color: AppColor.primaryColor,
                    size: 20,
                  ),
                  tooltip: 'تعديل',
                ),
                IconButton(
                  onPressed: () {
                    _showDeleteConfirmation(controller, ad.marketingId.toString());
                  },
                  icon: Icon(
                    Icons.delete_outline,
                    color: AppColor.dangerColor,
                    size: 20,
                  ),
                  tooltip: 'حذف',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ... باقي الدوال بدون تغيير (_buildActionButton, _filterAdvertisements, _previewAdvertisement, _editAdvertisement, _showDeleteConfirmation)
  // تأكد من تعديل _previewAdvertisement أيضاً لعرض الصورة الحقيقية

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 18,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<MarketingModel> _filterAdvertisements(List<MarketingModel> ads) {
    if (_searchQuery.isEmpty) return ads;

    return ads.where((ad) {
      return ad.marketingTitleAr.contains(_searchQuery) ||
          ad.marketingTitleEn.contains(_searchQuery) ||
          ad.marketingSubtitleAr.contains(_searchQuery) ||
          ad.marketingTitleEn.contains(_searchQuery);
    }).toList();
  }

  void _previewAdvertisement(MarketingModel ad) {
    Get.defaultDialog(
      title: 'معاينة الإعلان',
      titleStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: widget.isDarkMode ? Colors.white : Colors.black,
      ),
      backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
      radius: 16,
      content: Container(
        padding: const EdgeInsets.all(20),
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ad.marketingImage.isNotEmpty
                    ? CachedNetworkImage(
                  imageUrl: "${AppLink.imageAdvertisements}/${ad.marketingImage}",
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                    child: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColor.primaryColor,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 60,
                        color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                      ),
                    ),
                  ),
                )
                    : Container(
                  color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  child: Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 80,
                      color: widget.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'العنوان (العربية):',
              style: TextStyle(
                fontSize: 12,
                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
            Text(
              ad.marketingTitleAr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: widget.isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'الوصف (العربية):',
              style: TextStyle(
                fontSize: 12,
                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
            Text(
              ad.marketingSubtitleAr,
              style: TextStyle(
                fontSize: 14,
                color: widget.isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
      confirm: ElevatedButton(
        onPressed: () => Get.back(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          foregroundColor: Colors.white,
        ),
        child: const Text('إغلاق'),
      ),
    );
  }

  void _editAdvertisement(MarketingModel ad) {
    Get.snackbar(
      'قريباً',
      'ميزة التعديل قيد التطوير',
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }

  void _showDeleteConfirmation(MarketingControllerImp controller, String id) {
    Get.defaultDialog(
      title: 'تأكيد الحذف',
      titleStyle: TextStyle(
        color: widget.isDarkMode ? Colors.white : Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
      middleText: 'هل أنت متأكد من حذف هذا الإعلان؟',
      middleTextStyle: TextStyle(
        color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
        fontSize: 14,
      ),
      backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
      radius: 16,
      contentPadding: const EdgeInsets.all(20),
      textConfirm: 'نعم، احذف',
      textCancel: 'إلغاء',
      confirmTextColor: Colors.white,
      cancelTextColor: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
      buttonColor: AppColor.dangerColor,
      onConfirm: () {
        controller.removeMarketing(id);
        Get.back();
      },
      onCancel: () {},
    );
  }
}