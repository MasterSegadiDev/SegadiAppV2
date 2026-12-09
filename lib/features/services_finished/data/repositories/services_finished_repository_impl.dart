import 'package:segadi/features/services_finished/data/datasources/services_finished_remote_data_source.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_detail_mapper.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_mapper.dart';
import 'package:segadi/features/services_finished/domain/entities/services_finished_detail_entity.dart';
import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';
import 'package:segadi/features/services_finished/domain/repositories/services_finished_repository.dart';

class ServicesFinishedRepositoryImpl implements ServicesFinishedRepository {
  final ServicesFinishedRemoteDatasource remoteDatasource;

  ServicesFinishedRepositoryImpl({
    required this.remoteDatasource,
  });

  @override
  Future<List<ServicesFinishedEntity>> getServicesFinished() async {
    final models = await remoteDatasource.getServicesFinished();

    return ServicesFinishedMapper.toEntityList(models);
  }

  @override
  Future<ServicesFinishedDetailEntity> getDetail(
    String idSolicitud,
  ) async {
    final model = await remoteDatasource.getDetail(idSolicitud);

    return ServicesFinishedDetailMapper.toEntity(model);
  }
}
