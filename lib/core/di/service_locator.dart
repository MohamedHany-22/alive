import 'package:get_it/get_it.dart';

import '../../features/splash/presentation/cubit/splash_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerFactory(() => SplashCubit());
}