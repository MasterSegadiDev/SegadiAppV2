import 'package:flutter/foundation.dart';
import 'package:segadi/features/services/domain/usecases/get_assigned_services_usecase.dart';
import 'package:segadi/features/services/presentation/detail/arguments/service_detail_arguments.dart';

class ReferralNotificationResolver {
  final GetAssignedServicesUseCase _getAssignedServicesUseCase;

  ReferralNotificationResolver(this._getAssignedServicesUseCase);

  Future<ServiceDetailArguments?> resolve({
    required String referralId,
    required String serviceRequestId,
  }) async {
    debugPrint(
      'FCM: resolviendo service_request_id=$serviceRequestId '
      'y referral_id=$referralId',
    );

    final result = await _getAssignedServicesUseCase();
    if (!result.isSuccess) {
      throw Exception(
        result.failure?.message ??
            'No se pudieron consultar los servicios asignados.',
      );
    }

    final services = result.data;
    if (services == null) return null;

    for (final service in services) {
      final matchesService = service.serviceId.trim() == serviceRequestId;
      final matchesReferral = service.referralId.trim() == referralId;

      debugPrint('FCM: idSolicitud $matchesService');
      debugPrint('FCM: idRemision $matchesReferral');

      if (matchesService && matchesReferral) {
        return ServiceDetailArguments(
          idSolicitud: service.serviceId,
          idRemision: service.referralId,
          serviceNumber: service.serviceNumber,
        );
      }
    }

    debugPrint(
      'FCM: no existe la combinación referral_id=$referralId '
      'service_request_id=$serviceRequestId en servicios asignados.',
    );
    return null;
  }
}
