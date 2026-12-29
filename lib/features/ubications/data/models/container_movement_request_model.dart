import 'package:segadi/features/ubications/domain/entities/register_container_movement.dart';

class ContainerMovementRequestModel {
  final String? comentarios;
  final String? estadoContenedor;
  final String? evidenciaBase64;
  final String? movementId;
  final String? nombreEvidencia;
  final String? numeroSerieContenedor;
  final double? peso;
  final String? tipoMovimiento;
  final String? ubicacionDestinoId;
  final String? ubicacionOrigenId;

  const ContainerMovementRequestModel({
    required this.comentarios,
    required this.estadoContenedor,
    this.evidenciaBase64,
    this.movementId,
    this.nombreEvidencia,
    required this.numeroSerieContenedor,
    required this.peso,
    required this.tipoMovimiento,
    required this.ubicacionDestinoId,
    required this.ubicacionOrigenId,
  });

  factory ContainerMovementRequestModel.fromEntity(
    RegisterContainerMovement entity,
  ) {
    return ContainerMovementRequestModel(
      comentarios: entity.comentarios,
      estadoContenedor: entity.estadoContenedor,
      evidenciaBase64: entity.evidenciaBase64,
      movementId: entity.movementId,
      nombreEvidencia: entity.nombreEvidencia,
      numeroSerieContenedor: entity.serieContenedor,
      peso: entity.peso,
      tipoMovimiento: entity.tipoMovimiento,
      ubicacionDestinoId: entity.ubicacionDestinoId,
      ubicacionOrigenId: entity.ubicacionOrigenId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'comentarios': comentarios,
      'estado_contenedor': estadoContenedor,
      'evidencia_base64': evidenciaBase64,
      'movement_id': movementId,
      'nombre_evidencia': nombreEvidencia,
      'numero_serie_contenedor': numeroSerieContenedor,
      'peso': peso,
      'tipo_movimiento': tipoMovimiento,
      'ubicacion_destino_id': ubicacionDestinoId,
      'ubicacion_origen_id': ubicacionOrigenId,
    };
  }
}
