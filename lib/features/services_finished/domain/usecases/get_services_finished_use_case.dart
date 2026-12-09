import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';
import 'package:segadi/features/services_finished/domain/repositories/services_finished_repository.dart';

class GetServicesFinishedUseCase {
  final ServicesFinishedRepository repository;

  const GetServicesFinishedUseCase(this.repository);

  Future<List<ServicesFinishedEntity>> call() {
    return repository.getServicesFinished();
  }
}
