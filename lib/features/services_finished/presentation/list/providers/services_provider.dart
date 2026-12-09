import 'package:flutter_riverpod/legacy.dart';
import 'package:segadi/app/di/injection_container.dart';

import '../viewmodels/services_viewmodel.dart';
import 'services_state.dart';

final servicesFinishedProvider =
    StateNotifierProvider<ServicesViewModel, ServicesFinishedState>(
  (ref) => getIt<ServicesViewModel>(),
);
