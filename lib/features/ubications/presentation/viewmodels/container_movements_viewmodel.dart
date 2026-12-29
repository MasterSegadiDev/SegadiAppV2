import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../domain/entities/container_movement_entity.dart';
import '../../domain/usecases/get_container_movements_usecase.dart';
import 'container_movements_state.dart';

class ContainerMovementsViewModel
    extends StateNotifier<ContainerMovementsState> {
  final GetContainerMovementsUseCase getMovementsUseCase;

  ContainerMovementsViewModel(this.getMovementsUseCase)
      : super(const ContainerMovementsState());

  Future<void> loadMovements() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
    );

    try {
      final movements = await getMovementsUseCase();

      state = state.copyWith(
        isLoading: false,
        movements: movements,
        filteredMovements: _filter(movements, state.searchQuery),
      );
    } catch (e, stackTrace) {
      debugPrint('Error cargando movimientos: $e');
      debugPrintStack(stackTrace: stackTrace);

      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void searchMovements(String query) {
    state = state.copyWith(
      searchQuery: query,
      filteredMovements: _filter(state.movements, query),
    );
  }

  void clearSearch() {
    state = state.copyWith(
      searchQuery: '',
      filteredMovements: state.movements,
    );
  }

  List<ContainerMovementEntity> _filter(
    List<ContainerMovementEntity> movements,
    String query,
  ) {
    if (query.trim().isEmpty) return movements;

    final value = query.toLowerCase().trim();

    return movements.where((movement) {
      return [
        movement.folio,
        movement.containerSerialNumber,
        movement.operatorName,
        movement.remission,
        movement.siteName,
        movement.movementType,
        movement.containerLocation,
        movement.unit,
        movement.localUnit,
        movement.status,
        movement.containerStatus,
      ].any(
        (field) => field?.toLowerCase().contains(value) ?? false,
      );
    }).toList();
  }
}
