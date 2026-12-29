import 'package:dio/dio.dart';
import 'package:segadi/core/errors/dio_exception_handler.dart';
import 'package:segadi/core/network/dio_client.dart';
import 'package:segadi/features/ubications/data/datasources/ubicaciones_remote_datasource.dart';
import 'package:segadi/features/ubications/data/models/ubicaciones_mapa_model.dart';

class UbicacionesRemoteDataSourceImpl implements UbicacionesRemoteDataSource {
  UbicacionesRemoteDataSourceImpl({
    Dio? dio,
  }) : _dio = dio ?? DioClient.instance;

  final Dio _dio;

  @override
  Future<InventarioMapaModel> fetchMapaUbicaciones() async {
    try {
      final response = await _dio.get(
        '/container-map',
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw const FormatException('Respuesta inesperada del servidor');
      }

      final rawResult = data['Result'];
      final Map<String, dynamic> result =
          rawResult is Map<String, dynamic> ? rawResult : <String, dynamic>{};

      return InventarioMapaModel.fromJson(result);
    } on DioException catch (e) {
      throw DioExceptionHandler.handle(e);
    }
  }
}
