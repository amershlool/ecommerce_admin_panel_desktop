import 'package:adminluxeaura/core/constant/routesname.dart';
import 'package:adminluxeaura/view/screen/home.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  //=====================INIT==============================
  GetPage(
    name: "/",
    page: () => const Home(),
    // middlewares: [MyMiddleware()],
  ),
  //GetPage(name: "/", page: ()=>const ProductDetails()),
  //GetPage(name: "/", page: ()=>const TestView()),
  //GetPage(name: "/", page: () => const Cart()),
  //=====================AUTH==============================
  // GetPage(name: AppRoutes.startAuth, page: () => const StartAuth()),
  // GetPage(name: AppRoutes.logIn, page: () => const Login()),
  // GetPage(name: AppRoutes.signup, page: () => const Signup()),
  // GetPage(
  //   name: AppRoutes.verificationSignUp,
  //   page: () => const VerificationSignUp(),
  // ),
  //=====================FORGOT==============================
  // GetPage(name: AppRoutes.forgot, page: () => const ForgotPassword()),
  // GetPage(name: AppRoutes.newPassword, page: () => const NewPassword()),
  // GetPage(
  //   name: AppRoutes.verificationPassword,
  //   page: () => const VerificationPassword(),
  // ),
  //=====================SUCCESS==============================
  // GetPage(name: AppRoutes.successSignup, page: () => const SuccessSignup()),
  //=====================Home==============================
  // GetPage(name: AppRoutes.homepage, page: () => const HomeScreen()),
  //=====================Items==============================
  // GetPage(name: AppRoutes.items, page: () => const Items()),
  //=====================Product==============================
  // GetPage(
  //   name: AppRoutes.product,
  //   page: () => const ProductDetails(),
  //   binding: BindingsBuilder(() {
  //     Get.lazyPut<ProductDetailsControllerImp>(
  //       () => ProductDetailsControllerImp(),
  //     );
  //   }),
  // ),
  //=====================ProductDetails==============================
  // GetPage(name: AppRoutes.productDetails, page: () => const ProductdetailsNew()),

  //=====================Favorite==============================
  // GetPage(name: AppRoutes.myFavorite, page: () =>  MyFavorite()),
  //=====================Settings==============================
  // GetPage(name: AppRoutes.settings, page: () => const Settings()),

  //=====================Cart==============================
  // GetPage(name: AppRoutes.cart, page: () => Cart()),
  // GetPage(name: AppRoutes.checkOut, page: () => CheckOut()),
  //=====================Address==============================
  // GetPage(name: AppRoutes.addressView, page: () => const AddressView()),
  // GetPage(name: AppRoutes.addressAdd, page: () => const AddressAdd()),
  // GetPage(name: AppRoutes.addressEdit, page: () => const AddressEdit()),
  //=====================Orders==============================
  // GetPage(name: AppRoutes.orders, page: () => const Orders()),
  // GetPage(
  //   name: AppRoutes.ordersHistory,
  //   page: () => const CustomOrdersListCardCondHistory(isAppBar: true),
  // ),
  //=====================Notification==============================
  // GetPage(name: AppRoutes.notification, page: () => const NotificationScreen()),
  //=====================Offers==============================
  // GetPage(name: AppRoutes.offers, page: () =>  Offers()),
  // GetPage(name: AppRoutes.allOffers, page: () =>  AllOffers()),
  //=====================FeaturedProducts==============================
  // GetPage(name: AppRoutes.featuredProducts, page: () =>  FeaturedProducts()),
  //=====================Categories==============================
  // GetPage(name: AppRoutes.categories, page: () =>  Categories()),
  //=====================Profile==============================
  // GetPage(name: AppRoutes.profile, page: () =>  Profile()),
  //=====================paymentMethods==============================
  // GetPage(name: AppRoutes.paymentMethods, page: () =>  PaymentMethods()),
  // GetPage(name: AppRoutes.addPaymentMethods, page: () =>  AddPaymentMethod()),


];
