import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:segadi/features/services_finished/domain/entities/services_finished_entity.dart';
import 'package:segadi/features/services_finished/presentation/detail/pages/services_finished_detail_page.dart';
import 'package:segadi/features/services_finished/presentation/list/widgets/expandable_stops.dart';

class ServiceCard extends StatelessWidget {
  final ServicesFinishedEntity service;

  const ServiceCard({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            debugPrint('ID SOLICITUD: ${service.idSolicitud}');

            if (service.idSolicitud == null || service.idSolicitud!.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No se encontró el ID de la solicitud'),
                ),
              );
              return;
            }

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ServicesFinishedDetailPage(
                  idSolicitud: service.idSolicitud!,
                ),
              ),
            );
          },
          child: Column(
            children: [
              _buildHeader(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildRouteSection(),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1, thickness: .5),
                    ),
                    _buildFooter(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final status =
        service.referralStatus ?? service.tripStatus ?? 'Sin estatus';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      color: const Color(0xFFE8F5E9),
      child: Row(
        children: [
          const Icon(
            Icons.local_shipping,
            size: 18,
            color: Color(0xFF2E7D32),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'REMISIÓN: ${service.service ?? 'Sin número'}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: .5,
                color: Color(0xFF263238),
              ),
            ),
          ),
          _StatusBadge(status: status),
        ],
      ),
    );
  }

  Widget _buildRouteSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const Icon(
              Icons.radio_button_checked,
              size: 18,
              color: Color(0xFF2E7D32),
            ),
            Container(
              width: 2,
              height: 40,
              color: Colors.grey.shade300,
            ),
            const Icon(
              Icons.location_on,
              size: 18,
              color: Colors.redAccent,
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _locationInfo(
                'ORIGEN',
                service.origin ?? '',
                service.loadDate,
              ),
              const SizedBox(height: 22),
              _locationInfo(
                'DESTINO',
                service.destination ?? '',
                service.unloadDate,
              ),
              if (service.scales.isNotEmpty) ...[
                const SizedBox(height: 18),
                ExpandableStops(stops: service.scales),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _locationInfo(
    String label,
    String city,
    String? date,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          city.isEmpty ? 'Sin ubicación' : city,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263238),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          _formatDate(date),
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Sin fecha';
    }

    try {
      final date = DateTime.parse(value);
      return DateFormat('dd/MM/yyyy HH:mm').format(date);
    } catch (_) {
      return value;
    }
  }

  Widget _buildFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerInfo('CLIENTE', service.client),
              const SizedBox(height: 10),
              _footerInfo('RESPONSABLE', service.responsible),
              const SizedBox(height: 10),
              _footerInfo('TIPO DE SERVICIO', service.serviceType),
              const SizedBox(height: 10),
              _footerInfo(
                'ESTATUS DE LIQUIDACIÓN',
                service.liquidationStatus,
              ),
              const SizedBox(height: 10),
              _footerInfo('ESTATUS DE VIAJE', service.tripStatus),
            ],
          ),
        ),
        const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
      ],
    );
  }

  Widget _footerInfo(String label, String? value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade600,
          ),
        ),
        Text(
          value?.isNotEmpty == true ? value! : 'No disponible',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF263238),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: _statusColor(status),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'terminado':
      case 'finalizado':
        return const Color(0xFF2E7D32);
      case 'inicio':
        return const Color(0xFF2E6BB8);
      case 'en ruta':
        return const Color(0xFFC77A1F);
      case 'cancelado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
