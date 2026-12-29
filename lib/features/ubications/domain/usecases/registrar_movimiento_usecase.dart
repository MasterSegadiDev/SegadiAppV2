import 'package:segadi/features/ubications/domain/entities/register_container_movement.dart';
import 'package:segadi/features/ubications/domain/repositories/registro_movimiento_repository.dart';

class RegistrarMovimientoUseCase {
  final RegistroMovimientoRepository repository;

  RegistrarMovimientoUseCase(this.repository);

  Future<void> call(RegisterContainerMovement movimiento) {
    return repository.registrarMovimiento(movimiento);
  }
}
