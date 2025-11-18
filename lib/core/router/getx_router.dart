import 'package:adunikbooklist/home/presentation/screen/home_screen.dart';
import 'package:get/get.dart';
import 'app_router.dart';

class GetAppRouter {
  List<GetPage> getRoutes() {
    return [

      GetPage(
        name: AppRoutes.initial,
        page: () =>  HomeScreen(),
        // Bindings for the splash screen if necessary
      ),
    ];
  }
}




