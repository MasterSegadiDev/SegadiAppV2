import '../entities/container_movement_entity.dart';
import '../repositories/container_movement_repository.dart';

class GetContainerMovementsUseCase {
  final ContainerMovementRepository repository;

  const GetContainerMovementsUseCase(this.repository);

  Future<List<ContainerMovementEntity>> call() {
    return repository.getContainerMovements();
  }
}
