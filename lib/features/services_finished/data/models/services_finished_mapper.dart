import 'package:segadi/features/services_finished/data/models/services_finished_model.dart';

import '../../domain/entities/services_finished_entity.dart';

class ServicesFinishedMapper {
  static ServicesFinishedEntity toEntity(
    ServicesFinishedModel model,
  ) {
    return ServicesFinishedEntity(
      id: model.idRemision,
      idSolicitud: model.idSolicitud,
      service: model.numeroServicioRemision,
      client: model.clienteAsignado,
      origin: model.origen,
      destination: model.destino,
      scales:
          model.escalas?.where((scale) => scale.trim().isNotEmpty).toList() ??
              [],
      loadDate: model.fechaCarga,
      unloadDate: model.fechaDescarga,
      liquidationStatus: model.estatusLiquidacion,
      tripStatus: model.estatusViaje,
      referralStatus: model.referralStatus,
      responsible: model.responsable,
      serviceType: model.tipoServicio,
      isFinished: model.isFinished ?? false,
    );
  }

  static List<ServicesFinishedEntity> toEntityList(
    List<ServicesFinishedModel> models,
  ) {
    return models.map(toEntity).toList();
  }
}
