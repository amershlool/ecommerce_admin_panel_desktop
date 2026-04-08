import 'package:flutter/material.dart';

class BuildBasicInfoTabSupItemDialog extends StatefulWidget {
  final TextEditingController supItemNameArController;
  final TextEditingController supItemNameEnController;
  final TextEditingController supItemCountController;

  // 🔴 FIXED: تغيير النوع إلى String? بدلاً من int?
  final String? selectedColor;
  final String? selectedSize;
  final Function(String?)? onColorChanged;
  final Function(String?)? onSizeChanged;
  final List<String> availableColors;
  final List<String> availableSizes;
  final bool isActive;
  final bool isNew;
  final Function(bool)? onActiveChanged;
  final Function(bool)? onNewChanged;

  const BuildBasicInfoTabSupItemDialog({
    super.key,
    required this.supItemNameArController,
    required this.supItemNameEnController,
    required this.supItemCountController,
    // 🔴 FIXED: إضافة القيم الافتراضية للمعاملات الجديدة
    this.selectedColor,
    this.selectedSize,
    this.onColorChanged,
    this.onSizeChanged,
    this.availableColors = const [],
    this.availableSizes = const [],
    this.isActive = true,
    this.isNew = false,
    this.onActiveChanged,
    this.onNewChanged,
  });

  @override
  State<BuildBasicInfoTabSupItemDialog> createState() =>
      _BuildBasicInfoTabSupItemDialogState();
}

class _BuildBasicInfoTabSupItemDialogState
    extends State<BuildBasicInfoTabSupItemDialog> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        _buildSectionTitle('المعلومات الأساسية'),

        const SizedBox(height: 20),

        // Name Fields
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: widget.supItemNameArController,
                label: 'الاسم العربي',
                hintText: 'أدخل الاسم العربي',
                isRequired: true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                controller: widget.supItemNameEnController,
                label: 'الاسم بالإنجليزية',
                hintText: 'Enter English name',
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Color and Size Selection
        _buildColorSizeSection(),

        const SizedBox(height: 20),

        // Stock Count
        _buildTextField(
          controller: widget.supItemCountController,
          label: 'الكمية في المخزون',
          hintText: 'أدخل الكمية',
          keyboardType: TextInputType.number,
          isRequired: true,
        ),

        const SizedBox(height: 20),

        // Status Toggles
        _buildStatusToggles(),

        const SizedBox(height: 10),

        // Help Text
        _buildHelpText(),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 4),
        const Divider(color: Colors.grey, height: 1),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF555555),
              ),
            ),
            if (isRequired)
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  '*',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              hintStyle: const TextStyle(color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorSizeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اللون والمقاس',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF555555),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildColorDropdown(),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSizeDropdown(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildColorDropdown() {
    // 🔴 FIXED: معالجة القيمة الفارغة
    String? safeValue = widget.selectedColor?.toString();

    // إذا كانت القيمة فارغة أو تحتوي على مسافات فقط
    if (safeValue?.trim().isEmpty == true) {
      safeValue = null;
    }

    // 🔴 FIXED: التحقق من أن القيمة موجودة في القائمة
    final validValues = widget.availableColors.toSet().toList();
    if (safeValue != null && !validValues.contains(safeValue)) {
      safeValue = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اللون',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF777777),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: safeValue,
              isExpanded: true,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              dropdownColor: Colors.white,
              hint: const Text(
                'اختر اللون',
                style: TextStyle(color: Colors.grey),
              ),
              items: _buildColorDropdownItems(),
              onChanged: widget.onColorChanged,
            ),
          ),
        ),
      ],
    );
  }
  List<DropdownMenuItem<String>> _buildColorDropdownItems() {
    final items = <DropdownMenuItem<String>>[
      const DropdownMenuItem<String>(
        value: null,
        child: Text(
          'بدون لون',
          style: TextStyle(color: Colors.grey),
        ),
      ),
    ];

    // 🔴 FIXED: التأكد من أن القيم فريدة
    final uniqueColors = widget.availableColors.toSet().toList();

    for (var color in uniqueColors) {
      items.add(
        DropdownMenuItem<String>(
          value: color,
          child: Row(
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getColorFromName(color),
                  border: Border.all(color: Colors.grey[300]!),
                ),
              ),
              Text(
                color,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return items;
  }

  Widget _buildSizeDropdown() {
    // 🔴 FIXED: معالجة القيمة الفارغة
    String? safeValue = widget.selectedSize?.toString();

    // إذا كانت القيمة فارغة أو تحتوي على مسافات فقط
    if (safeValue?.trim().isEmpty == true) {
      safeValue = null;
    }

    // 🔴 FIXED: التحقق من أن القيمة موجودة في القائمة
    final validValues = widget.availableSizes.toSet().toList();
    if (safeValue != null && !validValues.contains(safeValue)) {
      safeValue = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المقاس',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF777777),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: safeValue,
              isExpanded: true,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              dropdownColor: Colors.white,
              hint: const Text(
                'اختر المقاس',
                style: TextStyle(color: Colors.grey),
              ),
              items: _buildSizeDropdownItems(),
              onChanged: widget.onSizeChanged,
            ),
          ),
        ),
      ],
    );
  }
  List<DropdownMenuItem<String>> _buildSizeDropdownItems() {
    final items = <DropdownMenuItem<String>>[
      const DropdownMenuItem<String>(
        value: null,
        child: Text(
          'بدون مقاس',
          style: TextStyle(color: Colors.grey),
        ),
      ),
    ];

    // 🔴 FIXED: التأكد من أن القيم فريدة
    final uniqueSizes = widget.availableSizes.toSet().toList();

    for (var size in uniqueSizes) {
      items.add(
        DropdownMenuItem<String>(
          value: size,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: Center(
              child: Text(
                size,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return items;
  }

  Widget _buildStatusToggles() {
    return Row(
      children: [
        Expanded(
          child: _buildToggleItem(
            title: 'تفعيل المنتج',
            value: widget.isActive,
            onChanged: widget.onActiveChanged,
            activeColor: Colors.green,
            icon: Icons.check_circle_outline,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildToggleItem(
            title: 'منتج جديد',
            value: widget.isNew,
            onChanged: widget.onNewChanged,
            activeColor: Colors.blue,
            icon: Icons.new_releases_outlined,
          ),
        ),
      ],
    );
  }

  Widget _buildToggleItem({
    required String title,
    required bool value,
    required Function(bool)? onChanged,
    required Color activeColor,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: value ? activeColor : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: value ? activeColor : Colors.grey[500],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: value ? activeColor : Colors.grey[600],
                ),
              ),
            ],
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: activeColor,
            inactiveTrackColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }

  Widget _buildHelpText() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.blue[600],
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '• الاسم العربي مطلوب\n• سيتم استخدام اللون والمقاس لتمييز الصورة الفرعية\n• المنتج النشط سيظهر للعملاء',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // دالة مساعدة لتحويل اسم اللون إلى Color
  Color _getColorFromName(String colorName) {
    final colorMap = {
      'أحمر': Colors.red,
      'أسود': Colors.black,
      'أبيض': Colors.white,
      'أزرق': Colors.blue,
      'أخضر': Colors.green,
      'رمادي': Colors.grey,
      'أصفر': Colors.yellow,
      'برتقالي': Colors.orange,
      'بنفسجي': Colors.purple,
      'وردي': Colors.pink,
      'بني': Colors.brown,
      'ذهبي': Colors.amber,
      'فضي': Colors.blueGrey,
      // 🔴 ADDED: يمكن إضافة تحويل الرقم إلى لون
      '150': Colors.black, // مثال
    };

    return colorMap[colorName] ?? Colors.grey;
  }
}