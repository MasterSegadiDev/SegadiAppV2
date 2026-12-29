import 'package:dio/dio.dart';
import 'package:segadi/core/network/dio_client.dart';
import 'package:segadi/features/ubications/data/datasources/movimientos_remote_datasource.dart';

import '../models/container_movement_request_model.dart';

class MovimientoRemoteDataSourceImpl implements MovimientoRemoteDataSource {
  MovimientoRemoteDataSourceImpl({
    Dio? dio,
  }) : _dio = dio ?? DioClient.instance;

  final Dio _dio;
  @override
  Future<void> registrarMovimiento(
    ContainerMovementRequestModel request,
  ) async {
    await _dio.post(
      '/container-movements',
      data: request.toJson(),
    );
  }
}
