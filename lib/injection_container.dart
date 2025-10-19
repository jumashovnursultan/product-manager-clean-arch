import 'package:get_it/get_it.dart';
import 'features/product/di/product_injection.dart';

final sl = GetIt.instance;

Future<void> init() async {
  initProductDependencies(sl);
}
