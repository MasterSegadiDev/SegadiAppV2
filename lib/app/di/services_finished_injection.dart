import 'package:get_it/get_it.dart';

import 'package:segadi/features/services_finished/data/datasources/services_finished_remote_data_source.dart';
import 'package:segadi/features/services_finished/data/datasources/services_finished_remote_data_source_impl.dart';
import 'package:segadi/features/services_finished/data/repositories/services_finished_repository_impl.dart';

import 'package:segadi/features/services_finished/domain/repositories/services_finished_repository.dart';
import 'package:segadi/features/services_finished/domain/usecases/get_services_finished_detail_use_case.dart';
import 'package:segadi/features/services_finished/domain/usecases/get_services_finished_use_case.dart';
import 'package:segadi/features/services_finished/presentation/list/viewmodels/services_viewmodel.dart';

final getIt = GetIt.instance;

void initServicesFinishedDependencies() {
  // DATA SOURCE
  getIt.registerLazySingleton<ServicesFinishedRemoteDatasource>(
    () => ServicesFinishedRemoteDataSourceImpl(),
  );

  // REPOSITORY
  getIt.registerLazySingleton<ServicesFinishedRepository>(
    () => ServicesFinishedRepositoryImpl(
      remoteDatasource: getIt<ServicesFinishedRemoteDatasource>(),
    ),
  );

  // USE CASE
  getIt.registerLazySingleton<GetServicesFinishedUseCase>(
    () => GetServicesFinishedUseCase(
      getIt<ServicesFinishedRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetServicesFinishedDetailUseCase>(
    () => GetServicesFinishedDetailUseCase(
      getIt<ServicesFinishedRepository>(),
    ),
  );

  // VIEW MODEL
  getIt.registerFactory<ServicesViewModel>(
    () => ServicesViewModel(
      getIt<GetServicesFinishedUseCase>(),
    ),
  );
}
