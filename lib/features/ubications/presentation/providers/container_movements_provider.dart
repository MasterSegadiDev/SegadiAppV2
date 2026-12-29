import 'package:flutter_riverpod/legacy.dart';

import '../../../../app/di/injection_container.dart';
import '../viewmodels/container_movements_viewmodel.dart';
import '../viewmodels/container_movements_state.dart';

final containerMovementsProvider =
    StateNotifierProvider<ContainerMovementsViewModel, ContainerMovementsState>(
  (ref) => getIt<ContainerMovementsViewModel>(),
);
