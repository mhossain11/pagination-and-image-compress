
import '../../../core/util/enums/typedefs.dart';
import '../model/pageination/PageModel.dart';

abstract class HomeRepo{
  ResultFuture<PageModel> getData(String? nextUrl);
}
