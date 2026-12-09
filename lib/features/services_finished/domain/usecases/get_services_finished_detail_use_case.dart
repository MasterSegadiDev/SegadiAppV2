import 'package:segadi/features/services_finished/domain/repositories/services_finished_repository.dart';

import '../entities/services_finished_detail_entity.dart';

class GetServicesFinishedDetailUseCase {
  final ServicesFinishedRepository repository;

  const GetServicesFinishedDetailUseCase(this.repository);

  Future<ServicesFinishedDetailEntity> call(String idSolicitud) {
    return repository.getDetail(idSolicitud);
  }
}
