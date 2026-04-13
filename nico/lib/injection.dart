import 'package:get_it/get_it.dart';

import 'features/login/network/auth_api_service.dart';
import 'features/login/data_source/auth_remote_data_source.dart';
import 'features/login/repository/auth_repository.dart';
import 'features/login/repository/auth_repository_impl.dart';
import 'features/login/bloc/login_bloc.dart';

final getIt = GetIt.instance;

void setup() {
  // Network
  getIt.registerLazySingleton(() => AuthApiService());

  // Data Source
  getIt.registerLazySingleton(
    () => AuthRemoteDataSource(getIt()),
  );

  // Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );

  // BLoC
  getIt.registerFactory(
    () => LoginBloc(getIt()),
  );
}