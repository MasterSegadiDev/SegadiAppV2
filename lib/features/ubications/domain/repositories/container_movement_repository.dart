import '../entities/container_movement_entity.dart';

abstract class ContainerMovementRepository {
  Future<List<ContainerMovementEntity>> getContainerMovements();
}
