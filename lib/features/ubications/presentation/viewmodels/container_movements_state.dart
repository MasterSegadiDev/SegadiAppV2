import '../../domain/entities/container_movement_entity.dart';

class ContainerMovementsState {
  final bool isLoading;
  final List<ContainerMovementEntity> movements;
  final List<ContainerMovementEntity> filteredMovements;
  final String searchQuery;
  final String? error;

  const ContainerMovementsState({
    this.isLoading = false,
    this.movements = const [],
    this.filteredMovements = const [],
    this.searchQuery = '',
    this.error,
  });

  ContainerMovementsState copyWith({
    bool? isLoading,
    List<ContainerMovementEntity>? movements,
    List<ContainerMovementEntity>? filteredMovements,
    String? searchQuery,
    String? error,
    bool clearError = false,
  }) {
    return ContainerMovementsState(
      isLoading: isLoading ?? this.isLoading,
      movements: movements ?? this.movements,
      filteredMovements: filteredMovements ?? this.filteredMovements,
      searchQuery: searchQuery ?? this.searchQuery,
      error: clearError ? null : error ?? this.error,
    );
  }
}
