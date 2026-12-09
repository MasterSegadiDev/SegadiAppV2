import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:segadi/features/services_finished/domain/entities/services_finished_detail_entity.dart';

import '../providers/services_finished_detail_provider.dart';

class ServicesFinishedDetailPage extends ConsumerWidget {
  final String idSolicitud;

  const ServicesFinishedDetailPage({
    super.key,
    required this.idSolicitud,
  });

  static const Color primary = Color(0xFF2E7D32);
  static const Color background = Color(0xFFF5F7F5);
  static const Color textDark = Color(0xFF263238);
  static const Color textMuted = Color(0xFF78909C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(
      servicesFinishedDetailProvider(idSolicitud),
    );

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detalle del servicio',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(
                servicesFinishedDetailProvider(idSolicitud),
              );
            },
          ),
        ],
      ),
      body: detail.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: primary),
        ),
        error: (error, stack) => _errorView(ref, error.toString()),
        data: (service) => _content(service, ref),
      ),
    );
  }

  Widget _content(
    ServicesFinishedDetailEntity service,
    WidgetRef ref,
  ) {
    return RefreshIndicator(
      color: primary,
      onRefresh: () async {
        await ref.refresh(
          servicesFinishedDetailProvider(idSolicitud).future,
        );
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          _header(service),
          const SizedBox(height: 16),
          _routeSection(service),
          const SizedBox(height: 14),
          _generalSection(service),
          const SizedBox(height: 14),
          if (service.sender != null) ...[
            _contactSection(
              title: 'Remitente',
              icon: Icons.upload_outlined,
              contact: service.sender!,
            ),
            const SizedBox(height: 14),
          ],
          if (service.recipient != null) ...[
            _contactSection(
              title: 'Destinatario',
              icon: Icons.download_outlined,
              contact: service.recipient!,
            ),
            const SizedBox(height: 14),
          ],
          _financialSection(service),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _header(ServicesFinishedDetailEntity service) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F2E7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _badge(
                service.referralStatus ?? 'Sin estatus',
                const Color(0xFF2E7D32),
              ),
              const Icon(
                Icons.local_shipping_outlined,
                color: primary,
                size: 28,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            service.service ?? 'Sin remisión',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            service.client ?? 'Sin cliente',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF52675A),
              fontWeight: FontWeight.w500,
            ),
          ),
          const Divider(height: 24, color: Color(0xFFBED8C3)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _smallInfo('TIPO DE SERVICIO', service.serviceType),
              _smallInfo('ID SOLICITUD', service.idSolicitud?.substring(0, 8)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _routeSection(ServicesFinishedDetailEntity service) {
    return _card(
      title: 'Información de ruta',
      icon: Icons.route_outlined,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                const Icon(
                  Icons.circle,
                  size: 16,
                  color: primary,
                ),
                Container(
                  width: 2,
                  height: 38,
                  color: Colors.grey.shade300,
                ),
                const Icon(
                  Icons.location_on,
                  size: 19,
                  color: Colors.redAccent,
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _location(
                    'ORIGEN',
                    service.origin,
                    service.loadDate,
                  ),
                  const SizedBox(height: 20),
                  _location(
                    'DESTINO',
                    service.destination,
                    service.unloadDate,
                  ),
                ],
              ),
            ),
          ],
        ),
        if (service.scales.isNotEmpty) ...[
          const Divider(height: 26),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Escalas',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              _badge(
                '${service.scales.length} escala(s)',
                Colors.blueGrey,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...service.scales.map(
            (scale) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                children: [
                  const Icon(
                    Icons.place_outlined,
                    size: 17,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(scale)),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _generalSection(ServicesFinishedDetailEntity service) {
    return _card(
      title: 'Información general',
      icon: Icons.description_outlined,
      children: [
        _info('Cliente', service.client),
        _info('Responsable', service.responsible),
        _info('Tipo de servicio', service.serviceType),
        _info('Estatus de remisión', service.referralStatus),
        _info('Estatus de viaje', service.tripStatus),
        _info('Estatus de liquidación', service.liquidationStatus),
        _info(
          'Inicio de viaje',
          _formatDate(service.tripStartDate),
        ),
        _info(
          'Fin de viaje',
          _formatDate(service.tripEndDate),
        ),
      ],
    );
  }

  Widget _contactSection({
    required String title,
    required IconData icon,
    required ServiceContactEntity contact,
  }) {
    return _card(
      title: title,
      icon: icon,
      children: [
        _info('Nombre', contact.name),
        _info('Dirección', contact.address),
        _info('Teléfono', contact.phone),
        _info('Contacto directo', contact.directContact),
      ],
    );
  }

  Widget _financialSection(ServicesFinishedDetailEntity service) {
    final financial = service.financialSummary;

    return _card(
      title: 'Resumen financiero',
      icon: Icons.account_balance_wallet_outlined,
      children: [
        _money('Comisión del servicio', financial?.serviceCommission ?? 0),
        _money('Comisiones extra', financial?.extraCommissions ?? 0),
        _money('Viáticos', financial?.travelExpenses ?? service.expenses),
        _money('Viáticos comprobados', financial?.verifiedTravelExpenses ?? 0),
        _money(
            'Diferencia de viáticos', financial?.travelExpensesDifference ?? 0),
        const Divider(height: 24),
        _money('Pago total', service.totalPayment, highlight: true),
        const SizedBox(height: 8),
        _badge(
          financial?.liquidationStatus ??
              service.liquidationStatus ??
              'Sin estatus',
          Colors.orange.shade700,
        ),
      ],
    );
  }

  Widget _card({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primary, size: 21),
              const SizedBox(width: 9),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          ...children,
        ],
      ),
    );
  }

  Widget _location(String label, String? city, String? date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: textMuted,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          city?.isNotEmpty == true ? city! : 'Sin ubicación',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textDark,
          ),
        ),
        Text(
          _formatDate(date),
          style: const TextStyle(fontSize: 12, color: textMuted),
        ),
      ],
    );
  }

  Widget _info(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              color: textMuted,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value?.isNotEmpty == true ? value! : 'No disponible',
            style: const TextStyle(
              fontSize: 13,
              color: textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _money(
    String label,
    double amount, {
    bool highlight = false,
  }) {
    final formatter = NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: highlight ? textDark : textMuted,
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
                fontSize: highlight ? 15 : 13,
              ),
            ),
          ),
          Text(
            formatter.format(amount),
            style: TextStyle(
              color: highlight ? primary : textDark,
              fontWeight: FontWeight.bold,
              fontSize: highlight ? 20 : 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallInfo(String label, String? value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: textMuted,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value ?? 'No disponible',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 9,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _errorView(WidgetRef ref, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 45,
            ),
            const SizedBox(height: 12),
            const Text(
              'No fue posible cargar el detalle',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                ref.invalidate(
                  servicesFinishedDetailProvider(idSolicitud),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Sin fecha';
    }

    try {
      final date = DateTime.parse(value.replaceFirst(' ', 'T'));

      return DateFormat('dd/MM/yyyy HH:mm').format(date);
    } catch (_) {
      return value;
    }
  }
}
