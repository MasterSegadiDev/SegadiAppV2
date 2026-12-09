import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:segadi/core/theme/app_colors.dart';
import 'package:segadi/features/evidence/presentation/providers/confirmation_provider.dart';
import 'package:segadi/features/evidence/presentation/viewmodels/delivery_confirmation_view_model.dart';
import 'package:segadi/features/services/presentation/detail/arguments/service_detail_arguments.dart';
import 'package:signature/signature.dart';

class ConfirmEvidencePage extends ConsumerStatefulWidget {
  final ServiceDetailArguments arguments;

  const ConfirmEvidencePage({
    super.key,
    required this.arguments,
  });

  @override
  ConsumerState<ConfirmEvidencePage> createState() =>
      _ConfirmEvidencePageState();
}

class _ConfirmEvidencePageState extends ConsumerState<ConfirmEvidencePage> {
  late final SignatureController _signatureController;

  final TextEditingController _receiverController = TextEditingController();

  bool _initialized = false;
  bool _sending = false;

  @override
  void initState() {
    super.initState();

    _signatureController = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );

    _signatureController.addListener(_onSignatureChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      _initialize();
    });
  }

  void _initialize() {
    if (_initialized) {
      return;
    }

    _initialized = true;

    final vm = ref.read(
      deliveryConfirmationViewModelProvider,
    );

    final now = DateTime.now();

    final formattedDateTime = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(now);

    vm.initialize(
      serviceRequestId: widget.arguments.idSolicitud,
    );

    vm.updateDateTime(formattedDateTime);
  }

  void _onSignatureChanged() {
    if (!mounted) {
      return;
    }

    final vm = ref.read(
      deliveryConfirmationViewModelProvider,
    );

    if (_signatureController.isEmpty) {
      if (vm.hasSignature) {
        vm.updateSignature(null);
      }
    } else {
      if (!vm.hasSignature) {
        vm.updateSignature(
          Uint8List.fromList([1]),
        );
      }
    }
  }

  @override
  void dispose() {
    _signatureController.removeListener(
      _onSignatureChanged,
    );

    _signatureController.dispose();
    _receiverController.dispose();

    super.dispose();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(
      deliveryConfirmationViewModelProvider,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Confirmación de entrega',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            16,
            16,
            16,
            28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 26),
              _buildSectionTitle(
                icon: Icons.person_outline,
                title: 'Datos del receptor',
              ),
              const SizedBox(height: 10),
              _buildReceiverCard(vm),
              const SizedBox(height: 26),
              _buildSectionTitle(
                icon: Icons.draw_outlined,
                title: 'Firma de conformidad',
              ),
              const SizedBox(height: 10),
              _buildSignatureCard(),
              const SizedBox(height: 24),
              _buildSubmitButton(vm),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      decoration: _cardDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              color: AppColors.primaryGreenSoft,
              child: const Row(
                children: [
                  Icon(
                    Icons.assignment_turned_in_outlined,
                    color: AppColors.primaryGreen,
                    size: 18,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'PROCESO DE ENTREGA',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: .5,
                      color: AppColors.surfaceDark,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreenSoft,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.receipt_long_outlined,
                      color: AppColors.primaryGreen,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Remisión',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.arguments.serviceNumber,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _buildSectionTitle({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primaryGreenSoft,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 16,
            color: AppColors.primaryGreen,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // RECEIVER CARD
  // ============================================================

  Widget _buildReceiverCard(
    DeliveryConfirmationViewModel vm,
  ) {
    final date = DateFormat(
      'dd/MM/yyyy',
    ).format(DateTime.now());

    final time = DateFormat(
      'HH:mm',
    ).format(DateTime.now());

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nombre de quien recibe',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: _receiverController,
            onChanged: vm.updateReceiverName,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              hintText: 'Ingresa el nombre completo',
              hintStyle: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 13,
              ),
              prefixIcon: const Icon(
                Icons.person_outline,
                color: AppColors.primaryGreen,
                size: 20,
              ),
              filled: true,
              fillColor: AppColors.background,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.border,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.primaryGreen,
                  width: 1.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _infoBox(
                  'Fecha',
                  date,
                  Icons.calendar_today_outlined,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoBox(
                  'Hora',
                  time,
                  Icons.access_time_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO BOX
  // ============================================================

  Widget _infoBox(
    String label,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryGreenSoft,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 15,
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SIGNATURE
  // ============================================================

  Widget _buildSignatureCard() {
    return Container(
      decoration: _cardDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              color: AppColors.primaryGreenSoft,
              child: const Row(
                children: [
                  Icon(
                    Icons.gesture_outlined,
                    size: 17,
                    color: AppColors.primaryGreen,
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Firma dentro del recuadro',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Signature(
              controller: _signatureController,
              height: 190,
              backgroundColor: Colors.white,
            ),
            const Divider(
              height: 1,
              color: AppColors.border,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Firma de conformidad',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _sending ? null : _clearSignature,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.errorRed,
                    ),
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 17,
                    ),
                    label: const Text(
                      'Limpiar',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SUBMIT
  // ============================================================

  Widget _buildSubmitButton(
    DeliveryConfirmationViewModel vm,
  ) {
    final canSubmit = vm.receiverName.trim().length >= 3 &&
        !_signatureController.isEmpty &&
        !_sending;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: canSubmit ? _processSubmission : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.textMuted,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _sending
            ? const SizedBox(
                width: 21,
                height: 21,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    canSubmit
                        ? Icons.arrow_forward_rounded
                        : Icons.edit_outlined,
                    size: 19,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    canSubmit ? 'Continuar' : 'Completa el nombre y la firma',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // ============================================================
  // ACTIONS
  // ============================================================

  void _clearSignature() {
    _signatureController.clear();

    final vm = ref.read(
      deliveryConfirmationViewModelProvider,
    );

    vm.updateSignature(null);
  }

  Future<void> _processSubmission() async {
    if (_sending) {
      return;
    }

    final Uint8List? signatureBytes = await _signatureController.toPngBytes();

    if (!mounted) {
      return;
    }

    if (signatureBytes == null || signatureBytes.isEmpty) {
      _showError(
        'Por favor, realiza la firma correctamente.',
      );
      return;
    }

    final vm = ref.read(
      deliveryConfirmationViewModelProvider,
    );

    vm.updateSignature(signatureBytes);

    setState(() {
      _sending = true;
    });

    final success = await vm.sendConfirmation();

    if (!mounted) {
      return;
    }

    if (!success) {
      setState(() {
        _sending = false;
      });

      _showError(
        vm.errorMessage ?? 'No se pudo enviar la confirmación.',
      );

      return;
    }

    context.pop(true);
  }

  // ============================================================
  // ERROR
  // ============================================================

  void _showError(String message) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.errorRed,
        behavior: SnackBarBehavior.floating,
      ),
    );

    ref
        .read(
          deliveryConfirmationViewModelProvider,
        )
        .clearError();
  }

  // ============================================================
  // DECORATION
  // ============================================================

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppColors.surfaceDark.withValues(alpha: .05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}
