import '../../domain/entities/container_movement_entity.dart';
import '../../domain/repositories/container_movement_repository.dart';
import '../datasources/container_movement_remote_datasource.dart';
import '../mappers/container_movement_mapper.dart';

class ContainerMovementRepositoryImpl implements ContainerMovementRepository {
  final ContainerMovementRemoteDatasource datasource;

  const ContainerMovementRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<List<ContainerMovementEntity>> getContainerMovements() async {
    final models = await datasource.getContainerMovements();

    return ContainerMovementMapper.toEntityList(models);
  }
}
