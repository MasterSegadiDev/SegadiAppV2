import '../models/container_movement_request_model.dart';

abstract class MovimientoRemoteDataSource {
  Future<void> registrarMovimiento(
    ContainerMovementRequestModel request,
  );
}
