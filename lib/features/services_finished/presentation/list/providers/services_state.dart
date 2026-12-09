import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';

class ServicesFinishedState {
  final bool isLoading;
  final List<ServicesFinishedEntity> services;
  final List<ServicesFinishedEntity> filteredServices;
  final String searchQuery;
  final String? error;

  const ServicesFinishedState({
    this.isLoading = false,
    this.services = const [],
    this.filteredServices = const [],
    this.searchQuery = '',
    this.error,
  });

  ServicesFinishedState copyWith({
    bool? isLoading,
    List<ServicesFinishedEntity>? services,
    List<ServicesFinishedEntity>? filteredServices,
    String? searchQuery,
    String? error,
    bool clearError = false,
  }) {
    return ServicesFinishedState(
      isLoading: isLoading ?? this.isLoading,
      services: services ?? this.services,
      filteredServices: filteredServices ?? this.filteredServices,
      searchQuery: searchQuery ?? this.searchQuery,
      error: clearError ? null : error ?? this.error,
    );
  }

  factory ServicesFinishedState.initial() {
    return const ServicesFinishedState();
  }
}
