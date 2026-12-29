import 'package:segadi/features/ubications/data/datasources/ubicaciones_remote_datasource.dart';
import 'package:segadi/features/ubications/data/models/ubicaciones_mapa_model.dart';
import 'package:segadi/features/ubications/domain/entities/ubicaciones_mapa_entity.dart';
import 'package:segadi/features/ubications/domain/repositories/ubicaciones_repository.dart';

import 'package:segadi/core/utils/user_session.dart';

class UbicacionesRepositoryImpl implements UbicacionesRepository {
  final UbicacionesRemoteDataSource remoteDataSource;

  UbicacionesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<UbicacionesMapEntity>> getMapaUbicaciones() async {
    try {
      final session = UserSession();
      await session.loadFromPrefs();

      final InventarioMapaModel mapaModel =
          await remoteDataSource.fetchMapaUbicaciones();

      return [mapaModel];
    } catch (e) {
      return [];
    }
  }
}
