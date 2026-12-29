import 'package:segadi/app/di/injection_container.dart';
import 'package:segadi/features/ubications/data/datasources/movimientos_remote_datasource.dart';

// Ubicaciones
import 'package:segadi/features/ubications/data/datasources/ubicaciones_remote_datasource.dart';
import 'package:segadi/features/ubications/data/datasources/ubicaciones_remote_datasource_impl.dart';
import 'package:segadi/features/ubications/data/repositories/ubicaciones_repository_impl.dart';
import 'package:segadi/features/ubications/domain/repositories/ubicaciones_repository.dart';
import 'package:segadi/features/ubications/domain/usecases/get_mapa_ubicaciones_usecase.dart';

// Registro de movimientos
import 'package:segadi/features/ubications/data/datasources/movimiento_remote_datasource_impl.dart';
import 'package:segadi/features/ubications/data/repositories/movimiento_repository_impl.dart';
import 'package:segadi/features/ubications/domain/repositories/registro_movimiento_repository.dart';
import 'package:segadi/features/ubications/domain/usecases/registrar_movimiento_usecase.dart';

// ViewModel
import 'package:segadi/features/ubications/presentation/viewmodels/ubicaciones_mapa_viewmodel.dart';
import 'package:segadi/features/ubications/presentation/viewmodels/piso_camion_viewmodel.dart';

Future<void> setupMovementContainerDependencies() async {
  // =========================
  // UBICACIONES
  // =========================

  getIt.registerLazySingleton<UbicacionesRemoteDataSource>(
    () => UbicacionesRemoteDataSourceImpl(),
  );

  getIt.registerLazySingleton<UbicacionesRepository>(
    () => UbicacionesRepositoryImpl(
      remoteDataSource: getIt<UbicacionesRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<GetMapaUbicacionesUseCase>(
    () => GetMapaUbicacionesUseCase(
      getIt<UbicacionesRepository>(),
    ),
  );

  // =========================
  // REGISTRO DE MOVIMIENTOS
  // =========================

  getIt.registerLazySingleton<MovimientoRemoteDataSource>(
    () => MovimientoRemoteDataSourceImpl(),
  );

  getIt.registerLazySingleton<RegistroMovimientoRepository>(
    () => MovimientoRepositoryImpl(
      remoteDataSource: getIt<MovimientoRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<RegistrarMovimientoUseCase>(
    () => RegistrarMovimientoUseCase(
      getIt<RegistroMovimientoRepository>(),
    ),
  );

  // =========================
  // VIEWMODEL
  // =========================

  getIt.registerFactory<UbicacionesMapaViewModel>(
    () => UbicacionesMapaViewModel(
      getMapaUbicacionesUseCase: getIt<GetMapaUbicacionesUseCase>(),
      registrarMovimientoUseCase: getIt<RegistrarMovimientoUseCase>(),
    ),
  );

  getIt.registerFactory<PisoCamionViewModel>(
    () => PisoCamionViewModel(
      registrarMovimientoUseCase: getIt<RegistrarMovimientoUseCase>(),
    ),
  );
}
