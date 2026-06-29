import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mobilefactory/app/routes/app_routes.dart';
import 'package:mobilefactory/app/services/dio_client.dart';
import 'app/routes/app_pages.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  /// ✅ attach token
  ApiClient.attachToken();

  /// 🔥 WRAP APP (ONLY CHANGE)
  runApp(
    const ZLockApp(),
  );
}

class ZLockApp extends StatelessWidget {
  const ZLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Mobile Factory",
      initialRoute: AppRoutes.SPLASH,
      getPages: AppPages.routes,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}