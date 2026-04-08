import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class AdminPasswordDialog extends StatefulWidget {
  final VoidCallback onSuccess;
  final bool isDarkMode;

  const AdminPasswordDialog({
    super.key,
    required this.onSuccess,
    required this.isDarkMode,
  });

  @override
  State<AdminPasswordDialog> createState() => _AdminPasswordDialogState();
}

class _AdminPasswordDialogState extends State<AdminPasswordDialog> {
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _showPassword = false;

  // كلمة مرور الأدمن (يجب تخزينها بشكل آمن في production)
  final String _adminPassword = '123456';

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 400,
        decoration: BoxDecoration(
          color: widget.isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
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
                color: widget.isDarkMode ? const Color(0xFF16161D) : AppColor
                    .background2,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColor.dangerColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.admin_panel_settings_outlined,
                          color: AppColor.dangerColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'تحقق من صلاحية الأدمن',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: widget.isDarkMode ? Colors.white : Colors
                                  .black,
                            ),
                          ),
                          Text(
                            'يجب إدخال كلمة مرور الأدمن للمتابعة',
                            style: TextStyle(
                              fontSize: 14,
                              color: widget.isDarkMode ? Colors.white70 : Colors
                                  .grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(
                      Icons.close,
                      color: widget.isDarkMode ? Colors.white70 : Colors
                          .grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Security Icon
                    Icon(
                      Icons.lock_outlined,
                      size: 64,
                      color: AppColor.primaryColor.withOpacity(0.5),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'هذه المنطقة مخصصة للأدمن فقط',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      'يجب إدخال كلمة مرور الأدمن للوصول إلى إدارة المستخدم',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: widget.isDarkMode ? Colors.white70 : Colors
                            .grey[600],
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Password Field
                    TextFormField(
                      controller: _passwordController,
                      obscureText: !_showPassword,
                      decoration: InputDecoration(
                        labelText: 'كلمة مرور الأدمن',
                        labelStyle: TextStyle(
                          color: widget.isDarkMode ? Colors.white70 : Colors
                              .grey[700],
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors
                                .grey[300]!,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors
                                .grey[300]!,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.primaryColor,
                            width: 2,
                          ),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _showPassword = !_showPassword;
                            });
                          },
                          icon: Icon(
                            _showPassword ? Icons.visibility_off : Icons
                                .visibility,
                            color: widget.isDarkMode ? Colors.white70 : Colors
                                .grey[600],
                          ),
                        ),
                      ),
                      style: TextStyle(
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال كلمة المرور';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Warning Message
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColor.dangerColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColor.dangerColor.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.warning_outlined,
                            color: AppColor.dangerColor,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'هذه الصلاحية تتيح لك التحكم الكامل في حساب المستخدم',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColor.dangerColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: _isLoading ? null : () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: widget.isDarkMode
                                ? Colors.white70
                                : Colors.grey[700],
                            side: BorderSide(
                              color: widget.isDarkMode ? Colors.white24 : Colors
                                  .grey[300]!,
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 12),
                          ),
                          child: const Text('إلغاء'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _isLoading ? null : _verifyPassword,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.dangerColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 12),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.verified_user_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('تحقق'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _verifyPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // محاكاة التحقق من كلمة المرور
      await Future.delayed(const Duration(seconds: 1));

      if (_passwordController.text == _adminPassword) {
        Get.back();
        widget.onSuccess();

        Get.snackbar(
          'تم التحقق بنجاح',
          'تم التحقق من صلاحيات الأدمن بنجاح',
          backgroundColor: Colors.blueAccent,
          colorText: Colors.white,
        );
      } else {
        setState(() {
          _isLoading = false;
        });

        Get.snackbar(
          'خطأ في كلمة المرور',
          'كلمة المرور غير صحيحة',
          backgroundColor: AppColor.dangerColor,
          colorText: Colors.white,
        );
      }
    }
  }
}