class ServicesFinishedDetailModel {
  final String? clienteAsignado;
  final ServiceContactModel? destinatario;
  final String? destino;
  final List<String> escalas;
  final String? estatusLiquidacion;
  final String? estatusRemision;
  final String? estatusViaje;
  final String? fechaCarga;
  final String? fechaDescarga;
  final String? fechaFinViaje;
  final String? fechaInicioViaje;
  final String? idRemision;
  final String? idSolicitud;
  final bool isFinished;
  final String? numeroServicioRemision;
  final String? origen;
  final double pagoTotal;
  final String? referralStatus;
  final ServiceContactModel? remitente;
  final String? responsable;
  final FinancialSummaryModel? resumenFinanciero;
  final String? tipoServicio;
  final double viaticos;

  const ServicesFinishedDetailModel({
    this.clienteAsignado,
    this.destinatario,
    this.destino,
    this.escalas = const [],
    this.estatusLiquidacion,
    this.estatusRemision,
    this.estatusViaje,
    this.fechaCarga,
    this.fechaDescarga,
    this.fechaFinViaje,
    this.fechaInicioViaje,
    this.idRemision,
    this.idSolicitud,
    this.isFinished = false,
    this.numeroServicioRemision,
    this.origen,
    this.pagoTotal = 0,
    this.referralStatus,
    this.remitente,
    this.responsable,
    this.resumenFinanciero,
    this.tipoServicio,
    this.viaticos = 0,
  });

  factory ServicesFinishedDetailModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ServicesFinishedDetailModel(
      clienteAsignado: json['cliente_asignado'] as String?,
      destinatario: json['destinatario'] != null
          ? ServiceContactModel.fromJson(
              json['destinatario'] as Map<String, dynamic>,
            )
          : null,
      destino: json['destino'] as String?,
      escalas: (json['escalas'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .where((e) => e.trim().isNotEmpty)
              .toList() ??
          [],
      estatusLiquidacion: json['estatus_liquidacion'] as String?,
      estatusRemision: json['estatus_remision'] as String?,
      estatusViaje: json['estatus_viaje'] as String?,
      fechaCarga: json['fecha_carga'] as String?,
      fechaDescarga: json['fecha_descarga'] as String?,
      fechaFinViaje: json['fecha_fin_viaje'] as String?,
      fechaInicioViaje: json['fecha_inicio_viaje'] as String?,
      idRemision: json['id_remision'] as String?,
      idSolicitud: json['id_solicitud'] as String?,
      isFinished: json['is_finished'] as bool? ?? false,
      numeroServicioRemision: json['numero_servicio_remision'] as String?,
      origen: json['origen'] as String?,
      pagoTotal: _toDouble(json['pago_total']),
      referralStatus: json['referral_status'] as String?,
      remitente: json['remitente'] != null
          ? ServiceContactModel.fromJson(
              json['remitente'] as Map<String, dynamic>,
            )
          : null,
      responsable: json['responsable'] as String?,
      resumenFinanciero: json['resumen_financiero'] != null
          ? FinancialSummaryModel.fromJson(
              json['resumen_financiero'] as Map<String, dynamic>,
            )
          : null,
      tipoServicio: json['tipo_servicio'] as String?,
      viaticos: _toDouble(json['viaticos']),
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class ServiceContactModel {
  final String? contactoDirecto;
  final String? direccionCompleta;
  final String? nombre;
  final String? numeroTelefono;

  const ServiceContactModel({
    this.contactoDirecto,
    this.direccionCompleta,
    this.nombre,
    this.numeroTelefono,
  });

  factory ServiceContactModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ServiceContactModel(
      contactoDirecto: json['contacto_directo']?.toString(),
      direccionCompleta: json['direccion_completa'] as String?,
      nombre: json['nombre'] as String?,
      numeroTelefono: json['numero_telefono']?.toString(),
    );
  }
}

class FinancialSummaryModel {
  final double comisionServicio;
  final double comisionesExtra;
  final double diferenciaViaticos;
  final String? estatusLiquidacion;
  final double pagoTotal;
  final double viaticos;
  final double viaticosComprobados;

  const FinancialSummaryModel({
    this.comisionServicio = 0,
    this.comisionesExtra = 0,
    this.diferenciaViaticos = 0,
    this.estatusLiquidacion,
    this.pagoTotal = 0,
    this.viaticos = 0,
    this.viaticosComprobados = 0,
  });

  factory FinancialSummaryModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return FinancialSummaryModel(
      comisionServicio: _toDouble(json['comision_servicio']),
      comisionesExtra: _toDouble(json['comisiones_extra']),
      diferenciaViaticos: _toDouble(json['diferencia_viaticos']),
      estatusLiquidacion: json['estatus_liquidacion'] as String?,
      pagoTotal: _toDouble(json['pago_total']),
      viaticos: _toDouble(json['viaticos']),
      viaticosComprobados: _toDouble(json['viaticos_comprobados']),
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
