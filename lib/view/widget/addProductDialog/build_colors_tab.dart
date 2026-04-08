import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/data/model/item_colors_model.dart';

class BuildColorsTab extends StatelessWidget {
  final bool isDarkMode;
  final TextEditingController colorNameController;
  final TextEditingController colorHexController;
  final List<ItemColorsModel> availableColors;
  final ItemColorsModel? selectedColor; // 🔴 MODIFIED: لون واحد فقط
  final Function(String, String) onAddColor;
  final Function(int) onRemoveColor;
  final Function(int) onSelectColor;
  final bool isLoadingColors; // 🔴 NEW: حالة التحميل
  final bool isAddingColor;   // 🔴 NEW: حالة الإضافة

  const BuildColorsTab({
    super.key,
    required this.isDarkMode,
    required this.colorNameController,
    required this.colorHexController,
    required this.availableColors,
    required this.selectedColor, // 🔴 MODIFIED
    required this.onAddColor,
    required this.onRemoveColor,
    required this.onSelectColor,
    this.isLoadingColors = false, // 🔴 NEW
    this.isAddingColor = false,   // 🔴 NEW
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
            if (isLoadingColors) _buildLoadingIndicator(),

            const SizedBox(height: 20),

            // نموذج إضافة لون جديد
            _buildAddColorForm(),

            const SizedBox(height: 20),

            // 🔴 MODIFIED: عرض اللون المحدد (لون واحد فقط)
            if (selectedColor != null)
              _buildSelectedColorSection(),

            const SizedBox(height: 20),

            // قائمة الألوان المضافة
            _buildColorsListNew(),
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
            color: Colors.blue,
          ),
          const SizedBox(height: 10),
          Text(
            'جاري تحميل الألوان...',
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
          '🎨 إدارة ألوان المنتج',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.grey[900],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '🔴 اختر لوناً واحداً فقط للمنتج - اضغط على اللون لتحديده/إلغاء تحديده',
          style: TextStyle(
            fontSize: 14,
            color: Colors.blue[600], // 🔴 تغيير اللون للإشارة إلى التعديل
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'الألوان معروضة مباشرة من قاعدة البيانات',
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
            fontStyle: FontStyle.italic,
          ),
        ),
        // 🔴 MODIFIED: استخدام حالة اللون المحدد
        if (selectedColor != null)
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
                    'تم اختيار اللون: ${selectedColor!.colorName}',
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

  Widget _buildAddColorForm() {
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
                  color: isDarkMode ? Colors.blue[300] : Colors.blue[600],
                ),
                const SizedBox(width: 10),
                Text(
                  'إضافة لون جديد إلى قاعدة البيانات',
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
              '🔴 سيتم إضافة اللون إلى قاعدة البيانات وليس فقط للمنتج الحالي',
              style: TextStyle(
                fontSize: 12,
                color: Colors.orange[700],
              ),
            ),
            const SizedBox(height: 15),

            // حقول الإدخال
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'اسم اللون',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: colorNameController,
                        decoration: InputDecoration(
                          hintText: 'مثال: أحمر فاتح',
                          filled: true,
                          fillColor: isDarkMode ? const Color(0xFF2A2A2A) : Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(15),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'كود اللون (HEX)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: colorHexController,
                        decoration: InputDecoration(
                          hintText: 'FF0000 أو #FF0000',
                          prefixText: '#',
                          filled: true,
                          fillColor: isDarkMode ? const Color(0xFF2A2A2A) : Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(15),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // معاينة اللون
            if (colorHexController.text.isNotEmpty)
              Column(
                children: [
                  Text(
                    'معاينة اللون:',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: _parseColor(colorHexController.text),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        colorNameController.text.isEmpty ? 'عينة اللون' : colorNameController.text,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _getContrastColor(colorHexController.text),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    colorHexController.text,
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'monospace',
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),

            // أزرار الإضافة
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: isAddingColor // 🔴 NEW: التحقق من حالة الإضافة
                        ? null
                        : () {
                      final name = colorNameController.text.trim();
                      String hex = colorHexController.text.trim();

                      if (name.isEmpty || hex.isEmpty) {
                        Get.snackbar(
                          'تنبيه',
                          'يرجى ملء جميع الحقول',
                          backgroundColor: Colors.orange,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                        return;
                      }

                      // إزالة # إذا كانت موجودة
                      hex = hex.replaceAll('#', '');

                      if (!_isValidHex(hex)) {
                        Get.snackbar(
                          'خطأ',
                          'كود اللون غير صحيح (مثال: FF0000)',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                        return;
                      }

                      onAddColor(name, hex);
                    },
                    icon: isAddingColor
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
                      isAddingColor ? 'جاري الإضافة...' : 'إضافة اللون إلى قاعدة البيانات',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isAddingColor ? Colors.blue[400] : Colors.blue[600],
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
                  onPressed: isAddingColor // 🔴 NEW: تعطيل أثناء الإضافة
                      ? null
                      : () {
                    colorNameController.clear();
                    colorHexController.clear();
                  },
                  icon: Icon(
                    Icons.refresh,
                    color: isAddingColor
                        ? Colors.grey[400]
                        : isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                  label: Text(
                    'تفريغ',
                    style: TextStyle(
                      color: isAddingColor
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
                      color: isAddingColor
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

  // 🔴 MODIFIED: عرض اللون المحدد (لون واحد فقط)
  Widget _buildSelectedColorSection() {
    if (selectedColor == null) return const SizedBox.shrink();

    final colorHex = selectedColor!.colorHex ?? '#000000';
    final colorName = selectedColor!.colorName ?? 'بدون اسم';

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
                    '🔴 اللون المختار للمنتج',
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
                    if (selectedColor?.colorId != null) {
                      onSelectColor(availableColors
                          .indexWhere((c) => c.colorId == selectedColor!.colorId));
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
                  // دائرة اللون
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _parseColor(colorHex),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _parseColor(colorHex).withOpacity(0.5),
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
                      Icons.check,
                      color: Colors.white,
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
                  Text(
                    colorName,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[900],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      color: _parseColor(colorHex),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      colorHex.toUpperCase(),
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'monospace',
                        color: _getContrastColor(colorHex),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'ID: ${selectedColor!.colorId}',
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
                'يمكنك الضغط على أي لون آخر لتغيير الاختيار',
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

  Widget _buildColorsListNew() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '🎯 الألوان المتاحة في قاعدة البيانات',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.grey[900],
              ),
            ),
            const Spacer(),
            if (availableColors.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      '${availableColors.length}',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.grey[700],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'لون',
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

        // عرض الألوان
        availableColors.isEmpty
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
              childAspectRatio: 0.8,
            ),
            itemCount: availableColors.length,
            itemBuilder: (context, index) {
              final color = availableColors[index];
              return _buildColorItemNew(color, index);
            },
          ),
        ),

        // تعليمات
        if (availableColors.isNotEmpty) ...[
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
                  color: Colors.blue,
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
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '• اضغط على أي لون لتحديده/إلغاء تحديده\n• يمكنك اختيار لون واحد فقط\n• زر ❌ يحذف اللون من قاعدة البيانات\n• الألوان مخزنة في السيرفر وتظهر لجميع المنتجات',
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

  Widget _buildColorItemNew(ItemColorsModel color, int index) {
    final isSelected = selectedColor?.colorId == color.colorId;
    final colorHex = color.colorHex ?? '#000000';
    final colorName = color.colorName ?? 'بدون اسم';

    return GestureDetector(
      onTap: () => onSelectColor(index),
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
                  // دائرة اللون مع التأثير
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: _parseColor(colorHex),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _parseColor(colorHex).withOpacity(0.4),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? Icon(
                      Icons.star,
                      color: Colors.white,
                      size: 28,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 2,
                        ),
                      ],
                    )
                        : null,
                  ),
                  const SizedBox(height: 12),

                  // اسم اللون
                  Text(
                    colorName,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.grey[800],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),

                  // كود اللون
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      colorHex.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontFamily: 'monospace',
                        color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
                      ),
                    ),
                  ),

                  // ID الخاص باللون
                  const SizedBox(height: 4),
                  Text(
                    'ID: ${color.colorId ?? 'N/A'}',
                    style: TextStyle(
                      fontSize: 10,
                      color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
                    ),
                  ),

                  // حالة التحديد
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green[100] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      isSelected ? '👍 المختار' : 'اضغط للتحديد',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.green[800] : Colors.grey[600],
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
                onTap: () => onRemoveColor(index),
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
            Icons.color_lens_outlined,
            size: 70,
            color: isDarkMode ? Colors.grey[500] : Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'قاعدة بيانات الألوان فارغة',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.grey[300] : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '🔴 استخدم النموذج أعلاه لإضافة أول لون إلى قاعدة البيانات\nستكون متاحة لجميع المنتجات',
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

  // دوال مساعدة
  bool _isValidHex(String hex) {
    final hexRegex = RegExp(r'^([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$');
    return hexRegex.hasMatch(hex);
  }

  Color _parseColor(String hex) {
    try {
      hex = hex.replaceAll('#', '');
      if (hex.length == 3) {
        hex = hex.split('').map((c) => '$c$c').join();
      }
      if (hex.length == 6) {
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (e) {
      return Colors.grey;
    }
  }

  Color _getContrastColor(String hex) {
    final color = _parseColor(hex);
    final luminance = (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255;
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}