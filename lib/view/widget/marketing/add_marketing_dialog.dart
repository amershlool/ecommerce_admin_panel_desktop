import 'dart:io';
import 'package:adminluxeaura/controller/marketing_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/marketing_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class MarketingDialog extends StatefulWidget {
  final bool isDarkMode;
  final MarketingModel? marketingToEdit;

  const MarketingDialog({
    super.key,
    required this.isDarkMode,
    this.marketingToEdit,
  });

  @override
  State<MarketingDialog> createState() => _MarketingDialogState();
}

class _MarketingDialogState extends State<MarketingDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleArController = TextEditingController();
  final TextEditingController _titleEnController = TextEditingController();
  final TextEditingController _subtitleArController = TextEditingController();
  final TextEditingController _subtitleEnController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();

  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  late MarketingControllerImp _controller;

  String _selectedStatus = 'active';
  String _selectedType = 'promotion';
  double _priority = 5.0;

  final List<Map<String, dynamic>> _statusOptions = [
    {'value': 'active', 'label': 'نشط', 'color': Colors.green},
    {'value': 'pending', 'label': 'معلق', 'color': Colors.orange},
    {'value': 'scheduled', 'label': 'مجدول', 'color': Colors.blue},
    {'value': 'ended', 'label': 'منتهي', 'color': Colors.red},
  ];

  final List<Map<String, dynamic>> _typeOptions = [
    {'value': 'promotion', 'label': 'ترويج', 'icon': Icons.local_offer},
    {'value': 'new_arrival', 'label': 'وصل جديد', 'icon': Icons.new_releases},
    {'value': 'discount', 'label': 'خصم', 'icon': Icons.discount},
    {'value': 'event', 'label': 'حدث', 'icon': Icons.event},
    {'value': 'announcement', 'label': 'إعلان', 'icon': Icons.announcement},
  ];

  @override
  void initState() {
    super.initState();
    _controller = Get.find<MarketingControllerImp>();

    // إذا كان تعديل إعلان موجود
    if (widget.marketingToEdit != null) {
      _populateFormData(widget.marketingToEdit!);
    }

    // تعيين تواريخ افتراضية
    _startDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _endDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now().add(const Duration(days: 30)));
  }

  void _populateFormData(MarketingModel ad) {
    _titleArController.text = ad.marketingTitleAr;
    _titleEnController.text = ad.marketingTitleEn;
    _subtitleArController.text = ad.marketingSubtitleAr;
    _subtitleEnController.text = ad.marketingSubtitleEn;
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1200,
    );
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _controller.setSelectedImage(image.path);
      });
    }
  }

  Future<void> _takePhoto() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1200,
    );
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _controller.setSelectedImage(image.path);
      });
    }
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: widget.isDarkMode ? Colors.grey[900] : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Text(
                  'اختر مصدر الصورة',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: widget.isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),

              // Options
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildImageSourceOption(
                    icon: Icons.photo_library,
                    label: 'المعرض',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage();
                    },
                  ),
                  _buildImageSourceOption(
                    icon: Icons.camera_alt,
                    label: 'الكاميرا',
                    color: Colors.green,
                    onTap: () {
                      Navigator.pop(context);
                      _takePhoto();
                    },
                  ),
                  _buildImageSourceOption(
                    icon: Icons.link,
                    label: 'رابط',
                    color: Colors.purple,
                    onTap: () {
                      Navigator.pop(context);
                      _showUrlInput();
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    side: BorderSide(
                      color: widget.isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('إلغاء'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImageSourceOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: widget.isDarkMode ? Colors.grey[800] : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: widget.isDarkMode ? Colors.grey[700]! : color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 32,
              color: widget.isDarkMode ? Colors.white : color,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: widget.isDarkMode ? Colors.white : color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlInput() {
    TextEditingController urlController = TextEditingController();

    Get.dialog(
      Dialog(
        backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'أدخل رابط الصورة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: urlController,
                decoration: InputDecoration(
                  labelText: 'رابط الصورة',
                  labelStyle: TextStyle(
                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: widget.isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                  prefixIcon: Icon(
                    Icons.link,
                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
                style: TextStyle(
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      side: BorderSide(
                        color: widget.isDarkMode ? Colors.grey[700] !: Colors.grey[300]!,
                      ),
                    ),
                    child: const Text('إلغاء'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      if (urlController.text.isNotEmpty) {
                        Get.back();
                        Get.snackbar(
                          'تم الإضافة',
                          'سيتم دعم الروابط المباشرة في الإصدارات القادمة',
                          backgroundColor: Colors.blue,
                          colorText: Colors.white,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('إضافة'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              onSurface: widget.isDarkMode ? Colors.white : Colors.black,
            ),
            dialogBackgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedImage == null && widget.marketingToEdit == null) {
        Get.snackbar(
          'خطأ',
          'يرجى اختيار صورة للإعلان',
          backgroundColor: AppColor.dangerColor,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      final advertisement = MarketingModel(
        marketingTitleAr: _titleArController.text,
        marketingTitleEn: _titleEnController.text,
        marketingSubtitleAr: _subtitleArController.text,
        marketingSubtitleEn: _subtitleEnController.text,
        marketingImage: widget.marketingToEdit?.marketingImage ?? "temp.jpg",
      );

      if (widget.marketingToEdit != null) {
        // تعديل الإعلان
        advertisement.marketingId = widget.marketingToEdit!.marketingId;
        // هنا يمكنك إضافة دالة التعديل
        Get.snackbar(
          'نجاح',
          'تم تحديث الإعلان بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.back();
      } else {
        // إضافة إعلان جديد
        await _controller.addMarketing(advertisement, _selectedImage);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Container(
          width: 800,
          decoration: BoxDecoration(
            color: widget.isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 40,
                spreadRadius: 0,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.isDarkMode
                        ? [Colors.grey[900]!, Colors.grey[850]!]
                        : [AppColor.primaryColor.withOpacity(0.1), AppColor.primaryColor.withOpacity(0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColor.primaryColor, Colors.purple.shade600],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.primaryColor.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.marketingToEdit != null ? Icons.edit : Icons.add_circle_outline,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.marketingToEdit != null ? 'تعديل إعلان' : 'إعلان جديد',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: widget.isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              widget.marketingToEdit != null
                                  ? 'قم بتعديل بيانات الإعلان'
                                  : 'املأ البيانات لإضافة إعلان جديد',
                              style: TextStyle(
                                fontSize: 14,
                                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.close,
                          color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Form Content
              Padding(
                padding: const EdgeInsets.all(32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image Upload Section
                          Expanded(
                            flex: 2,
                            child: _buildImageSection(),
                          ),
                          const SizedBox(width: 32),

                          // Form Fields Section
                          Expanded(
                            flex: 3,
                            child: Column(
                              children: [
                                // Basic Information
                                _buildSectionHeader(
                                  icon: Icons.info_outline,
                                  title: 'المعلومات الأساسية',
                                  subtitle: 'أدخل العنوان والوصف للإعلان',
                                ),
                                const SizedBox(height: 20),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildTextField(
                                        controller: _titleArController,
                                        label: 'العنوان بالعربية',
                                        hint: 'أدخل العنوان بالعربية',
                                        icon: Icons.title,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildTextField(
                                        controller: _titleEnController,
                                        label: 'العنوان بالإنجليزية',
                                        hint: 'أدخل العنوان بالإنجليزية',
                                        icon: Icons.title,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildTextField(
                                        controller: _subtitleArController,
                                        label: 'الوصف بالعربية',
                                        hint: 'أدخل وصف مختصر بالعربية',
                                        maxLines: 3,
                                        icon: Icons.description,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildTextField(
                                        controller: _subtitleEnController,
                                        label: 'الوصف بالإنجليزية',
                                        hint: 'أدخل وصف مختصر بالإنجليزية',
                                        maxLines: 3,
                                        icon: Icons.description,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 32),

                                // Advanced Settings
                                _buildSectionHeader(
                                  icon: Icons.settings,
                                  title: 'الإعدادات المتقدمة',
                                  subtitle: 'تخصيص الإعلان',
                                ),
                                const SizedBox(height: 20),

                                // Type and Status
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildDropdownField(
                                        value: _selectedType,
                                        label: 'نوع الإعلان',
                                        items: _typeOptions,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedType = value!;
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildDropdownField(
                                        value: _selectedStatus,
                                        label: 'حالة الإعلان',
                                        items: _statusOptions,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedStatus = value!;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Dates
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildDateField(
                                        controller: _startDateController,
                                        label: 'تاريخ البدء',
                                        onTap: () => _selectDate(context, _startDateController),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildDateField(
                                        controller: _endDateController,
                                        label: 'تاريخ الانتهاء',
                                        onTap: () => _selectDate(context, _endDateController),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Budget and Priority
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildTextField(
                                        controller: _budgetController,
                                        label: 'الميزانية',
                                        hint: 'أدخل الميزانية',
                                        icon: Icons.attach_money,
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 8, left: 4),
                                            child: Text(
                                              'الأولوية: ${_priority.toInt()}',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                              ),
                                            ),
                                          ),
                                          Slider(
                                            value: _priority,
                                            min: 1,
                                            max: 10,
                                            divisions: 9,
                                            onChanged: (value) {
                                              setState(() {
                                                _priority = value;
                                              });
                                            },
                                            activeColor: AppColor.primaryColor,
                                            inactiveColor: widget.isDarkMode ? Colors.grey[700] : Colors.grey[300],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Actions
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.grey[900] : Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Tips
                            Row(
                              children: [
                                Icon(
                                  Icons.lightbulb_outline,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'نصائح: استخدم صور عالية الجودة وعناوين جذابة',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),

                            // Buttons
                            Row(
                              children: [
                                OutlinedButton(
                                  onPressed: () => Get.back(),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                    side: BorderSide(
                                      color: widget.isDarkMode ? Colors.grey[700] !: Colors.grey[300]!,
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('إلغاء'),
                                ),
                                const SizedBox(width: 16),
                                GetBuilder<MarketingControllerImp>(
                                    builder: (controller) {
                                      return ElevatedButton(
                                        onPressed: controller.isLoading ? null : _submitForm,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColor.primaryColor,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          elevation: 3,
                                          shadowColor: AppColor.primaryColor.withOpacity(0.3),
                                        ),
                                        child: controller.isLoading
                                            ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                            : Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              widget.marketingToEdit != null
                                                  ? Icons.save
                                                  : Icons.add_circle,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              widget.marketingToEdit != null ? 'حفظ التعديلات' : 'إضافة الإعلان',
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                ),
                              ],
                            ),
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
      ),
    );
  }

  Widget _buildImageSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey[900] : Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.image,
                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'صورة الإعلان',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const Spacer(),
              if (_selectedImage != null)
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedImage = null;
                    });
                  },
                  icon: Icon(
                    Icons.delete_outline,
                    color: AppColor.dangerColor,
                    size: 20,
                  ),
                  tooltip: 'حذف الصورة',
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Image Preview
          GestureDetector(
            onTap: _showImagePicker,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: widget.isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
                  width: 2,
                ),
              ),
              child: _selectedImage != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.file(
                  _selectedImage!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              )
                  : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: widget.isDarkMode ? Colors.grey[700] : Colors.grey[200],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_photo_alternate,
                      size: 40,
                      color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[400],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'انقر لاختيار صورة',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: widget.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'الحجم الموصى به: 1200x800',
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'الصيغ المدعومة: JPG, PNG, WEBP',
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Quick Upload Options
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildQuickUploadOption(
                icon: Icons.photo_library,
                label: 'المعرض',
                onTap: _pickImage,
              ),
              _buildQuickUploadOption(
                icon: Icons.camera_alt,
                label: 'التقاط',
                onTap: _takePhoto,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickUploadOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: widget.isDarkMode ? Colors.grey[800] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColor.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: AppColor.primaryColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: widget.isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: widget.isDarkMode ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.isDarkMode ? Colors.grey[700] !: Colors.grey[300]!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.isDarkMode ? Colors.grey[700] !: Colors.grey[300]!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColor.primaryColor,
                width: 2,
              ),
            ),
            prefixIcon: icon != null ? Icon(
              icon,
              color: widget.isDarkMode ? Colors.grey[500] : Colors.grey[500],
            ) : null,
            filled: true,
            fillColor: widget.isDarkMode ? Colors.grey[800] : Colors.white,
          ),
          style: TextStyle(
            color: widget.isDarkMode ? Colors.white : Colors.black,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String value,
    required String label,
    required List<Map<String, dynamic>> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: widget.isDarkMode ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: widget.isDarkMode ? Colors.grey[800] : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.isDarkMode ? Colors.grey[700] !: Colors.grey[300]!,
            ),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item['value'],
                child: Row(
                  children: [
                    if (item['icon'] != null)
                      Icon(
                        item['icon'],
                        color: item['color'] ?? Colors.grey,
                        size: 20,
                      ),
                    if (item['icon'] != null) const SizedBox(width: 8),
                    Text(
                      item['label'],
                      style: TextStyle(
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: onChanged,
            style: TextStyle(
              color: widget.isDarkMode ? Colors.white : Colors.black,
            ),
            dropdownColor: widget.isDarkMode ? Colors.grey[850] : Colors.white,
            borderRadius: BorderRadius.circular(12),
            icon: Icon(
              Icons.arrow_drop_down,
              color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: widget.isDarkMode ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.grey[800] : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[500],
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    controller.text.isEmpty ? 'اختر التاريخ' : controller.text,
                    style: TextStyle(
                      color: controller.text.isEmpty
                          ? (widget.isDarkMode ? Colors.grey[500] : Colors.grey[500])
                          : (widget.isDarkMode ? Colors.white : Colors.black),
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: widget.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}