class ServicesFinishedModel {
  final String? clienteAsignado;
  final String? destino;
  final List<String>? escalas;
  final String? estatusLiquidacion;
  final String? estatusRemision;
  final String? estatusViaje;
  final String? fechaCarga;
  final String? fechaDescarga;
  final String? idRemision;
  final String? idSolicitud;
  final bool? isFinished;
  final String? numeroServicioRemision;
  final String? origen;
  final String? referralStatus;
  final String? responsable;
  final String? tipoServicio;

  const ServicesFinishedModel({
    this.clienteAsignado,
    this.destino,
    this.escalas,
    this.estatusLiquidacion,
    this.estatusRemision,
    this.estatusViaje,
    this.fechaCarga,
    this.fechaDescarga,
    this.idRemision,
    this.idSolicitud,
    this.isFinished,
    this.numeroServicioRemision,
    this.origen,
    this.referralStatus,
    this.responsable,
    this.tipoServicio,
  });

  factory ServicesFinishedModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ServicesFinishedModel(
      clienteAsignado: json['cliente_asignado'] as String?,
      destino: json['destino'] as String?,
      escalas: (json['escalas'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      estatusLiquidacion: json['estatus_liquidacion'] as String?,
      estatusRemision: json['estatus_remision'] as String?,
      estatusViaje: json['estatus_viaje'] as String?,
      fechaCarga: json['fecha_carga'] as String?,
      fechaDescarga: json['fecha_descarga'] as String?,
      idRemision: json['id_remision'] as String?,
      idSolicitud: json['id_solicitud'] as String?,
      isFinished: json['is_finished'] as bool?,
      numeroServicioRemision: json['numero_servicio_remision'] as String?,
      origen: json['origen'] as String?,
      referralStatus: json['referral_status'] as String?,
      responsable: json['responsable'] as String?,
      tipoServicio: json['tipo_servicio'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cliente_asignado': clienteAsignado,
      'destino': destino,
      'escalas': escalas,
      'estatus_liquidacion': estatusLiquidacion,
      'estatus_remision': estatusRemision,
      'estatus_viaje': estatusViaje,
      'fecha_carga': fechaCarga,
      'fecha_descarga': fechaDescarga,
      'id_remision': idRemision,
      'id_solicitud': idSolicitud,
      'is_finished': isFinished,
      'numero_servicio_remision': numeroServicioRemision,
      'origen': origen,
      'referral_status': referralStatus,
      'responsable': responsable,
      'tipo_servicio': tipoServicio,
    };
  }
}
