import 'package:segadi/features/ubications/data/models/ubicaciones_mapa_model.dart';

abstract class UbicacionesRemoteDataSource {
  Future<InventarioMapaModel> fetchMapaUbicaciones();
}
