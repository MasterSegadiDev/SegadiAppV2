import 'package:flutter/foundation.dart';

import '../../domain/entities/ubicacion_entity.dart';
import '../../domain/entities/register_container_movement.dart';
import '../../domain/usecases/registrar_movimiento_usecase.dart';

class PisoCamionViewModel extends ChangeNotifier {
  final RegistrarMovimientoUseCase registrarMovimientoUseCase;

  PisoCamionViewModel({
    required this.registrarMovimientoUseCase,
  });

  bool _isRegistrando = false;
  String? _error;
  String? _mensaje;

  bool get isRegistrando => _isRegistrando;
  String? get error => _error;
  String? get mensaje => _mensaje;

  void limpiarMensajes() {
    _error = null;
    _mensaje = null;
    notifyListeners();
  }

  Future<bool> registrarSalida({
    required UbicacionEntity origen,
    required String movementId,
  }) async {
    if (_isRegistrando) return false;

    try {
      _isRegistrando = true;
      _error = null;
      _mensaje = null;
      notifyListeners();

      // Validar ubicación
      if (origen.id.isEmpty) {
        throw Exception('La ubicación no tiene ID');
      }

      // Validar orden / movimiento
      if (movementId.isEmpty) {
        throw Exception('No existe una orden activa');
      }

      // Validar contenedor
      if (origen.serie == null || origen.serie!.isEmpty) {
        throw Exception('La ubicación no tiene contenedor asignado');
      }

      final movimiento = RegisterContainerMovement(
        comentarios: 'Salida de contenedor Piso-Camion',
        estadoContenedor: origen.estado,
        evidenciaBase64: null,
        movementId: movementId,
        nombreEvidencia: null,
        serieContenedor: origen.serie!,
        peso: 0.0,
        tipoMovimiento: 'Piso-Camion',
        ubicacionDestinoId: null,
        ubicacionOrigenId: origen.id,
      );

      await registrarMovimientoUseCase(movimiento);

      _mensaje = 'Salida Piso-Camión registrada correctamente';

      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isRegistrando = false;
      notifyListeners();
    }
  }
}
