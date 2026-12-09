import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:segadi/app/router/app_routes.dart';
import 'package:segadi/core/security/providers/permission_service_provider.dart';
import 'package:segadi/features/local_service/presentation/providers/provider.dart';
import 'package:segadi/features/local_service/presentation/states/stretch_state.dart';

import '../../../../core/security/permission_codes.dart';

import '../../../auth/presentation/providers/auth_provider.dart';

import 'drawer_group.dart';
import 'drawer_header.dart';
import 'drawer_menu_item.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final permissionService = ref.watch(permissionServiceProvider);

    final tramoState = ref.watch(tramoProvider);

    final canViewServices = permissionService.hasPermission(
      PermissionCodes.viewServices,
    );

    final hasLocalServices = tramoState is TramoLoaded;

    debugPrint('DRAWER: estado = ${tramoState.runtimeType}');
    debugPrint('DRAWER: hasLocalServices = $hasLocalServices');
    debugPrint('DRAWER: canViewServices = $canViewServices');

    return Drawer(
      backgroundColor: Colors.white,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          const DrawerHeaderWidget(),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    // =================================
                    // INICIO
                    // =================================

                    DrawerMenuItem(
                      title: 'Inicio',
                      icon: Icons.home_rounded,
                      route: '/home',
                      onTap: () {
                        context.pop();
                        context.go('/home');
                      },
                    ),

                    // =================================
                    // PERFIL
                    // =================================

                    // DrawerMenuItem(
                    //   title: 'Perfil',
                    //   icon: Icons.person_outline,
                    //   route: '/profile',
                    //   onTap: () {
                    //     context.pop();
                    //     context.go('/profile');
                    //   },
                    // ),

                    // =================================
                    // PRUEBAS
                    // =================================

                    // DrawerMenuItem(
                    //   title: 'Pruebas servicios',
                    //   icon: Icons.science_outlined,
                    //   route: '/screenDevelop',
                    //   onTap: () {
                    //     context.pop();
                    //     context.go(
                    //       '/screenDevelop',
                    //     );
                    //   },
                    // ),

                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                      child: Divider(
                        color: Color(0xFFECECE6),
                        height: 1,
                      ),
                    ),

                    // =================================
                    // SERVICIOS
                    // =================================

                    if (canViewServices)
                      DrawerGroup(
                        title: 'Servicios',
                        icon: Icons.assignment_add,
                        children: [
                          if (hasLocalServices)
                            DrawerMenuItem(
                              title: 'Servicios locales por tramo',
                              icon: Icons.route_outlined,
                              route: '/local-service',
                              onTap: () {
                                context.pop();
                                context.go('/local-service');
                              },
                            ),

                          // ===========================
                          // SERVICIOS ASIGNADOS
                          // ===========================

                          DrawerMenuItem(
                            title: 'Servicios Asignados',
                            icon: Icons.assignment_outlined,
                            route: '/services',
                            onTap: () {
                              context.pop();

                              context.go(
                                '/services',
                              );
                            },
                          ),

                          // ===========================
                          // SERVICIOS FINALIZADOS
                          // ===========================

                          DrawerMenuItem(
                            title: 'Servicios Finalizados',
                            icon: Icons.task_alt,
                            route: AppRoutes.servicesFinished,
                            onTap: () {
                              context.pop();
                              context.go(AppRoutes.servicesFinished);
                            },
                          ),
                        ],
                      ),
                    // =================================
                    // MANTENIMIENTO
                    // =================================
                    if (canViewServices)
                      // DrawerMenuItem(
                      //   title: 'Matenimiento',
                      //   icon: Icons.miscellaneous_services,
                      //   route: AppRoutes.maintenance,
                      //   onTap: () {
                      //     context.pop();
                      //     context.go(
                      //       AppRoutes.maintenance,
                      //     );
                      //   },
                      // ),

                      DrawerGroup(
                        title: 'Mantenimiento',
                        icon: Icons.assignment_add,
                        children: [
                          // ===========================
                          // REPORTES DE CURSO EN MANTENIMIENTO
                          // ===========================

                          DrawerMenuItem(
                            title: 'Reportes en curso',
                            icon: Icons.miscellaneous_services,
                            route: AppRoutes.maintenanceReports,
                            onTap: () {
                              context.pop();
                              context.go(
                                AppRoutes.maintenanceReports,
                              );
                            },
                          ),

                          // ===========================
                          // NUEVO REPORTE
                          // ===========================

                          DrawerMenuItem(
                            title: 'Generar nuevo reporte',
                            icon: Icons.task_alt,
                            route: AppRoutes.maintenance,
                            onTap: () {
                              context.pop();
                              context.go(
                                AppRoutes.maintenance,
                              );
                            },
                          ),
                        ],
                      ),

                    // =================================
                    // CONTENEDORES
                    // =================================

                    if (permissionService.hasPermission(
                      PermissionCodes.viewContainers,
                    ))
                      DrawerGroup(
                        title: 'Contenedores',
                        icon: Icons.inventory_2_outlined,
                        children: [
                          DrawerMenuItem(
                            title: 'Listado',
                            icon: Icons.list_alt,
                            route: '/containers',
                            onTap: () {
                              context.pop();

                              context.go(
                                '/containers',
                              );
                            },
                          ),
                        ],
                      ),

                    // =================================
                    // VIAJES
                    // =================================

                    if (permissionService.hasPermission(
                      PermissionCodes.viewTrips,
                    ))
                      DrawerMenuItem(
                        title: 'Viajes',
                        icon: Icons.local_shipping_outlined,
                        route: '/trips',
                        onTap: () {
                          context.pop();

                          context.go(
                            '/trips',
                          );
                        },
                      ),

                    // =================================
                    // GASTOS
                    // =================================

                    if (permissionService.hasPermission(
                      PermissionCodes.viewExpenses,
                    ))
                      DrawerMenuItem(
                        title: 'Gastos',
                        icon: Icons.payments_outlined,
                        route: '/expenses',
                        onTap: () {
                          context.pop();

                          context.go(
                            '/expenses',
                          );
                        },
                      ),

                    // =================================
                    // MANTENIMIENTO
                    // =================================

                    if (permissionService.hasPermission(
                      PermissionCodes.viewMaintenance,
                    ))
                      DrawerMenuItem(
                        title: 'Mantenimiento',
                        icon: Icons.build_outlined,
                        route: '/maintenance',
                        onTap: () {
                          context.pop();

                          context.go(
                            '/maintenance',
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),

          // ===========================================
          // CERRAR SESIÓN
          // ===========================================

          Container(
            padding: const EdgeInsets.fromLTRB(
              20,
              0,
              20,
              25,
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(50),
              onTap: () async {
                /// Limpiamos el tramo para que
                /// no quede información del
                /// usuario anterior.
                ref
                    .read(
                      tramoProvider.notifier,
                    )
                    .clear();

                await ref
                    .read(
                      authProvider.notifier,
                    )
                    .logout();

                if (context.mounted) {
                  context.go('/login');
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    color: Colors.red.shade100,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: Colors.red.shade700,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Cerrar sesión',
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
