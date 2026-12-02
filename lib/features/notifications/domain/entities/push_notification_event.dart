import 'dart:convert';

enum PushNotificationType {
  referralAssigned,
  referralUpdated,
  monitoringStatusUpdated,
  travelExpenseAuthorized,
  tramoAssigned,
}

class PushNotificationEvent {
  final PushNotificationType type;
  final String referralId;
  final String serviceRequestId;

  const PushNotificationEvent({
    required this.type,
    required this.referralId,
    required this.serviceRequestId,
  });

  static PushNotificationEvent? fromData(Map<String, dynamic> data) {
    final rawType = data['type']?.toString().trim();
    final referralId = data['referral_id']?.toString().trim();
    final serviceRequestId = data['service_request_id']?.toString().trim();

    if (referralId == null ||
        referralId.isEmpty ||
        serviceRequestId == null ||
        serviceRequestId.isEmpty) {
      return null;
    }

    final type = switch (rawType) {
      'referral_assigned' => PushNotificationType.referralAssigned,
      'referral_updated' => PushNotificationType.referralUpdated,
      'monitoring_status_updated' =>
        PushNotificationType.monitoringStatusUpdated,
      'travel_expense_authorized' =>
        PushNotificationType.travelExpenseAuthorized,
      'tramo_assigned' => PushNotificationType.tramoAssigned,
      _ => null,
    };

    if (type == null) return null;

    return PushNotificationEvent(
      type: type,
      referralId: referralId,
      serviceRequestId: serviceRequestId,
    );
  }

  String toPayload() => jsonEncode({
        'type': type.apiValue,
        'referral_id': referralId,
        'service_request_id': serviceRequestId,
      });

  static PushNotificationEvent? fromPayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;

    try {
      final decoded = jsonDecode(payload);
      if (decoded is! Map<String, dynamic>) return null;
      return fromData(decoded);
    } catch (_) {
      return null;
    }
  }
}

extension PushNotificationTypeApi on PushNotificationType {
  String get apiValue => switch (this) {
        PushNotificationType.referralAssigned => 'referral_assigned',
        PushNotificationType.referralUpdated => 'referral_updated',
        PushNotificationType.monitoringStatusUpdated =>
          'monitoring_status_updated',
        PushNotificationType.travelExpenseAuthorized =>
          'travel_expense_authorized',
        PushNotificationType.tramoAssigned => 'tramo_assigned',
      };
}
