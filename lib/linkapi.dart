class AppLink{
  static const String server = "http://localhost/backendPHP/BackendLUX/admin";
  // static const String server = "https://94db677233bc.ngrok-free.app/lux";
  static const String test = "$server/test.php";
  //=========================ImagePath==============================//
  static const String imageStatic = "http://localhost/backendPHP/BackendLUX";
  //static const String imageStatic =  "$server/";
  static const String imageCategories =  "$imageStatic/categories";
  static const String imageItems =  "$imageStatic/items/image_item";
  static const String imageAdvertisements =  "$imageStatic/marketing/imageMarketing";

//=========================Coupon==============================//
  static const String addCoupon = "$server/coupon/coupon_add.php";
  static const String viewCoupon = "$server/coupon/coupon_view.php";
  static const String deleteCoupon = "$server/coupon/coupon_delete.php";
//=========================Item==============================//
  static const String viewItem = "$server/item/item_view.php";
  static const String addItem = "$server/item/item_add.php";
  // static const String deleteItem = "$server/item/item_view.php";
  static const String updateItem = "$server/item/item_update.php";
  static const String removeItem = "$server/item/remove_item.php";
  //=========================Categories==============================//
  static const String viewCategories = "$server/categories/categories_view.php";
  //=========================Image==============================//
  static const String uploadImage = "$server/item/image_upload.php";
  static const String deleteImage = "$server/item/image_delete.php";
  static const String switchMainImage = "$server/item/switch_main_image.php";
//=========================ItemDetails==============================//
  static const String detailsItem = "$server/item/item_details.php";
//=========================Users==============================//
  static const String viewUsers = "$server/users/users_view.php";
  static const String viewOrdersUser = "$server/users/user_order.php";
//=========================Sizes==============================//
  static const String itemSizes = "$server/item/sizes/item_sizes_view.php";
  static const String itemSizesDelete = "$server/item/sizes/item_sizes_delete.php";
  static const String itemSizesAdd = "$server/item/sizes/item_sizes_add.php";
//=========================Colors==============================//
  static const String itemColors = "$server/item/colors/item_colors_view.php";
  static const String itemColorsDelete = "$server/item/colors/item_colors_delete.php";
  static const String itemColorsAdd = "$server/item/colors/item_colors_add.php";
//=========================Orders==============================//
  static const String ordersView = "$server/orders/orders_view.php";
  static const String ordersViewDetails = "$server/orders/orders_view_details.php";
  static const String approvedOrder = "$server/orders/order_approved.php";
  static const String cancelledOrder = "$server/orders/order_cancelled.php";
  static const String deliveredOrder = "$server/orders/order_delivered.php";
  static const String onTheWayOrder = "$server/orders/order_on_the_way.php";
//=========================Marketing==============================//
  static const String addMarketing = "$server/marketing/add_marketing.php";
  static const String viewMarketing = "$server/marketing/view_marketing.php";
  static const String removeMarketing = "$server/marketing/delete_marketing.php";
  static const String deleteMarketingImage = "$server/marketing/delete_marketing.php";
  static const String updateMarketingImage = "$server/marketing/uploadMarketingImage_marketing.php";
  static const String uploadMarketingImage = "$server/marketing/uploadMarketingImage_marketing.php";


}