import 'package:segadi/features/services_finished/domain/entities/services_finished_detail_entity.dart';
import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';

abstract class ServicesFinishedRepository {
  Future<List<ServicesFinishedEntity>> getServicesFinished();
  Future<ServicesFinishedDetailEntity> getDetail(String idSolicitud);
}
