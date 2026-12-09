import 'package:segadi/features/services_finished/domain/entities/services_finished_detail_entity.dart';
import 'package:segadi/features/services_finished/data/models/services_finished_detail_model.dart';

class ServicesFinishedDetailMapper {
  static ServicesFinishedDetailEntity toEntity(
    ServicesFinishedDetailModel model,
  ) {
    return ServicesFinishedDetailEntity(
      idRemision: model.idRemision,
      idSolicitud: model.idSolicitud,
      service: model.numeroServicioRemision,
      client: model.clienteAsignado,
      origin: model.origen,
      destination: model.destino,
      scales: model.escalas,
      liquidationStatus: model.estatusLiquidacion,
      referralStatus: model.referralStatus,
      tripStatus: model.estatusViaje,
      loadDate: model.fechaCarga,
      unloadDate: model.fechaDescarga,
      tripStartDate: model.fechaInicioViaje,
      tripEndDate: model.fechaFinViaje,
      isFinished: model.isFinished,
      totalPayment: model.pagoTotal,
      expenses: model.viaticos,
      sender:
          model.remitente == null ? null : _contactToEntity(model.remitente!),
      recipient: model.destinatario == null
          ? null
          : _contactToEntity(model.destinatario!),
      financialSummary: model.resumenFinanciero == null
          ? null
          : _financialToEntity(model.resumenFinanciero!),
      responsible: model.responsable,
      serviceType: model.tipoServicio,
    );
  }

  static ServiceContactEntity _contactToEntity(
    ServiceContactModel model,
  ) {
    return ServiceContactEntity(
      name: model.nombre,
      address: model.direccionCompleta,
      phone: model.numeroTelefono,
      directContact: model.contactoDirecto,
    );
  }

  static FinancialSummaryEntity _financialToEntity(
    FinancialSummaryModel model,
  ) {
    return FinancialSummaryEntity(
      serviceCommission: model.comisionServicio,
      extraCommissions: model.comisionesExtra,
      travelExpensesDifference: model.diferenciaViaticos,
      liquidationStatus: model.estatusLiquidacion,
      totalPayment: model.pagoTotal,
      travelExpenses: model.viaticos,
      verifiedTravelExpenses: model.viaticosComprobados,
    );
  }
}
