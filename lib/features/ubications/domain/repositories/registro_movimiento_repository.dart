import 'package:segadi/features/ubications/domain/entities/register_container_movement.dart';

abstract class RegistroMovimientoRepository {
  Future<void> registrarMovimiento(RegisterContainerMovement movimiento);
}
