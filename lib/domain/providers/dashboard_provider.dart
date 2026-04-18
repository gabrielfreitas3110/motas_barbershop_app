import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard_metric.dart';
import '../models/revenue_models.dart';
import '../repositories/i_dashboard_repository.dart';
import '../../data/mocks/mock_dashboard_repository.dart';

final dashboardRepositoryProvider = Provider<IDashboardRepository>(
  (_) => MockDashboardRepository(),
);

final adminKpisProvider =
    FutureProvider.autoDispose<List<DashboardMetric>>((ref) async {
  return ref.read(dashboardRepositoryProvider).getAdminKpis();
});

final shopRevenueSummaryProvider =
    FutureProvider.autoDispose<ShopRevenueSummary>((ref) async {
  return ref.read(dashboardRepositoryProvider).getShopRevenueSummary();
});

final barberRevenueBreakdownProvider =
    FutureProvider.autoDispose<List<BarberRevenueSummary>>((ref) async {
  return ref.read(dashboardRepositoryProvider).getBarberRevenueBreakdown();
});

final barberKpisProvider =
    FutureProvider.autoDispose.family<List<DashboardMetric>, String>(
  (ref, barberId) async {
    return ref.read(dashboardRepositoryProvider).getBarberKpis(barberId);
  },
);
