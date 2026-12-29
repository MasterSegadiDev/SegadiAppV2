import 'package:dio/dio.dart';
import 'package:segadi/features/ubications/data/models/container_movement_request_model.dart';

import '../../../../core/network/dio_client.dart';
import '../models/container_movement_model.dart';
import 'container_movement_remote_datasource.dart';

class ContainerMovementRemoteDatasourceImpl
    implements ContainerMovementRemoteDatasource {
  ContainerMovementRemoteDatasourceImpl({
    Dio? dio,
  }) : _dio = dio ?? DioClient.instance;

  final Dio _dio;
  @override
  Future<List<ContainerMovementModel>> getContainerMovements() async {
    final response = await _dio.get(
      '/container-movements',
    );

    final result = response.data['Result'] as List<dynamic>? ?? [];

    return result
        .map(
          (item) => ContainerMovementModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> registrarMovimiento(
    ContainerMovementRequestModel request,
  ) async {
    try {
      await _dio.post(
        '/container-movements',
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ??
            'Error al registrar el movimiento del contenedor',
      );
    }
  }
}
