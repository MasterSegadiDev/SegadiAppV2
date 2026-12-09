import 'package:flutter_riverpod/legacy.dart';

import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';
import 'package:segadi/features/services_finished/domain/usecases/get_services_finished_use_case.dart';

import '../providers/services_state.dart';

class ServicesViewModel extends StateNotifier<ServicesFinishedState> {
  final GetServicesFinishedUseCase _getServicesFinishedUseCase;

  ServicesViewModel(this._getServicesFinishedUseCase)
      : super(ServicesFinishedState.initial());

  Future<void> loadServices() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
    );

    try {
      final services = await _getServicesFinishedUseCase();

      state = state.copyWith(
        isLoading: false,
        services: services,
        filteredServices: _filterServices(
          services,
          state.searchQuery,
        ),
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void searchServices(String query) {
    final filtered = _filterServices(
      state.services,
      query,
    );

    state = state.copyWith(
      searchQuery: query,
      filteredServices: filtered,
    );
  }

  void clearSearch() {
    state = state.copyWith(
      searchQuery: '',
      filteredServices: state.services,
    );
  }

  List<ServicesFinishedEntity> _filterServices(
    List<ServicesFinishedEntity> services,
    String query,
  ) {
    final search = query.trim().toLowerCase();

    if (search.isEmpty) {
      return services;
    }

    return services.where((service) {
      final searchableFields = [
        service.service,
        service.client,
        service.origin,
        service.destination,
        service.responsible,
        service.serviceType,
        service.referralStatus,
        service.tripStatus,
        ...service.scales,
      ];

      return searchableFields.any(
        (value) => value?.toLowerCase().contains(search) ?? false,
      );
    }).toList();
  }
}
