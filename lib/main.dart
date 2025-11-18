import 'package:adunikbooklist/home/presentation/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'controller_binder.dart';
import 'core/di/injection_container.main.dart';
import 'core/router/app_router.dart';
import 'core/router/getx_router.dart';


void increaseImageCache() {
  // Flutter binding initialize করা থাকলে
  final imageCache = PaintingBinding.instance.imageCache;

  // কতগুলো image cache রাখা হবে
  imageCache.maximumSize = 300; // default 100 → 300 images

  // max memory cache (bytes)
  imageCache.maximumSizeBytes = 200 * 1024 * 1024; // 200 MB
}

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  increaseImageCache();
//  runApp(const ProviderScope(child: MyApp()));
  runApp(
      ScreenUtilInit(
        designSize: const Size(360, 690),

        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context,child)=> MyApp(),
      ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.initial,
      initialBinding: ControllerBinder(),
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        bottomNavigationBarTheme:BottomNavigationBarThemeData(
            backgroundColor: Colors.white
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,),
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.white),
        useMaterial3: true,
      ),
      // home: HomeScreen(),
      getPages: GetAppRouter().getRoutes(),
    );
  }
}


