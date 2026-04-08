import 'package:adminluxeaura/bindings/intialbinding.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/core/localization/changelocal.dart';
import 'package:adminluxeaura/core/localization/translation.dart';
import 'package:adminluxeaura/core/serveces/services.dart';
import 'package:adminluxeaura/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  await initialServices();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {}

  @override
  Widget build(BuildContext context) {
    LocalController localController = Get.put(LocalController());
    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      locale: localController.language,
      theme: ThemeData(
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            height: 2,
            color: AppColor.grey,
            fontFamily: 'BalooBhaijaan',
            fontSize: 18,
          ),
          headlineMedium: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 25,
            color: AppColor.darkGray,
            fontFamily: "Amiri",
          ),
          headlineLarge: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 50,
            color: Colors.black87,
            fontFamily: 'BalooBhaijaan',
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialBinding: InitialBindings(),
      getPages: routes,
    );
  }
}
