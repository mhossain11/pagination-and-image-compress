
import 'package:get/get.dart';
import 'core/di/injection_container.main.dart';
import 'home/presentation/controller/home_controller.dart';

class ControllerBinder extends Bindings{

  @override
  void dependencies() {
    Get.put(HomeController(sl()));


  }

}