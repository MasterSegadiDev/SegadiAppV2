class ServicesFinishedEntity {
  final String? id;
  final String? idSolicitud;
  final String? service;
  final String? client;
  final String? origin;
  final String? destination;
  final List<String> scales;
  final String? loadDate;
  final String? unloadDate;
  final String? liquidationStatus;
  final String? tripStatus;
  final String? referralStatus;
  final String? responsible;
  final String? serviceType;
  final bool isFinished;

  const ServicesFinishedEntity({
    this.id,
    this.idSolicitud,
    this.service,
    this.client,
    this.origin,
    this.destination,
    this.scales = const [],
    this.loadDate,
    this.unloadDate,
    this.liquidationStatus,
    this.tripStatus,
    this.referralStatus,
    this.responsible,
    this.serviceType,
    this.isFinished = false,
  });
}
