class RegisterContainerMovement {
  final String? serieContenedor;
  final String? tipoMovimiento;
  final String? ubicacionOrigenId;
  final String? ubicacionDestinoId;
  final double? peso;
  final String? estadoContenedor;
  final String? comentarios;
  final String? evidenciaBase64;
  final String? nombreEvidencia;
  final String? movementId;

  const RegisterContainerMovement({
    required this.serieContenedor,
    required this.tipoMovimiento,
    required this.ubicacionOrigenId,
    required this.ubicacionDestinoId,
    required this.peso,
    required this.estadoContenedor,
    required this.comentarios,
    this.evidenciaBase64,
    this.nombreEvidencia,
    this.movementId,
  });
}
