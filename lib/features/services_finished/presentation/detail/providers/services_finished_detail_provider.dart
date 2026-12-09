import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:segadi/app/di/injection_container.dart';
import 'package:segadi/features/services_finished/domain/entities/services_finished_detail_entity.dart';
import 'package:segadi/features/services_finished/domain/usecases/get_services_finished_detail_use_case.dart';

final servicesFinishedDetailProvider =
    FutureProvider.family<ServicesFinishedDetailEntity, String>(
  (ref, idSolicitud) {
    return getIt<GetServicesFinishedDetailUseCase>()(idSolicitud);
  },
);
