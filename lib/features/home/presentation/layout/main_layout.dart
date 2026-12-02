import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:segadi/app/router/app_router_titles.dart';
import 'package:segadi/features/home/presentation/widgets/app_drawer.dart';
import 'package:segadi/features/local_service/presentation/providers/provider.dart';

class MainLayout extends ConsumerStatefulWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  ConsumerState<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends ConsumerState<MainLayout> {
  Timer? _tramoTimer;

  void _onDrawerChanged(bool isOpened) {
    if (isOpened) {
      // Consultar inmediatamente al abrir el menú.
      _refreshTramo();

      // Evitar crear varios temporizadores.
      _tramoTimer?.cancel();

      // Consultar cada 30 segundos mientras esté abierto.
      _tramoTimer = Timer.periodic(
        const Duration(seconds: 30),
        (_) {
          _refreshTramo();
        },
      );
    } else {
      // Detener consultas al cerrar el menú.
      _tramoTimer?.cancel();
      _tramoTimer = null;
    }
  }

  Future<void> _refreshTramo() async {
    if (!mounted) return;

    await ref.read(tramoProvider.notifier).refresh();
  }

  @override
  void dispose() {
    _tramoTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).matchedLocation;
    final title = AppRouteTitles.forPath(path);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101812),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      drawer: const AppDrawer(),

      // Detectar apertura y cierre del menú.
      onDrawerChanged: _onDrawerChanged,

      body: widget.child,
    );
  }
}
