class ContainerMovementModel {
  final String? id;
  final String? contenedorMovido;
  final String? estadoContenedor;
  final String? estatus;
  final String? fechaHora;
  final String? folio;
  final String? numeroSerieContenedor;
  final String? operador;
  final String? operadorId;
  final String? remision;
  final String? sitioId;
  final String? sitioNombre;
  final String? tipoMovimiento;
  final String? ubicacionContenedor;
  final String? unidad;
  final String? unidadLocal;
  final String? unidadLocalId;

  const ContainerMovementModel({
    this.id,
    this.contenedorMovido,
    this.estadoContenedor,
    this.estatus,
    this.fechaHora,
    this.folio,
    this.numeroSerieContenedor,
    this.operador,
    this.operadorId,
    this.remision,
    this.sitioId,
    this.sitioNombre,
    this.tipoMovimiento,
    this.ubicacionContenedor,
    this.unidad,
    this.unidadLocal,
    this.unidadLocalId,
  });

  factory ContainerMovementModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ContainerMovementModel(
      id: json['id']?.toString(),
      contenedorMovido: json['contenedor_movido']?.toString(),
      estadoContenedor: json['estado_contenedor']?.toString(),
      estatus: json['estatus']?.toString(),
      fechaHora: json['fecha_hora']?.toString(),
      folio: json['folio']?.toString(),
      numeroSerieContenedor: json['numero_serie_contenedor']?.toString(),
      operador: json['operador']?.toString(),
      operadorId: json['operador_id']?.toString(),
      remision: json['remision']?.toString(),
      sitioId: json['sitio_id']?.toString(),
      sitioNombre: json['sitio_nombre']?.toString(),
      tipoMovimiento: json['tipo_movimiento']?.toString(),
      ubicacionContenedor: json['ubicacion_contenedor']?.toString(),
      unidad: json['unidad']?.toString(),
      unidadLocal: json['unidad_local']?.toString(),
      unidadLocalId: json['unidad_local_id']?.toString(),
    );
  }
}
