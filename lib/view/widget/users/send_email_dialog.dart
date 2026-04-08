import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class SendEmailDialog extends StatefulWidget {
  final UsersModel customer;
  final bool isDarkMode;

  const SendEmailDialog({
    super.key,
    required this.customer,
    required this.isDarkMode,
  });

  @override
  State<SendEmailDialog> createState() => _SendEmailDialogState();
}

class _SendEmailDialogState extends State<SendEmailDialog> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isSending = false;
  bool _sendCopyToAdmin = true;

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 500,
        decoration: BoxDecoration(
          color: widget.isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: widget.isDarkMode ? const Color(0xFF16161D) : AppColor.background2,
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
                        Icon(
                          Icons.email_outlined,
                          color: AppColor.accentColor,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'إرسال بريد إلكتروني',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: widget.isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              'إلى: ${widget.customer.usersEmail}',
                              style: TextStyle(
                                fontSize: 14,
                                color: widget.isDarkMode ? Colors.white70 : Colors.grey[600],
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
                        color: widget.isDarkMode ? Colors.white70 : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              // Body
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Subject
                    TextFormField(
                      controller: _subjectController,
                      decoration: InputDecoration(
                        labelText: 'عنوان الرسالة',
                        labelStyle: TextStyle(
                          color: widget.isDarkMode ? Colors.white70 : Colors.grey[700],
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors.grey[300]!,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors.grey[300]!,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.primaryColor,
                            width: 2,
                          ),
                        ),
                      ),
                      style: TextStyle(
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال عنوان الرسالة';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Message
                    TextFormField(
                      controller: _messageController,
                      maxLines: 8,
                      decoration: InputDecoration(
                        labelText: 'نص الرسالة',
                        labelStyle: TextStyle(
                          color: widget.isDarkMode ? Colors.white70 : Colors.grey[700],
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors.grey[300]!,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: widget.isDarkMode ? Colors.white24 : Colors.grey[300]!,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.primaryColor,
                            width: 2,
                          ),
                        ),
                        alignLabelWithHint: true,
                      ),
                      style: TextStyle(
                        color: widget.isDarkMode ? Colors.white : Colors.black,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال نص الرسالة';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Options
                    Row(
                      children: [
                        Checkbox(
                          value: _sendCopyToAdmin,
                          onChanged: (value) {
                            setState(() {
                              _sendCopyToAdmin = value ?? true;
                            });
                          },
                          activeColor: AppColor.primaryColor,
                        ),
                        Text(
                          'إرسال نسخة إلى البريد الإلكتروني للإدارة',
                          style: TextStyle(
                            fontSize: 14,
                            color: widget.isDarkMode ? Colors.white70 : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: _isSending ? null : () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: widget.isDarkMode ? Colors.white70 : Colors.grey[700],
                            side: BorderSide(
                              color: widget.isDarkMode ? Colors.white24 : Colors.grey[300]!,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          ),
                          child: const Text('إلغاء'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _isSending ? null : _sendEmail,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          ),
                          child: _isSending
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
                              Icon(Icons.send_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('إرسال'),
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
        ),
      ),
    );
  }

  Future<void> _sendEmail() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSending = true;
      });

      // محاكاة إرسال البريد
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isSending = false;
      });

      Get.back();

      Get.snackbar(
        'تم الإرسال',
        'تم إرسال البريد الإلكتروني بنجاح إلى ${widget.customer.usersEmail}',
        backgroundColor: Colors.blueAccent,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }
}