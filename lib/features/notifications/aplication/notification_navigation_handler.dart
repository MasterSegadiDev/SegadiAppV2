import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'package:segadi/app/router/app_routes.dart';
import 'package:segadi/core/security/session_manager.dart';
import '../domain/entities/push_notification_event.dart';
import 'referral_notification_resolver.dart';

class NotificationNavigationHandler {
  final GoRouter router;
  final ReferralNotificationResolver resolver;

  final Future<bool> Function({
    required String referralId,
  }) loadActiveTramo;

  PushNotificationEvent? _pendingEvent;
  bool _isProcessing = false;
  bool _isDisposed = false;

  NotificationNavigationHandler({
    required this.router,
    required this.resolver,
    required this.loadActiveTramo,
  }) {
    router.routerDelegate.addListener(_onRouteChanged);
  }

  Future<void> handle(PushNotificationEvent event) async {
    if (_isDisposed) return;
    _pendingEvent = event;
    await _processPending();
  }

  void _onRouteChanged() {
    if (_isDisposed || _pendingEvent == null) return;
    _processPending();
  }

  bool get _isReady {
    final path = router.routerDelegate.currentConfiguration.uri.path;
    return path != '/' && path != '/login';
  }

  Future<void> _processPending() async {
    if (_isDisposed || _isProcessing || !_isReady) return;
    _isProcessing = true;

    try {
      final hasSession = await SessionManager.hasSession();
      if (!hasSession || !_isReady) return;

      final event = _pendingEvent;
      if (event == null) return;

      switch (event.type) {
        case PushNotificationType.referralAssigned:
        case PushNotificationType.referralUpdated:
        case PushNotificationType.monitoringStatusUpdated:
        case PushNotificationType.travelExpenseAuthorized:
          debugPrint('FCM: procesando notificación: ${event.type}');
          debugPrint('FCM: referralId: ${event.referralId}');
          debugPrint('FCM: serviceRequestId: ${event.serviceRequestId}');

          final arguments = await resolver.resolve(
            referralId: event.referralId,
            serviceRequestId: event.serviceRequestId,
          );

          if (arguments == null) {
            debugPrint('FCM: no se encontró la relación solicitud/remisión.');
            _clearIfSame(event);
            return;
          }

          debugPrint('FCM: resultado resolver: $arguments');

          if (_isDisposed || !_isReady) return;
          _clearIfSame(event);

          final route =
              event.type == PushNotificationType.travelExpenseAuthorized
                  ? AppRoutes.travelExpenses
                  : AppRoutes.serviceDetail;

          debugPrint('FCM: navegando a $route');
          debugPrint('FCM: idSolicitud=${arguments.idSolicitud}');
          debugPrint('FCM: idRemision=${arguments.idRemision}');

          router.push(route, extra: arguments);
          break;

        case PushNotificationType.tramoAssigned:
          final loaded = await loadActiveTramo(
            referralId: event.referralId,
          );

          if (!loaded) {
            debugPrint(
              'FCM: el tramo activo no corresponde a la remisión recibida.',
            );
            _clearIfSame(event);
            return;
          }

          if (_isDisposed || !_isReady) return;

          _clearIfSame(event);
          router.push(AppRoutes.tramoDetail);
          break;
      }
    } catch (error, stackTrace) {
      debugPrint('FCM: error navegando desde notificación: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isProcessing = false;
    }
  }

  void _clearIfSame(PushNotificationEvent event) {
    if (identical(_pendingEvent, event)) _pendingEvent = null;
  }

  void dispose() {
    _isDisposed = true;
    router.routerDelegate.removeListener(_onRouteChanged);
  }
}
