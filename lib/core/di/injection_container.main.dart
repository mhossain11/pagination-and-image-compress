import 'package:adunikbooklist/home/data/datasource/remote_data_src.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../../home/data/repo/home_repo_impl.dart';
import '../../home/domains/repo/home_repo.dart';
import '../../home/presentation/controller/home_controller.dart';


final sl = GetIt.instance;  //service locator

Future<void> init() async {
  sl.registerLazySingleton(http.Client.new);
  await _cacheInit();
}





Future<void> _cacheInit() async {
  // Registering AuthRemoteDataSrc if not already registered
  sl.registerLazySingleton<RemoteDataSource>(() =>
      RemoteDataSourceImpl(sl())); //object initialize and inject dependencies

  // Registering AuthRepo and its implementation
  sl.registerLazySingleton<HomeRepo>(
      () => HomeRepoImpl(sl<RemoteDataSource>()));

  // Registering AuthController
  sl.registerLazySingleton<HomeController>(
      () => HomeController(sl<HomeRepo>()));
}

