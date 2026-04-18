/// Revenue attributed to one barber in a period (mock / future API).
class BarberRevenueSummary {
  final String barberId;
  final String barberName;
  final double revenue;
  final int completedAppointments;
  final int lineItemsCompleted;

  const BarberRevenueSummary({
    required this.barberId,
    required this.barberName,
    required this.revenue,
    required this.completedAppointments,
    required this.lineItemsCompleted,
  });
}

/// Shop-wide revenue snapshot for admin dashboards.
class ShopRevenueSummary {
  final double totalRevenue;
  final int completedCount;
  final int scheduledActiveCount;
  final int cancelledCount;

  const ShopRevenueSummary({
    required this.totalRevenue,
    required this.completedCount,
    required this.scheduledActiveCount,
    required this.cancelledCount,
  });
}
