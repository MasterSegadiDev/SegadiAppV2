import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:segadi/features/ubications/presentation/screens/mapa_contenedores_screen.dart';

import '../viewmodels/ubicaciones_mapa_viewmodel.dart';

class GestionInventarioRoute {
  Widget build() {
    final viewModel = GetIt.I<UbicacionesMapaViewModel>();

    return GestionInventarioPage(
      viewModel: viewModel,
    );
  }
}
