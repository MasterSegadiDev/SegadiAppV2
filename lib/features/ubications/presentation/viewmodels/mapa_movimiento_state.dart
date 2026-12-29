import 'package:flutter/foundation.dart';
import 'package:segadi/features/ubications/domain/entities/container_movement_entity.dart';
import 'package:segadi/features/ubications/domain/entities/ubicacion_entity.dart';
import 'package:segadi/features/ubications/domain/entities/ubicaciones_mapa_entity.dart';
import 'package:segadi/features/ubications/enums/tipo_movimiento.dart';

enum EstadoVisualEspacio {
  normal,
  objetivo,
  bloqueador,
  origenManual,
  destinoManual,
  destinoValido,
  destinoInvalido,
}

enum PasoMovimiento {
  idle,

  // Piso -> Camión
  validarOrden,
  seleccionarContenedorBloqueador,
  seleccionarDestinoReacomodo,
  confirmarSalida,

  // Camión -> Piso
  seleccionarDestinoIngreso,
  confirmarIngreso,

  // Reacomodo Manual
  seleccionarOrigenManual,
  seleccionarDestinoManual,
  confirmarReacomodo,

  completado,
  error,
}

@immutable
class MapaMovimientoState {
  final bool isLoading;
  final bool isRegistrandoMovimiento;

  final String? error;
  final String? mensaje;

  final TipoMovimiento tipoMovimiento;
  final PasoMovimiento paso;

  final ContainerMovementEntity? ordenActiva;

  final UbicacionEntity? origen;
  final UbicacionEntity? destino;

  /// Contenedor principal del movimiento.
  final UbicacionEntity? contenedorObjetivo;

  /// Contenedor que bloquea al objetivo.
  final UbicacionEntity? bloqueador;

  final UbicacionesMapEntity? mapa;
  final UbicacionEntity? ubicacionDestino;
  final List<UbicacionEntity> bloqueadores;

  const MapaMovimientoState({
    required this.isLoading,
    required this.isRegistrandoMovimiento,
    required this.error,
    required this.mensaje,
    required this.tipoMovimiento,
    required this.paso,
    required this.ordenActiva,
    required this.origen,
    required this.destino,
    required this.contenedorObjetivo,
    required this.bloqueador,
    required this.mapa,
    this.ubicacionDestino,
    required this.bloqueadores,
  });

  factory MapaMovimientoState.initial() {
    return const MapaMovimientoState(
      isLoading: false,
      isRegistrandoMovimiento: false,
      error: null,
      mensaje: null,
      tipoMovimiento: TipoMovimiento.ninguno,
      paso: PasoMovimiento.idle,
      ordenActiva: null,
      origen: null,
      destino: null,
      contenedorObjetivo: null,
      bloqueador: null,
      mapa: null,
      ubicacionDestino: null,
      bloqueadores: [],
    );
  }

  MapaMovimientoState copyWith({
    bool? isLoading,
    bool? isRegistrandoMovimiento,
    String? error,
    String? mensaje,
    TipoMovimiento? tipoMovimiento,
    PasoMovimiento? paso,
    ContainerMovementEntity? ordenActiva,
    UbicacionEntity? origen,
    UbicacionEntity? destino,
    UbicacionEntity? contenedorObjetivo,
    UbicacionEntity? bloqueador,
    UbicacionesMapEntity? mapa,
    UbicacionEntity? ubicacionDestino,
    List<UbicacionEntity>? bloqueadores,
    bool clearError = false,
    bool clearMensaje = false,
    bool clearOrdenActiva = false,
    bool clearOrigen = false,
    bool clearDestino = false,
    bool clearBloqueador = false,
  }) {
    return MapaMovimientoState(
      isLoading: isLoading ?? this.isLoading,
      isRegistrandoMovimiento:
          isRegistrandoMovimiento ?? this.isRegistrandoMovimiento,
      error: clearError ? null : error ?? this.error,
      mensaje: clearMensaje ? null : mensaje ?? this.mensaje,
      tipoMovimiento: tipoMovimiento ?? this.tipoMovimiento,
      paso: paso ?? this.paso,
      ordenActiva: clearOrdenActiva ? null : ordenActiva ?? this.ordenActiva,
      origen: clearOrigen ? null : origen ?? this.origen,
      destino: clearDestino ? null : destino ?? this.destino,
      contenedorObjetivo: contenedorObjetivo ?? this.contenedorObjetivo,
      bloqueador: clearBloqueador ? null : bloqueador ?? this.bloqueador,
      mapa: mapa ?? this.mapa,
      ubicacionDestino: ubicacionDestino ?? this.ubicacionDestino,
      bloqueadores: bloqueadores ?? this.bloqueadores,
    );
  }

  bool get hayOrden => ordenActiva != null;
  bool get hayOrigen => origen != null;
  bool get hayDestino => destino != null;
  bool get hayBloqueador => bloqueador != null;

  bool get esReacomodo => tipoMovimiento == TipoMovimiento.reacomodoManual;
  bool get esPisoCamion => tipoMovimiento == TipoMovimiento.pisoCamion;
  bool get esCamionPiso => tipoMovimiento == TipoMovimiento.camionPiso;
}
