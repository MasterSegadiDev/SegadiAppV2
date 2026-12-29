import 'package:flutter_riverpod/legacy.dart';
import 'package:segadi/app/di/injection_container.dart';
import 'package:segadi/features/ubications/domain/usecases/get_mapa_ubicaciones_usecase.dart';
import 'package:segadi/features/ubications/domain/usecases/registrar_movimiento_usecase.dart';
import 'package:segadi/features/ubications/presentation/viewmodels/reacomodo_viewmodel.dart';

final reacomodoViewModelProvider =
    ChangeNotifierProvider<ReacomodoViewModel>((ref) {
  return ReacomodoViewModel(
    registrarMovimientoUseCase: getIt<RegistrarMovimientoUseCase>(),
    getMapaUbicacionesUseCase: getIt<GetMapaUbicacionesUseCase>(),
  );
});
