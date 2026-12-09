import 'package:segadi/features/services_finished/data/models/services_finished_detail_model.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_model.dart';

abstract class ServicesFinishedRemoteDatasource {
  Future<List<ServicesFinishedModel>> getServicesFinished();
  Future<ServicesFinishedDetailModel> getDetail(String idSolicitud);
}
