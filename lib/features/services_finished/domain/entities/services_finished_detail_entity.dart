class ServicesFinishedDetailEntity {
  final String? idRemision;
  final String? idSolicitud;
  final String? service;
  final String? client;
  final String? origin;
  final String? destination;
  final List<String> scales;
  final String? liquidationStatus;
  final String? referralStatus;
  final String? tripStatus;
  final String? loadDate;
  final String? unloadDate;
  final String? tripStartDate;
  final String? tripEndDate;
  final bool isFinished;
  final double totalPayment;
  final double expenses;

  final ServiceContactEntity? sender;
  final ServiceContactEntity? recipient;
  final FinancialSummaryEntity? financialSummary;

  final String? responsible;
  final String? serviceType;

  const ServicesFinishedDetailEntity({
    this.idRemision,
    this.idSolicitud,
    this.service,
    this.client,
    this.origin,
    this.destination,
    this.scales = const [],
    this.liquidationStatus,
    this.referralStatus,
    this.tripStatus,
    this.loadDate,
    this.unloadDate,
    this.tripStartDate,
    this.tripEndDate,
    this.isFinished = false,
    this.totalPayment = 0,
    this.expenses = 0,
    this.sender,
    this.recipient,
    this.financialSummary,
    this.responsible,
    this.serviceType,
  });
}

class ServiceContactEntity {
  final String? name;
  final String? address;
  final String? phone;
  final String? directContact;

  const ServiceContactEntity({
    this.name,
    this.address,
    this.phone,
    this.directContact,
  });
}

class FinancialSummaryEntity {
  final double serviceCommission;
  final double extraCommissions;
  final double travelExpensesDifference;
  final double totalPayment;
  final double travelExpenses;
  final double verifiedTravelExpenses;
  final String? liquidationStatus;

  const FinancialSummaryEntity({
    this.serviceCommission = 0,
    this.extraCommissions = 0,
    this.travelExpensesDifference = 0,
    this.totalPayment = 0,
    this.travelExpenses = 0,
    this.verifiedTravelExpenses = 0,
    this.liquidationStatus,
  });
}
