import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/models/appointment_model.dart';
import '../../domain/models/barber_model.dart';
import '../../domain/models/dashboard_metric.dart';
import '../../domain/models/revenue_models.dart';
import '../../domain/repositories/i_dashboard_repository.dart';
import 'mock_data_store.dart';

class MockDashboardRepository implements IDashboardRepository {
  MockDataStore get _store => MockDataStore.instance;

  static final _currency = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');

  @override
  Future<List<DashboardMetric>> getAdminKpis({DateTime? referenceDate}) async {
    await Future.delayed(const Duration(milliseconds: 320));
    final ref = referenceDate ?? DateTime.now();
    final summary = await getShopRevenueSummary(month: ref);
    final avg = _averageRating();

    return [
      DashboardMetric(
        id: 'kpi_rev',
        label: 'Faturamento',
        value: _currency.format(summary.totalRevenue),
        subtitle: _monthLabel(ref),
        icon: Icons.attach_money_rounded,
        trend: MetricTrend.up,
        trendLabel: '+12%',
        numericValue: summary.totalRevenue,
      ),
      DashboardMetric(
        id: 'kpi_done',
        label: 'Atendimentos',
        value: '${summary.completedCount}',
        subtitle: 'Concluídos no mês',
        icon: Icons.check_circle_outline_rounded,
        trend: MetricTrend.up,
        trendLabel: '+8%',
        numericValue: summary.completedCount.toDouble(),
      ),
      DashboardMetric(
        id: 'kpi_clients',
        label: 'Clientes',
        value: '${_store.clients.length}',
        subtitle: 'Base mock',
        icon: Icons.people_outline_rounded,
        trend: MetricTrend.neutral,
        trendLabel: '',
        numericValue: _store.clients.length.toDouble(),
      ),
      DashboardMetric(
        id: 'kpi_rating',
        label: 'Nota média',
        value: avg.toStringAsFixed(1),
        subtitle: '${_store.reviews.length} avaliações',
        icon: Icons.star_rounded,
        trend: MetricTrend.up,
        trendLabel: '↑',
        numericValue: avg,
      ),
    ];
  }

  @override
  Future<List<DashboardMetric>> getBarberKpis(String barberId,
      {DateTime? referenceDate}) async {
    await Future.delayed(const Duration(milliseconds: 320));
    final ref = referenceDate ?? DateTime.now();
    final rows = await _barberRows(ref);
    BarberRevenueSummary row;
    try {
      row = rows.firstWhere((r) => r.barberId == barberId);
    } catch (_) {
      var name = 'Profissional';
      for (final x in _store.barbers) {
        if (x.id == barberId) {
          name = x.name;
          break;
        }
      }
      row = BarberRevenueSummary(
        barberId: barberId,
        barberName: name,
        revenue: 0,
        completedAppointments: 0,
        lineItemsCompleted: 0,
      );
    }

    BarberModel? b;
    for (final x in _store.barbers) {
      if (x.id == barberId) {
        b = x;
        break;
      }
    }

    return [
      DashboardMetric(
        id: 'br_rev',
        label: 'Faturamento (mês)',
        value: _currency.format(row.revenue),
        subtitle: _monthLabel(ref),
        icon: Icons.payments_outlined,
        trend: MetricTrend.up,
        trendLabel: '+6%',
        numericValue: row.revenue,
      ),
      DashboardMetric(
        id: 'br_done',
        label: 'Concluídos',
        value: '${row.completedAppointments}',
        subtitle: 'Agendamentos finalizados',
        icon: Icons.task_alt_rounded,
        trend: MetricTrend.neutral,
        trendLabel: '',
        numericValue: row.completedAppointments.toDouble(),
      ),
      DashboardMetric(
        id: 'br_rating',
        label: 'Sua nota',
        value: (b?.rating ?? 0).toStringAsFixed(1),
        subtitle: '${b?.reviewCount ?? 0} avaliações',
        icon: Icons.star_half_rounded,
        trend: MetricTrend.up,
        trendLabel: '',
        numericValue: b?.rating,
      ),
    ];
  }

  @override
  Future<ShopRevenueSummary> getShopRevenueSummary({DateTime? month}) async {
    await Future.delayed(const Duration(milliseconds: 280));
    final ref = month ?? DateTime.now();
    double total = 0;
    var completed = 0;
    var scheduled = 0;
    var cancelled = 0;

    for (final a in _store.appointments) {
      if (!_inMonth(a.scheduledAt, ref)) continue;
      switch (a.status) {
        case AppointmentStatus.completed:
          completed++;
          total += a.totalPrice;
          break;
        case AppointmentStatus.cancelled:
          cancelled++;
          break;
        case AppointmentStatus.scheduled:
        case AppointmentStatus.confirmed:
        case AppointmentStatus.inProgress:
          scheduled++;
          break;
        case AppointmentStatus.noShow:
          break;
      }
    }

    return ShopRevenueSummary(
      totalRevenue: total,
      completedCount: completed,
      scheduledActiveCount: scheduled,
      cancelledCount: cancelled,
    );
  }

  @override
  Future<List<BarberRevenueSummary>> getBarberRevenueBreakdown(
      {DateTime? month}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final ref = month ?? DateTime.now();
    return _barberRows(ref);
  }

  Future<List<BarberRevenueSummary>> _barberRows(DateTime ref) async {
    final map = <String, ({double rev, int appts, int lines})>{};
    for (final b in _store.barbers) {
      map[b.id] = (rev: 0.0, appts: 0, lines: 0);
    }

    for (final a in _store.appointments) {
      if (a.status != AppointmentStatus.completed) continue;
      if (!_inMonth(a.scheduledAt, ref)) continue;
      final barbersInAppt = a.lines.map((l) => l.barberId).toSet();
      for (final bid in barbersInAppt) {
        final lines = a.lines.where((l) => l.barberId == bid).toList();
        final rev = lines.fold<double>(0, (s, l) => s + l.price);
        final cur = map[bid] ?? (rev: 0.0, appts: 0, lines: 0);
        map[bid] = (
          rev: cur.rev + rev,
          appts: cur.appts + 1,
          lines: cur.lines + lines.length,
        );
      }
    }

    return _store.barbers.map((b) {
      final r = map[b.id]!;
      return BarberRevenueSummary(
        barberId: b.id,
        barberName: b.name,
        revenue: r.rev,
        completedAppointments: r.appts,
        lineItemsCompleted: r.lines,
      );
    }).toList();
  }

  @override
  Future<List<Map<String, dynamic>>> getMonthlyRevenueSeries() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List<Map<String, dynamic>>.from(MockData.monthlyRevenue);
  }

  bool _inMonth(DateTime d, DateTime ref) =>
      d.year == ref.year && d.month == ref.month;

  String _monthLabel(DateTime ref) =>
      DateFormat.yMMMM('pt_BR').format(DateTime(ref.year, ref.month));

  double _averageRating() {
    if (_store.reviews.isEmpty) return 0;
    final s = _store.reviews.fold<double>(0, (a, r) => a + r.rating);
    return s / _store.reviews.length;
  }
}
