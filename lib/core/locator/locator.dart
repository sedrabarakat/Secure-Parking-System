
import 'package:get_it/get_it.dart';

import '../domain/network/bloc/network_bloc.dart';
import '../domain/network/dio_services/dio_helper.dart';
import '../domain/network/network_info.dart';
import '../domain/network/services/api_service.dart';
import '../domain/network/services/api_services_impl.dart';


final GetIt getIt = GetIt.instance;

Future<void> locatorSetUp() async {
  //api services
  getIt.registerLazySingleton<ApiServices>(
          ()=>ApiServicesImp(DioHelper().dio));
  // network 
  getIt.registerFactory(() => NetworkBloc(getIt<NetworkInfoImpl>()));
  getIt.registerLazySingleton(() => NetworkInfoImpl());




}
