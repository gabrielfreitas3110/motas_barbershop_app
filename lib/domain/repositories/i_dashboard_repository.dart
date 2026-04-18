import '../models/dashboard_metric.dart';
import '../models/revenue_models.dart';

abstract interface class IDashboardRepository {
  Future<List<DashboardMetric>> getAdminKpis({DateTime? referenceDate});

  Future<List<DashboardMetric>> getBarberKpis(String barberId,
      {DateTime? referenceDate});

  Future<ShopRevenueSummary> getShopRevenueSummary({DateTime? month});

  Future<List<BarberRevenueSummary>> getBarberRevenueBreakdown({DateTime? month});

  /// Chart-friendly series: `{ 'month': 'Jan', 'value': 9800.0 }`
  Future<List<Map<String, dynamic>>> getMonthlyRevenueSeries();
}
