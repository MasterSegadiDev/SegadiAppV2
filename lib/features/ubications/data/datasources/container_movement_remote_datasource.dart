import '../models/container_movement_model.dart';

abstract class ContainerMovementRemoteDatasource {
  Future<List<ContainerMovementModel>> getContainerMovements();
}
