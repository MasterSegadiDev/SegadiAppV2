import 'package:flutter/foundation.dart';
import 'package:segadi/features/ubications/domain/entities/register_container_movement.dart';

import 'package:segadi/features/ubications/domain/entities/ubicacion_entity.dart';
import 'package:segadi/features/ubications/domain/usecases/get_mapa_ubicaciones_usecase.dart';
import 'package:segadi/features/ubications/domain/usecases/registrar_movimiento_usecase.dart';

class ReacomodoViewModel extends ChangeNotifier {
  final RegistrarMovimientoUseCase registrarMovimientoUseCase;
  final GetMapaUbicacionesUseCase getMapaUbicacionesUseCase;

  ReacomodoViewModel({
    required this.registrarMovimientoUseCase,
    required this.getMapaUbicacionesUseCase,
  });

  UbicacionEntity? _origen;
  UbicacionEntity? _destino;

  bool _isLoading = false;
  String? _error;
  String? _mensaje;

  UbicacionEntity? get origen => _origen;
  UbicacionEntity? get destino => _destino;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get mensaje => _mensaje;

  bool get puedeRegistrar => _origen != null && _destino != null;

  // =========================
  // SELECCIONAR ORIGEN
  // =========================

  void seleccionarOrigen(UbicacionEntity ubicacion) {
    if (!ubicacion.estaOcupado) {
      _error = 'El origen debe tener un contenedor.';
      notifyListeners();
      return;
    }

    _origen = ubicacion;
    _destino = null;
    _error = null;
    _mensaje = 'Selecciona la ubicación destino';

    notifyListeners();
  }

  // =========================
  // SELECCIONAR DESTINO
  // =========================

  void seleccionarDestino(UbicacionEntity ubicacion) {
    if (_origen == null) {
      _error = 'Primero selecciona el contenedor origen.';
      notifyListeners();
      return;
    }

    if (_origen!.id == ubicacion.id) {
      _error = 'El origen y destino no pueden ser iguales.';
      notifyListeners();
      return;
    }

    if (_origen!.area == ubicacion.area &&
        _origen!.espacio == ubicacion.espacio) {
      _error = 'No puedes reacomodar dentro del mismo espacio.';
      notifyListeners();
      return;
    }

    if (!ubicacion.estaLibre) {
      _error = 'La ubicación destino está ocupada.';
      notifyListeners();
      return;
    }

    _destino = ubicacion;
    _error = null;
    _mensaje = 'Destino seleccionado correctamente';

    notifyListeners();
  }

  // =========================
  // REGISTRAR REACOMODO
  // =========================

  Future<bool> registrarReacomodo(
    RegisterContainerMovement request,
  ) async {
    if (_origen == null || _destino == null) {
      _error = 'Selecciona origen y destino.';
      notifyListeners();
      return false;
    }

    if (request.ubicacionOrigenId != _origen!.id ||
        request.ubicacionDestinoId != _destino!.id) {
      _error =
          'Los datos del movimiento no coinciden con las ubicaciones seleccionadas.';
      notifyListeners();
      return false;
    }

    try {
      _isLoading = true;
      _error = null;
      _mensaje = null;

      notifyListeners();

      await registrarMovimientoUseCase.call(request);

      // Actualizar mapa desde el servidor solo después del éxito.
      await getMapaUbicacionesUseCase.execute();

      _isLoading = false;
      _mensaje = 'Reacomodo registrado correctamente';

      _origen = null;
      _destino = null;

      notifyListeners();

      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Error al registrar reacomodo: $e';

      notifyListeners();

      return false;
    }
  }

  // =========================
  // LIMPIAR SELECCION
  // =========================

  void limpiarSeleccion() {
    _origen = null;
    _destino = null;
    _error = null;
    _mensaje = null;

    notifyListeners();
  }
}
