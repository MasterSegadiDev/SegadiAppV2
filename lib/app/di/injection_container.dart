import 'package:get_it/get_it.dart';
import 'package:segadi/app/di/container_movement.dart';
import 'package:segadi/app/di/evidence_eir_injection.dart';
import 'package:segadi/app/di/fcm_token_injection.dart';
import 'package:segadi/app/di/maintenance_injection.dart';
import 'package:segadi/app/di/movement_container_injection.dart';
import 'package:segadi/app/di/services_finished_injection.dart';
import 'package:segadi/app/di/tramo_injection.dart';

import 'auth_injection.dart';
import 'user_profile_injection.dart';
import 'core_injection.dart';
import 'scanner_injection.dart';
import 'image_injection.dart';
import 'location_injection.dart';
import 'firebase_injection.dart';
import 'notification_injection.dart';
import 'services_injection.dart';
import 'checklist_injection.dart';
import 'evidence_injection.dart';
import 'georoute_injection.dart';
import 'support_status_injection.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  await setupCoreDependencies();
  await setupAuthDependencies();
  await setupUserProfileDependencies();
  await setupTramoDependencies();
  await setupScannerDependencies();
  await setupImageDependencies();
  await setupLocationDependencies();
  await setupFirebaseDependencies();
  await setupNotificationDependencies();
  await setupServicesDependencies();
  await setupChecklistDependencies();
  registerSupportStatusDependencies(getIt);
  await setupGeorouteDependencies(getIt);
  await setupEvidenceDependencies(getIt);
  await setupEvidenceEirDependencies(getIt);
  await setupFirebaseDependencies();
  setupFcmTokenDependencies();
  await setupMaintenanceDependencies();
  initServicesFinishedDependencies();
  setupMovementContainerDependencies();
  initContainerMovementsDependencies();
}
