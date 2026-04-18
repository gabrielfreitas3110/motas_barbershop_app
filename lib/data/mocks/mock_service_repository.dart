import '../../domain/models/service_model.dart';
import '../../domain/repositories/i_service_repository.dart';
import 'mock_data_store.dart';

class MockServiceRepository implements IServiceRepository {
  MockDataStore get _store => MockDataStore.instance;

  @override
  Future<List<ServiceModel>> getServices() async {
    await Future.delayed(const Duration(milliseconds: 220));
    return List<ServiceModel>.from(_store.services);
  }

  @override
  Future<ServiceModel> getServiceById(String id) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return _store.services.firstWhere(
      (s) => s.id == id,
      orElse: () => throw StateError('Serviço não encontrado'),
    );
  }

  @override
  Future<ServiceModel> updateService(ServiceModel service) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final i = _store.services.indexWhere((s) => s.id == service.id);
    if (i == -1) throw StateError('Serviço não encontrado');
    _store.services[i] = service;
    return service;
  }
}
