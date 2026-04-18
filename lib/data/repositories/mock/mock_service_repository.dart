import '../../datasources/mock/mock_data.dart';
import '../../models/service_model.dart';
import '../interfaces/i_service_repository.dart';

class MockServiceRepository implements IServiceRepository {
  final List<ServiceModel> _services = List.from(MockData.services);

  @override
  Future<List<ServiceModel>> getServices() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_services);
  }

  @override
  Future<ServiceModel> getServiceById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _services.firstWhere(
      (s) => s.id == id,
      orElse: () => throw Exception('Serviço não encontrado'),
    );
  }

  @override
  Future<ServiceModel> updateService(ServiceModel service) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _services.indexWhere((s) => s.id == service.id);
    if (index == -1) throw Exception('Serviço não encontrado');
    _services[index] = service;
    return service;
  }
}
