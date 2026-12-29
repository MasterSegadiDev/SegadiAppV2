import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import 'package:segadi/core/theme/app_colors.dart';
import 'package:segadi/features/ubications/presentation/providers/container_movements_provider.dart';
import 'package:segadi/features/ubications/presentation/screens/mapa_contenedores_screen.dart';
import 'package:segadi/features/ubications/presentation/viewmodels/ubicaciones_mapa_viewmodel.dart';
import 'package:segadi/features/ubications/widgets/container_movement_card.dart';

class ContainerMovementsPage extends ConsumerStatefulWidget {
  const ContainerMovementsPage({super.key});

  @override
  ConsumerState<ContainerMovementsPage> createState() =>
      _ContainerMovementsPageState();
}

class _ContainerMovementsPageState
    extends ConsumerState<ContainerMovementsPage> {
  final TextEditingController _searchController = TextEditingController();

  late final UbicacionesMapaViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = GetIt.instance<UbicacionesMapaViewModel>();
    Future.microtask(() {
      ref.read(containerMovementsProvider.notifier).loadMovements();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(containerMovementsProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchField(),
            Expanded(
              child: _buildListContent(state),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingButtons(),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          ref.read(containerMovementsProvider.notifier).searchMovements(value);
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: 'Buscar contenedor, folio u operador',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _searchController.clear();
                    ref.read(containerMovementsProvider.notifier).clearSearch();
                    setState(() {});
                  },
                ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildListContent(dynamic state) {
    if (state.isLoading && state.movements.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryGreen,
        ),
      );
    }

    if (state.error != null && state.movements.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                color: AppColors.errorRed,
                size: 45,
              ),
              const SizedBox(height: 12),
              const Text(
                'No se pudieron cargar los movimientos',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                state.error.toString(),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(containerMovementsProvider.notifier).loadMovements();
                },
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(containerMovementsProvider.notifier).loadMovements(),
      child: state.filteredMovements.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 150),
                Center(
                  child: Text(
                    'No hay movimientos disponibles',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                ),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 150),
              itemCount: state.filteredMovements.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ContainerMovementCard(
                    movement: state.filteredMovements[index],
                    onTap: () async {
                      final movement = state.filteredMovements[index];

                      await vm.cargarMapa();

                      if (!mounted) return;

                      if (vm.state.mapa == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              vm.state.error ?? 'No se pudo cargar el mapa',
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GestionInventarioPage(
                            viewModel: vm,
                            movimiento: movement,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }

  Widget _buildFloatingButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        FloatingActionButton.extended(
          heroTag: 'reacomodo',
          onPressed: () async {
            // Evitar abrir el mapa si falla la carga
            await vm.cargarMapa();

            if (vm.state.mapa == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    vm.state.error ?? 'No se pudo cargar el mapa',
                  ),
                ),
              );
              return;
            }

            // Iniciar modo reacomodo
            vm.iniciarReacomodoManual();

            // Abrir mapa ya cargado
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => GestionInventarioPage(
                  viewModel: vm,
                ),
              ),
            );
          },
          icon: const Icon(
            Icons.swap_horiz,
            color: Colors.white,
          ),
          label: const Text(
            'Reacomodo',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal,
        ),
        const SizedBox(height: 12),
        FloatingActionButton.extended(
          heroTag: 'pesaje',
          onPressed: null,
          icon: const Icon(
            Icons.scale,
            color: Colors.white,
          ),
          label: const Text(
            'Pesaje',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.deepOrange,
        ),
      ],
    );
  }
}
