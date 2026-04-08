import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/data/model/item_sizes_model.dart';

class BuildSizesTab extends StatelessWidget {
  final bool isDarkMode;
  final TextEditingController sizeNameController;
  final List<ItemSizesModel> availableSizes;
  final ItemSizesModel? selectedSize; // 🔴 MODIFIED: مقاس واحد فقط
  final Function(String) onAddSize;
  final Function(int) onRemoveSize;
  final Function(int) onSelectSize;
  final bool isLoadingSizes; // 🔴 NEW: حالة التحميل
  final bool isAddingSize;   // 🔴 NEW: حالة الإضافة

  const BuildSizesTab({
    super.key,
    required this.isDarkMode,
    required this.sizeNameController,
    required this.availableSizes,
    required this.selectedSize, // 🔴 MODIFIED
    required this.onAddSize,
    required this.onRemoveSize,
    required this.onSelectSize,
    this.isLoadingSizes = false, // 🔴 NEW
    this.isAddingSize = false,   // 🔴 NEW
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان
            _buildHeader(),

            const SizedBox(height: 20),

            // 🔴 NEW: إضافة مؤشر التحميل إذا كان في حالة تحميل
            if (isLoadingSizes) _buildLoadingIndicator(),

            const SizedBox(height: 20),

            // نموذج إضافة مقاس جديد
            _buildAddSizeForm(),

            const SizedBox(height: 20),

            // 🔴 MODIFIED: عرض المقاس المحدد (مقاس واحد فقط)
            if (selectedSize != null)
              _buildSelectedSizeSection(),

            const SizedBox(height: 20),

            // قائمة المقاسات المضافة
            _buildSizesListNew(),
          ],
        ),
      ),
    );
  }

  // 🔴 NEW: مؤشر تحميل
  Widget _buildLoadingIndicator() {
    return Center(
      child: Column(
        children: [
          CircularProgressIndicator(
            color: Colors.green,
          ),
          const SizedBox(height: 10),
          Text(
            'جاري تحميل المقاسات...',
            style: TextStyle(
              color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '📏 إدارة مقاسات المنتج',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.grey[900],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '🔴 اختر مقاساً واحداً فقط للمنتج - اضغط على المقاس لتحديده/إلغاء تحديده',
          style: TextStyle(
            fontSize: 14,
            color: Colors.green[600], // 🔴 تغيير اللون للإشارة إلى التعديل
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'المقاسات معروضة مباشرة من قاعدة البيانات',
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
            fontStyle: FontStyle.italic,
          ),
        ),
        // 🔴 MODIFIED: استخدام حالة المقاس المحدد
        if (selectedSize != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'تم اختيار المقاس: ${selectedSize!.sizeName}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.green[800],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAddSizeForm() {
    return Card(
      elevation: 3,
      color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          color: isDarkMode ? const Color(0xFF404040) : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // عنوان النموذج
            Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  color: isDarkMode ? Colors.green[300] : Colors.green[600],
                ),
                const SizedBox(width: 10),
                Text(
                  'إضافة مقاس جديد إلى قاعدة البيانات',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              '🔴 سيتم إضافة المقاس إلى قاعدة البيانات وليس فقط للمنتج الحالي',
              style: TextStyle(
                fontSize: 12,
                color: Colors.orange[700],
              ),
            ),
            const SizedBox(height: 15),

            // حقل الإدخال
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'اسم المقاس',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: sizeNameController,
                  decoration: InputDecoration(
                    hintText: 'مثال: XL, 42, كبير, متوسط',
                    filled: true,
                    fillColor: isDarkMode ? const Color(0xFF2A2A2A) : Colors.grey[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.all(15),
                    prefixIcon: Icon(
                      Icons.straighten,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'يمكنك إضافة مقاسات مثل: XS, S, M, L, XL, XXL أو أرقام مثل: 38, 40, 42',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // أزرار الإضافة
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: isAddingSize // 🔴 NEW: التحقق من حالة الإضافة
                        ? null
                        : () {
                      final name = sizeNameController.text.trim();

                      if (name.isEmpty) {
                        Get.snackbar(
                          'تنبيه',
                          'يرجى إدخال اسم المقاس',
                          backgroundColor: Colors.orange,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                        return;
                      }

                      // التحقق من عدم تكرار المقاس
                      if (availableSizes.any((size) =>
                      size.sizeName?.toLowerCase() == name.toLowerCase())) {
                        Get.snackbar(
                          'تنبيه',
                          'هذا المقاس مضاف مسبقاً في قاعدة البيانات',
                          backgroundColor: Colors.orange,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                        return;
                      }

                      onAddSize(name);
                    },
                    icon: isAddingSize
                        ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : Icon(
                      Icons.add_circle,
                      color: Colors.white,
                    ),
                    label: Text(
                      isAddingSize ? 'جاري الإضافة...' : 'إضافة المقاس إلى قاعدة البيانات',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isAddingSize ? Colors.green[400] : Colors.green[600],
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: isAddingSize // 🔴 NEW: تعطيل أثناء الإضافة
                      ? null
                      : () {
                    sizeNameController.clear();
                  },
                  icon: Icon(
                    Icons.refresh,
                    color: isAddingSize
                        ? Colors.grey[400]
                        : isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                  label: Text(
                    'تفريغ',
                    style: TextStyle(
                      color: isAddingSize
                          ? Colors.grey[400]
                          : isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide(
                      color: isAddingSize
                          ? Colors.grey[400]!
                          : isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔴 MODIFIED: عرض المقاس المحدد (مقاس واحد فقط)
  Widget _buildSelectedSizeSection() {
    if (selectedSize == null) return const SizedBox.shrink();

    final sizeName = selectedSize!.sizeName ?? 'بدون اسم';

    return Card(
      elevation: 2,
      color: Colors.green[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          color: Colors.green,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.star,
                  color: Colors.green,
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '🔴 المقاس المختار للمنتج',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.green[800],
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: Colors.red),
                  onPressed: () {
                    // إلغاء التحديد
                    if (selectedSize?.sizeId != null) {
                      onSelectSize(availableSizes
                          .indexWhere((s) => s.sizeId == selectedSize!.sizeId));
                    }
                  },
                  tooltip: 'إلغاء التحديد',
                ),
              ],
            ),
            const SizedBox(height: 15),
            Center(
              child: Column(
                children: [
                  // أيقونة المقاس
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                      border: Border.all(
                        color: Colors.white,
                        width: 4,
                      ),
                    ),
                    child: Icon(
                      Icons.straighten,
                      color: Colors.green,
                      size: 40,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Text(
                      sizeName,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'ID: ${selectedSize!.sizeId}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                'يمكنك الضغط على أي مقاس آخر لتغيير الاختيار',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.green[700],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizesListNew() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '📊 المقاسات المتاحة في قاعدة البيانات',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.grey[900],
              ),
            ),
            const Spacer(),
            if (availableSizes.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      '${availableSizes.length}',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.grey[700],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'مقاس',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.grey[700],
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 15),

        // عرض المقاسات
        availableSizes.isEmpty
            ? _buildEmptyState()
            : Container(
          constraints: BoxConstraints(
            minHeight: 200,
            maxHeight: 400,
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const AlwaysScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(Get.context!).size.width > 800 ? 5 : 4,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.6,
            ),
            itemCount: availableSizes.length,
            itemBuilder: (context, index) {
              final size = availableSizes[index];
              return _buildSizeItemNew(size, index);
            },
          ),
        ),

        // تعليمات
        if (availableSizes.isNotEmpty) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[800] : Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.green,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🔴 التعليمات:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '• اضغط على أي مقاس لتحديده/إلغاء تحديده\n• يمكنك اختيار مقاس واحد فقط\n• زر ❌ يحذف المقاس من قاعدة البيانات\n• المقاسات مخزنة في السيرفر وتظهر لجميع المنتجات',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSizeItemNew(ItemSizesModel size, int index) {
    final isSelected = selectedSize?.sizeId == size.sizeId;
    final sizeName = size.sizeName ?? 'بدون اسم';

    // ألوان مختلفة للمقاسات المختلفة
    final sizeColors = [
      Colors.blue, Colors.green, Colors.orange, Colors.purple,
      Colors.teal, Colors.pink, Colors.indigo, Colors.cyan,
      Colors.deepOrange, Colors.deepPurple, Colors.lime, Colors.amber
    ];
    final colorIndex = index % sizeColors.length;
    final sizeColor = sizeColors[colorIndex];

    return GestureDetector(
      onTap: () => onSelectSize(index),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: isSelected ? Colors.green : Colors.transparent,
            width: isSelected ? 3 : 1,
          ),
        ),
        child: Stack(
          children: [
            // المحتوى الرئيسي
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // أيقونة المقاس مع التأثير
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green[100] : sizeColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: isSelected ? Colors.green.withOpacity(0.3) : sizeColor.withOpacity(0.2),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                      border: Border.all(
                        color: isSelected ? Colors.green : sizeColor.withOpacity(0.3),
                        width: 3,
                      ),
                    ),
                    child: Icon(
                      Icons.straighten,
                      color: isSelected ? Colors.green[800] : sizeColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // اسم المقاس
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green[50] : sizeColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? Colors.green[200]! : sizeColor.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      sizeName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.green[800] : sizeColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // ID الخاص بالمقاس
                  const SizedBox(height: 4),
                  Text(
                    'ID: ${size.sizeId ?? 'N/A'}',
                    style: TextStyle(
                      fontSize: 10,
                      color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // مؤشر التحديد
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green[100] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                          size: 12,
                          color: isSelected ? Colors.green[800] : Colors.grey[600],
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isSelected ? '👍 المختار' : 'اضغط للتحديد',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.green[800] : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // مؤشر رقمي (اختياري)
                  if (int.tryParse(sizeName) != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        'مقاس رقمي',
                        style: TextStyle(
                          fontSize: 10,
                          color: isDarkMode ? Colors.grey[400] : Colors.grey[500],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // زر الحذف
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => onRemoveSize(index),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.5),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.grey[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.straighten_outlined,
            size: 70,
            color: isDarkMode ? Colors.grey[500] : Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'قاعدة بيانات المقاسات فارغة',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '🔴 استخدم النموذج أعلاه لإضافة أول مقاس إلى قاعدة البيانات\nستكون متاحة لجميع المنتجات',
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}