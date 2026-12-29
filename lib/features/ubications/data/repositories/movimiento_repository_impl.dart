import 'package:segadi/features/ubications/data/datasources/movimientos_remote_datasource.dart';
import 'package:segadi/features/ubications/domain/entities/register_container_movement.dart';

import '../../domain/repositories/registro_movimiento_repository.dart';
import '../models/container_movement_request_model.dart';

class MovimientoRepositoryImpl implements RegistroMovimientoRepository {
  final MovimientoRemoteDataSource remoteDataSource;

  MovimientoRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<void> registrarMovimiento(RegisterContainerMovement movimiento) async {
    final request = ContainerMovementRequestModel.fromEntity(movimiento);

    await remoteDataSource.registrarMovimiento(request);
  }
}
