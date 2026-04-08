import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:adminluxeaura/view/widget/order/details/build_product_tag_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_color_tag_order_details.dart';
import 'package:flutter/material.dart';

class BuildProductCardOrderDetails extends StatelessWidget {
  final bool isDarkMode;
  final OrdersDetailsModel product;

  const BuildProductCardOrderDetails({
    super.key,
    required this.isDarkMode,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      color: isDarkMode ? Colors.grey[800] : Colors.white,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? Colors.grey[700] : Colors.grey[100],
            image: product.imageUrl != null
                ? DecorationImage(
                    image: NetworkImage(
                      "${AppLink.imageItems}/${product.imageUrl}",
                    ),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: product.imageUrl == null
              ? Icon(
                  Icons.image,
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                )
              : null,
        ),
        title: Text(
          product.displayName,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : AppColor.black,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BuildProductTagOrderDetails(
                      label: 'الكمية',
                      value: '${product.countItems}',
                      color: Colors.blue,
                    ),
                    SizedBox(height: 10),

                    if (product.itemSize != null &&
                        product.itemSize!.isNotEmpty)
                      BuildProductTagOrderDetails(
                        label: 'الحجم',
                        value: "${product.itemSize}",
                        color: Colors.purple,
                      ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    if (product.hasDiscount)
                      BuildProductTagOrderDetails(
                        label: 'الخصم',
                        value: '${product.discount}%',
                        color: Colors.green,
                      ),
                    SizedBox(height: 10),

                    if (product.colorName != null &&
                        product.colorName!.isNotEmpty)
                      BuildColorTagOrderDetails(
                        label: 'اللون',
                        value: product.colorName!,
                        colorHex: product.colorHex,
                      ),

                  ],
                ),
                // إضافة تاغ اللون الجديد هنا
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'JD السعر الإجمالي لهذا المنتج بعد الخصم : ${product.totalItemPrice.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : AppColor.black,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'JD سعر الحبة الواحدة  لهذا المنتج قبل الخصم : ${product.originalPrice.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 13, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
