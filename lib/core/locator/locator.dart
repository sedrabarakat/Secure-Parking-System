import 'package:get_it/get_it.dart';
import 'package:information_security/features/auth/data/data_source/remote.dart';
import 'package:information_security/features/auth/data/repo_impl_auth/auth_repo_impl.dart';
import 'package:information_security/features/auth/domain/auth_repo/auth_repo.dart';
import 'package:information_security/features/auth/domain/auth_usecase/auth_usecases.dart';
import 'package:information_security/features/home/data/data_source/remote.dart';
import 'package:information_security/features/home/data/repo_impl/repository_impl.dart';
import 'package:information_security/features/home/domain/repo/repository.dart';
import 'package:information_security/features/home/domain/usecase/usecase.dart';
import '../domain/network/bloc/network_bloc.dart';
import '../domain/network/dio_services/dio_helper.dart';
import '../domain/network/network_info.dart';
import '../domain/network/services/api_service.dart';
import '../domain/network/services/api_services_impl.dart';


final GetIt getIt = GetIt.instance;

Future<void> locatorSetUp() async {
  //api services
  getIt.registerLazySingleton<ApiServices>(()=>ApiServicesImp(DioHelper().dio));

  // network 
  getIt.registerFactory(() => NetworkBloc(getIt<NetworkInfoImpl>()));
  getIt.registerLazySingleton(() => NetworkInfoImpl());

  //Auth
  getIt.registerLazySingleton<AuthRemoteSource>(()=>AuthRemoteImpl(getIt<ApiServices>()));

  getIt.registerLazySingleton<AuthRepo>(()=>AuthRepoImpl(getIt<AuthRemoteSource>()));

  getIt.registerLazySingleton<AuthUseCases>(()=>AuthUseCases(getIt<AuthRepo>()));

  //Home
  getIt.registerLazySingleton<HomeRemoteDataSource>(()=>HomeRemoteDataSourceImpl(getIt<ApiServices>()));

  getIt.registerLazySingleton<HomeRepository>(()=>HomeRepositoryImpl(getIt<HomeRemoteDataSource>()));

  getIt.registerLazySingleton<HomeUseCase>(()=>HomeUseCase(getIt<HomeRepository>()));




}
