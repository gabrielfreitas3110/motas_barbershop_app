import '../../models/service_model.dart';

abstract interface class IServiceRepository {
  Future<List<ServiceModel>> getServices();
  Future<ServiceModel> getServiceById(String id);
  Future<ServiceModel> updateService(ServiceModel service);
}
