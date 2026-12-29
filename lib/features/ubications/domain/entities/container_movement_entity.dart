import 'package:segadi/features/ubications/enums/tipo_movimiento.dart';

class ContainerMovementEntity {
  final String? id;
  final String? containerMoved;
  final String? containerStatus;
  final String? status;
  final String? dateTime;
  final String? folio;
  final String? containerSerialNumber;
  final String? operatorName;
  final String? operatorId;
  final String? remission;
  final String? siteId;
  final String? siteName;
  final String? movementType;
  final String? containerLocation;
  final String? unit;
  final String? localUnit;
  final String? localUnitId;

  const ContainerMovementEntity({
    this.id,
    this.containerMoved,
    this.containerStatus,
    this.status,
    this.dateTime,
    this.folio,
    this.containerSerialNumber,
    this.operatorName,
    this.operatorId,
    this.remission,
    this.siteId,
    this.siteName,
    this.movementType,
    this.containerLocation,
    this.unit,
    this.localUnit,
    this.localUnitId,
  });

  TipoMovimiento get tipoMovimientoEnum {
    final tipo = (movementType ?? '').trim().toLowerCase();

    switch (tipo) {
      case 'piso-camion':
      case 'piso camion':
        return TipoMovimiento.pisoCamion;

      case 'camion-piso':
      case 'camion piso':
        return TipoMovimiento.camionPiso;

      case 'reacomodo manual':
      case 'reacomodo_manual':
        return TipoMovimiento.reacomodoManual;

      case 'reacomodo automatico':
      case 'reacomodo_automatico':
        return TipoMovimiento.reacomodoAutomatico;

      case 'pesaje':
        return TipoMovimiento.pesaje;

      default:
        return TipoMovimiento.ninguno;
    }
  }

  String get serieObjetivo {
    return containerSerialNumber ?? '';
  }

  String get area {
    final partes = (containerLocation ?? '').split('-');
    return partes.isNotEmpty ? partes[0].trim() : '';
  }

  int get espacio {
    final partes = (containerLocation ?? '').split('-');
    return partes.length > 1 ? int.tryParse(partes[1]) ?? 0 : 0;
  }

  int get nivel {
    final partes = (containerLocation ?? '').split('-');
    return partes.length > 2 ? int.tryParse(partes[2]) ?? 0 : 0;
  }
}
