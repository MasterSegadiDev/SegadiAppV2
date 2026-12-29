import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:segadi/core/theme/app_colors.dart';
import 'package:segadi/features/ubications/domain/entities/container_movement_entity.dart';

class ContainerMovementCard extends StatelessWidget {
  final ContainerMovementEntity movement;
  final VoidCallback? onTap;

  const ContainerMovementCard({
    super.key,
    required this.movement,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.surfaceDark.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Column(
                children: [
                  _buildHeader(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildLocationSection(),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            height: 1,
                            thickness: .5,
                            color: AppColors.border,
                          ),
                        ),
                        _buildFooter(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: AppColors.primaryGreenSoft,
      child: Row(
        children: [
          const FaIcon(
            FontAwesomeIcons.truckFast,
            size: 18,
            color: AppColors.primaryGreen,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'CONTENEDOR: ${_text(movement.containerSerialNumber)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: .5,
                color: AppColors.surfaceDark,
              ),
            ),
          ),
          _StatusBadge(status: movement.status ?? 'Sin estatus'),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const Icon(
              Icons.radio_button_checked,
              size: 18,
              color: AppColors.primaryGreen,
            ),
            Container(width: 2, height: 40, color: AppColors.border),
            const Icon(
              Icons.location_on,
              size: 18,
              color: AppColors.errorRed,
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _locationInfo(
                'SITIO',
                _text(movement.siteName),
                _formatDate(movement.dateTime),
              ),
              const SizedBox(height: 22),
              _locationInfo(
                'UBICACIÓN',
                _text(movement.containerLocation),
                _text(movement.movementType),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _locationInfo(String label, String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.textMuted,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerInfo('OPERADOR', movement.operatorName),
              const SizedBox(height: 10),
              _footerInfo('UNIDAD', movement.unit),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerInfo('FOLIO', movement.folio),
              const SizedBox(height: 10),
              _footerInfo('REMISIÓN', movement.remission),
            ],
          ),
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
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
          ),
        ),
        Text(
          _text(value),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  String _text(String? value) {
    return value?.isNotEmpty == true ? value! : 'No disponible';
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Sin fecha';
    }

    final date = DateTime.tryParse(value);
    return date == null ? value : DateFormat('dd/MM/yyyy HH:mm').format(date);
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
      case 'capturado':
        return AppColors.primaryGreen;
      case 'cancelado':
        return AppColors.errorRed;
      default:
        return AppColors.textMuted;
    }
  }
}
