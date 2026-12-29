import '../../domain/entities/container_movement_entity.dart';
import '../models/container_movement_model.dart';

class ContainerMovementMapper {
  static ContainerMovementEntity toEntity(
    ContainerMovementModel model,
  ) {
    return ContainerMovementEntity(
      id: model.id,
      containerMoved: model.contenedorMovido,
      containerStatus: model.estadoContenedor,
      status: model.estatus,
      dateTime: model.fechaHora,
      folio: model.folio,
      containerSerialNumber: model.numeroSerieContenedor,
      operatorName: model.operador,
      operatorId: model.operadorId,
      remission: model.remision,
      siteId: model.sitioId,
      siteName: model.sitioNombre,
      movementType: model.tipoMovimiento,
      containerLocation: model.ubicacionContenedor,
      unit: model.unidad,
      localUnit: model.unidadLocal,
      localUnitId: model.unidadLocalId,
    );
  }

  static List<ContainerMovementEntity> toEntityList(
    List<ContainerMovementModel> models,
  ) {
    return models.map(toEntity).toList();
  }
}
