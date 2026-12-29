import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:segadi/app/router/app_routes.dart';
import 'package:segadi/features/check_list/presentation/models/checklist_arguments.dart';
import 'package:segadi/features/check_list/presentation/pages/checklist_page.dart';
import 'package:segadi/features/developer/presentation/screens/developer_screen.dart';
import 'package:segadi/features/evidence/presentation/pages/widgets/capture_evidence_page.dart';
import 'package:segadi/features/evidence/presentation/pages/widgets/confirm_evidence_page.dart';
import 'package:segadi/features/evidence_eir/presentation/pages/capture_evidence_eir.dart';
import 'package:segadi/features/georuta/presentation/pages/georoute_page.dart';
import 'package:segadi/features/local_service/presentation/pages/tramo_detail_page.dart';
import 'package:segadi/features/local_service/presentation/pages/truck_home_page.dart';
import 'package:segadi/features/maintenance/presentation/pages/maintenance_report_page.dart';
import 'package:segadi/features/maintenance/presentation/pages/maintenance_reports_page.dart';
import 'package:segadi/features/maintenance/presentation/pages/maintenance_unit_selection_page.dart';
import 'package:segadi/features/services/presentation/detail/arguments/service_detail_arguments.dart';
import 'package:segadi/features/services/presentation/detail/pages/service_detail_page.dart';
import 'package:segadi/features/services/presentation/list/pages/services_page.dart';
import 'package:segadi/features/services_finished/presentation/list/pages/services_page.dart';
import 'package:segadi/features/travel_expenses/presentation/pages/travel_expenses_page.dart';
import 'package:segadi/features/ubications/presentation/pages/container_movements_page.dart';
import 'package:segadi/features/ubications/presentation/routes/gestion_inventario_route.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/layout/main_layout.dart';
import '../../features/home/presentation/screens/dashboard_screen.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';

final routerProvider = Provider<GoRouter>(
  (ref) {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/local-service',
          builder: (
            context,
            state,
          ) {
            return MainLayout(
              child: TruckHomePage(),
            );
          },
        ),
        GoRoute(
          path: '/local-service/stretch',
          builder: (
            context,
            state,
          ) {
            return const TramoDetailPage();
          },
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const MainLayout(
            child: DashboardScreen(),
          ),
        ),
        GoRoute(
          path: '/services',
          builder: (context, state) => const MainLayout(
            child: ServicesPage(),
          ),
        ),
        GoRoute(
          path: '/screenDevelop',
          builder: (context, state) => const DeveloperScreen(),
        ),
        GoRoute(
          path: AppRoutes.serviceDetail,
          builder: (context, state) {
            final arguments = state.extra as ServiceDetailArguments;

            return ServiceDetailPage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.checklist,
          builder: (context, state) {
            final arguments = state.extra as ChecklistArguments;

            return ChecklistPage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.georoute,
          builder: (context, state) {
            final serviceRequestId = state.extra as String;

            return GeoroutePage(
              serviceRequestId: serviceRequestId,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.evidenceConfirmation,
          builder: (context, state) {
            final arguments = state.extra as ServiceDetailArguments;

            return ConfirmEvidencePage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.evidenceCapture,
          builder: (context, state) {
            final arguments = state.extra as ServiceDetailArguments;

            return CaptureEvidencePage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.evidenceEirCapture,
          builder: (context, state) {
            final arguments = state.extra as ServiceDetailArguments;

            return CaptureEvidenceEirPage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.travelExpenses,
          builder: (context, state) {
            final arguments = state.extra as ServiceDetailArguments;

            return TravelExpensesPage(
              arguments: arguments,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.maintenance,
          builder: (context, state) {
            return MaintenanceUnitSelectionPage();
          },
        ),
        GoRoute(
          path: AppRoutes.maintenanceReport,
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>;

            return MaintenanceReportPage(
              unitId: extra['unitId'] as String,
              vehicleNumber: extra['vehicleNumber'] as String,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.maintenanceReports,
          builder: (context, state) {
            return MaintenanceReportsPage();
          },
        ),
        GoRoute(
          path: AppRoutes.servicesFinished,
          builder: (context, state) => const MainLayout(
            child: ServicesPageFinished(),
          ),
        ),
        GoRoute(
          path: AppRoutes.containerMovementList,
          builder: (context, state) => MainLayout(
            child: ContainerMovementsPage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.movementContainer,
          builder: (context, state) => MainLayout(
            child: GestionInventarioRoute().build(),
          ),
        ),
      ],
    );
  },
);
