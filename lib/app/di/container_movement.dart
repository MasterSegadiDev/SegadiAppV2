import 'package:segadi/features/ubications/data/datasources/container_movement_remote_datasource.dart';
import 'package:segadi/features/ubications/data/datasources/container_movement_remote_datasource_impl.dart';
import 'package:segadi/features/ubications/data/repositories/container_movement_repository_impl.dart';
import 'package:segadi/features/ubications/domain/repositories/container_movement_repository.dart';
import 'package:segadi/features/ubications/domain/usecases/get_container_movements_usecase.dart';
import 'package:segadi/features/ubications/presentation/viewmodels/container_movements_viewmodel.dart';

import 'injection_container.dart';

void initContainerMovementsDependencies() {
  getIt.registerLazySingleton<ContainerMovementRemoteDatasource>(
    () => ContainerMovementRemoteDatasourceImpl(),
  );

  getIt.registerLazySingleton<ContainerMovementRepository>(
    () => ContainerMovementRepositoryImpl(
      datasource: getIt<ContainerMovementRemoteDatasource>(),
    ),
  );

  getIt.registerLazySingleton<GetContainerMovementsUseCase>(
    () => GetContainerMovementsUseCase(
      getIt<ContainerMovementRepository>(),
    ),
  );

  getIt.registerFactory<ContainerMovementsViewModel>(
    () => ContainerMovementsViewModel(
      getIt<GetContainerMovementsUseCase>(),
    ),
  );
}
