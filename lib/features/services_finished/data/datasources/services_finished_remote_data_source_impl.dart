import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:segadi/core/errors/dio_exception_handler.dart';
import 'package:segadi/core/network/dio_client.dart';
import 'package:segadi/features/services_finished/data/datasources/services_finished_remote_data_source.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_detail_model.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_model.dart';

class ServicesFinishedRemoteDataSourceImpl
    implements ServicesFinishedRemoteDatasource {
  ServicesFinishedRemoteDataSourceImpl({
    Dio? dio,
  }) : _dio = dio ?? DioClient.instance;

  final Dio _dio;

  @override
  Future<List<ServicesFinishedModel>> getServicesFinished() async {
    try {
      final response = await _dio.get('/appUser/referrals');

      final List<dynamic> result = response.data['Result'] ?? [];
      debugPrint('Resultado $result');
      return result
          .map(
            (json) => ServicesFinishedModel.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw DioExceptionHandler.handle(e);
    }
  }

  @override
  Future<ServicesFinishedDetailModel> getDetail(
    String idSolicitud,
  ) async {
    debugPrint('id solicitud $idSolicitud');
    try {
      final response = await _dio.get(
        '/appUser/referral/$idSolicitud/finished-detail',
      );

      final result = response.data['Result'] as Map<String, dynamic>;

      return ServicesFinishedDetailModel.fromJson(result);
    } on DioException catch (e) {
      throw DioExceptionHandler.handle(e);
    }
  }
}
