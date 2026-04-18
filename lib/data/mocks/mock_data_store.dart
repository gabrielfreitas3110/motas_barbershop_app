import 'package:flutter/material.dart';
import '../../domain/models/models.dart';

/// Central in-memory store for all mock data + mutable state.
///
/// All mock repositories read through this singleton so rules stay consistent
/// (overlap, revenue, notifications). Replace with API + local cache later.
final class MockDataStore {
  MockDataStore._() {
    _seed();
  }

  static final MockDataStore instance = MockDataStore._();

  late List<ServiceModel> services;
  late List<BarberModel> barbers;
  late final List<UserModel> clients;
  late final List<UserModel> barberUsers;
  late final UserModel adminUser;

  late List<AppointmentModel> appointments;
  late List<ReviewModel> reviews;
  late List<NotificationItem> notifications;

  final Map<String, Set<String>> favoriteBarberIdsByClient = {};
  final Map<String, Set<String>> favoriteServiceIdsByClient = {};

  int _idSeq = 9000;

  String nextId(String prefix) => '${prefix}_${_idSeq++}';

  List<UserModel> get allLoginUsers => [
        ...clients,
        ...barberUsers,
        adminUser,
      ];

  Map<String, String> get serviceNames =>
      {for (final s in services) s.id: s.name};

  Map<String, double> get servicePrices =>
      {for (final s in services) s.id: s.price};

  Map<String, int> get serviceDurations =>
      {for (final s in services) s.id: s.durationMinutes};

  void reset() {
    _seed();
  }

  void _seed() {
    services = List<ServiceModel>.from(_seedServices);
    barbers = List<BarberModel>.from(_seedBarbers);
    clients = List.from(_seedClients);
    barberUsers = List.from(_seedBarberUsers);
    adminUser = _seedAdmin;

    final now = DateTime.now();
    appointments = _buildSeedAppointments(now);
    reviews = List.from(_seedReviews);
    notifications = List.from(_seedNotifications(now));

    favoriteBarberIdsByClient
      ..clear()
      ..addAll({
        'usr_c01': {'brb_01', 'brb_02'},
        'usr_c02': {'brb_01'},
      });
    favoriteServiceIdsByClient
      ..clear()
      ..addAll({
        'usr_c01': {'svc_01', 'svc_04'},
        'usr_c03': {'svc_02', 'svc_06'},
      });
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// Seed constants
// ═══════════════════════════════════════════════════════════════════════════

const List<ServiceModel> _seedServices = [
  ServiceModel(
    id: 'svc_01',
    name: 'Corte',
    description: 'Corte masculino clássico ou moderno, tesoura ou máquina.',
    price: 50,
    durationMinutes: 45,
    iconName: 'cut',
  ),
  ServiceModel(
    id: 'svc_02',
    name: 'Selagem',
    description:
        'Selagem capilar com nutrição profunda e efeito liso e brilhoso.',
    price: 70,
    durationMinutes: 60,
    iconName: 'spa',
  ),
  ServiceModel(
    id: 'svc_03',
    name: 'Barba',
    description: 'Modelagem e acabamento de barba com navalha e produtos.',
    price: 45,
    durationMinutes: 30,
    iconName: 'face',
  ),
  ServiceModel(
    id: 'svc_04',
    name: 'Corte e barba',
    description: 'Combo completo: corte + barba com acabamento impecável.',
    price: 90,
    durationMinutes: 75,
    iconName: 'star',
  ),
  ServiceModel(
    id: 'svc_05',
    name: 'Sobrancelha',
    description: 'Design e acabamento de sobrancelha masculina.',
    price: 15,
    durationMinutes: 15,
    iconName: 'brush',
  ),
  ServiceModel(
    id: 'svc_06',
    name: 'Hidratação',
    description: 'Hidratação capilar profunda com máscara nutritiva.',
    price: 40,
    durationMinutes: 30,
    iconName: 'water_drop',
  ),
];

const List<BarberModel> _seedBarbers = [
  BarberModel(
    id: 'brb_01',
    userId: 'usr_b01',
    name: 'Felipe Mota',
    specialty: 'Fundador · Degradê & Navalhado',
    bio:
        'Fundador da Mota\'s Barbearia com mais de 12 anos de experiência. '
        'Especialista em degradê e acabamentos com navalha.',
    rating: 5.0,
    reviewCount: 248,
    totalCuts: 3800,
    serviceIds: ['svc_01', 'svc_02', 'svc_03', 'svc_04', 'svc_05', 'svc_06'],
    workingDays: ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'],
    workingHoursStart: '09:00',
    workingHoursEnd: '19:00',
  ),
  BarberModel(
    id: 'brb_02',
    userId: 'usr_b02',
    name: 'Carlos Eduardo',
    specialty: 'Barba & Acabamentos',
    bio:
        '8 anos de experiência com foco em barba e acabamentos precisos.',
    rating: 4.8,
    reviewCount: 182,
    totalCuts: 2600,
    serviceIds: ['svc_01', 'svc_03', 'svc_04', 'svc_05'],
    workingDays: ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta'],
    workingHoursStart: '10:00',
    workingHoursEnd: '18:00',
  ),
  BarberModel(
    id: 'brb_03',
    userId: 'usr_b03',
    name: 'André Santos',
    specialty: 'Coloração & Tratamentos',
    bio: 'Especialista em coloração e tratamentos capilares masculinos.',
    rating: 4.9,
    reviewCount: 134,
    totalCuts: 1950,
    serviceIds: ['svc_01', 'svc_02', 'svc_03', 'svc_06'],
    workingDays: ['Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'],
    workingHoursStart: '09:00',
    workingHoursEnd: '17:00',
  ),
  BarberModel(
    id: 'brb_04',
    userId: 'usr_b04',
    name: 'Lucas Barbosa',
    specialty: 'Cortes Modernos & Degradê',
    bio: 'Especializado em cortes modernos, degradê e estilos urbanos.',
    rating: 4.7,
    reviewCount: 97,
    totalCuts: 1200,
    serviceIds: ['svc_01', 'svc_03', 'svc_04', 'svc_05'],
    workingDays: ['Segunda', 'Quarta', 'Sexta', 'Sábado'],
    workingHoursStart: '11:00',
    workingHoursEnd: '19:00',
  ),
];

final List<UserModel> _seedClients = [
  UserModel(
    id: 'usr_c01',
    name: 'Gabriel Freitas',
    email: 'gabriel@email.com',
    phone: '(11) 99887-6655',
    role: UserRole.client,
    createdAt: DateTime(2023, 3, 10),
  ),
  UserModel(
    id: 'usr_c02',
    name: 'Rodrigo Alves',
    email: 'rodrigo@email.com',
    phone: '(11) 98765-4321',
    role: UserRole.client,
    createdAt: DateTime(2023, 6, 5),
  ),
  UserModel(
    id: 'usr_c03',
    name: 'Matheus Costa',
    email: 'matheus@email.com',
    phone: '(11) 97654-3210',
    role: UserRole.client,
    createdAt: DateTime(2023, 8, 20),
  ),
  UserModel(
    id: 'usr_c04',
    name: 'Bruno Ferreira',
    email: 'bruno@email.com',
    phone: '(11) 96543-2109',
    role: UserRole.client,
    createdAt: DateTime(2024, 1, 15),
  ),
  UserModel(
    id: 'usr_c05',
    name: 'Diego Nascimento',
    email: 'diego@email.com',
    phone: '(11) 95432-1098',
    role: UserRole.client,
    createdAt: DateTime(2024, 2, 28),
  ),
];

final List<UserModel> _seedBarberUsers = [
  UserModel(
    id: 'usr_b01',
    name: 'Felipe Mota',
    email: 'felipe@motasbarbearia.com',
    phone: '(11) 99999-0001',
    role: UserRole.barber,
    createdAt: DateTime(2020, 1, 1),
  ),
  UserModel(
    id: 'usr_b02',
    name: 'Carlos Eduardo',
    email: 'carlos@motasbarbearia.com',
    phone: '(11) 99999-0002',
    role: UserRole.barber,
    createdAt: DateTime(2021, 3, 15),
  ),
  UserModel(
    id: 'usr_b03',
    name: 'André Santos',
    email: 'andre@motasbarbearia.com',
    phone: '(11) 99999-0003',
    role: UserRole.barber,
    createdAt: DateTime(2022, 6, 10),
  ),
  UserModel(
    id: 'usr_b04',
    name: 'Lucas Barbosa',
    email: 'lucas@motasbarbearia.com',
    phone: '(11) 99999-0004',
    role: UserRole.barber,
    createdAt: DateTime(2023, 9, 5),
  ),
];

final UserModel _seedAdmin = UserModel(
  id: 'usr_adm',
  name: 'Admin Mota',
  email: 'admin@motasbarbearia.com',
  phone: '(11) 99999-9999',
  role: UserRole.admin,
  createdAt: DateTime(2020, 1, 1),
);

List<AppointmentModel> _buildSeedAppointments(DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final created = today.subtract(const Duration(days: 30));

  return [
    AppointmentModel.single(
      id: 'apt_001',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_04',
      serviceName: 'Corte e barba',
      servicePrice: 90,
      serviceDurationMinutes: 75,
      scheduledAt: today.add(const Duration(hours: 9)),
      status: AppointmentStatus.confirmed,
      notes: null,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_002',
      clientId: 'usr_c02',
      clientName: 'Rodrigo Alves',
      barberId: 'brb_02',
      barberName: 'Carlos Eduardo',
      serviceId: 'svc_01',
      serviceName: 'Corte',
      servicePrice: 50,
      serviceDurationMinutes: 45,
      scheduledAt: today.add(const Duration(hours: 10)),
      status: AppointmentStatus.confirmed,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_003',
      clientId: 'usr_c03',
      clientName: 'Matheus Costa',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_03',
      serviceName: 'Barba',
      servicePrice: 45,
      serviceDurationMinutes: 30,
      scheduledAt: today.add(const Duration(hours: 11, minutes: 30)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_004',
      clientId: 'usr_c04',
      clientName: 'Bruno Ferreira',
      barberId: 'brb_03',
      barberName: 'André Santos',
      serviceId: 'svc_02',
      serviceName: 'Selagem',
      servicePrice: 70,
      serviceDurationMinutes: 60,
      scheduledAt: today.add(const Duration(hours: 14)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_005',
      clientId: 'usr_c05',
      clientName: 'Diego Nascimento',
      barberId: 'brb_04',
      barberName: 'Lucas Barbosa',
      serviceId: 'svc_01',
      serviceName: 'Corte',
      servicePrice: 50,
      serviceDurationMinutes: 45,
      scheduledAt: today.add(const Duration(hours: 15, minutes: 30)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_006',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_01',
      serviceName: 'Corte',
      servicePrice: 50,
      serviceDurationMinutes: 45,
      scheduledAt: today.add(const Duration(days: 1, hours: 10)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_007',
      clientId: 'usr_c02',
      clientName: 'Rodrigo Alves',
      barberId: 'brb_02',
      barberName: 'Carlos Eduardo',
      serviceId: 'svc_04',
      serviceName: 'Corte e barba',
      servicePrice: 90,
      serviceDurationMinutes: 75,
      scheduledAt: today.add(const Duration(days: 1, hours: 14)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_008',
      clientId: 'usr_c03',
      clientName: 'Matheus Costa',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_04',
      serviceName: 'Corte e barba',
      servicePrice: 90,
      serviceDurationMinutes: 75,
      scheduledAt: today.add(const Duration(days: 3, hours: 9)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    AppointmentModel.single(
      id: 'apt_009',
      clientId: 'usr_c04',
      clientName: 'Bruno Ferreira',
      barberId: 'brb_03',
      barberName: 'André Santos',
      serviceId: 'svc_06',
      serviceName: 'Hidratação',
      servicePrice: 40,
      serviceDurationMinutes: 30,
      scheduledAt: today.add(const Duration(days: 4, hours: 11)),
      status: AppointmentStatus.scheduled,
      createdAt: created,
    ),
    // Multi-service, multi-barber sequential bundle (same cliente)
    AppointmentModel(
      id: 'apt_multi_01',
      clientId: 'usr_c02',
      clientName: 'Rodrigo Alves',
      scheduledAt: today.add(const Duration(hours: 17)),
      status: AppointmentStatus.confirmed,
      notes: 'Combo: corte com Felipe e barba com Carlos (sequencial).',
      createdAt: created,
      lines: const [
        AppointmentLineModel(
          id: 'apt_multi_01_ln0',
          serviceId: 'svc_01',
          serviceName: 'Corte',
          price: 50,
          durationMinutes: 45,
          barberId: 'brb_01',
          barberName: 'Felipe Mota',
          startOffsetMinutes: 0,
        ),
        AppointmentLineModel(
          id: 'apt_multi_01_ln1',
          serviceId: 'svc_03',
          serviceName: 'Barba',
          price: 45,
          durationMinutes: 30,
          barberId: 'brb_02',
          barberName: 'Carlos Eduardo',
          startOffsetMinutes: 45,
        ),
      ],
    ),
    // Past / history
    AppointmentModel.single(
      id: 'apt_010',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_04',
      serviceName: 'Corte e barba',
      servicePrice: 90,
      serviceDurationMinutes: 75,
      scheduledAt: today.subtract(const Duration(days: 7, hours: -10)),
      status: AppointmentStatus.completed,
      createdAt: today.subtract(const Duration(days: 10)),
    ),
    AppointmentModel.single(
      id: 'apt_011',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_03',
      serviceName: 'Barba',
      servicePrice: 45,
      serviceDurationMinutes: 30,
      scheduledAt: today.subtract(const Duration(days: 14, hours: -14)),
      status: AppointmentStatus.completed,
      createdAt: today.subtract(const Duration(days: 16)),
    ),
    AppointmentModel.single(
      id: 'apt_012',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_02',
      barberName: 'Carlos Eduardo',
      serviceId: 'svc_01',
      serviceName: 'Corte',
      servicePrice: 50,
      serviceDurationMinutes: 45,
      scheduledAt: today.subtract(const Duration(days: 30, hours: -11)),
      status: AppointmentStatus.completed,
      createdAt: today.subtract(const Duration(days: 32)),
    ),
    AppointmentModel.single(
      id: 'apt_013',
      clientId: 'usr_c02',
      clientName: 'Rodrigo Alves',
      barberId: 'brb_01',
      barberName: 'Felipe Mota',
      serviceId: 'svc_04',
      serviceName: 'Corte e barba',
      servicePrice: 90,
      serviceDurationMinutes: 75,
      scheduledAt: today.subtract(const Duration(days: 5, hours: -9)),
      status: AppointmentStatus.completed,
      createdAt: today.subtract(const Duration(days: 7)),
    ),
    AppointmentModel.single(
      id: 'apt_014',
      clientId: 'usr_c03',
      clientName: 'Matheus Costa',
      barberId: 'brb_03',
      barberName: 'André Santos',
      serviceId: 'svc_02',
      serviceName: 'Selagem',
      servicePrice: 70,
      serviceDurationMinutes: 60,
      scheduledAt: today.subtract(const Duration(days: 10, hours: -15)),
      status: AppointmentStatus.cancelled,
      createdAt: today.subtract(const Duration(days: 12)),
    ),
  ];
}

final List<ReviewModel> _seedReviews = [
  ReviewModel(
    id: 'rev_01',
    appointmentId: 'apt_010',
    clientId: 'usr_c01',
    clientName: 'Gabriel Freitas',
    barberId: 'brb_01',
    rating: 5.0,
    comment: 'Melhor barbearia da cidade! Felipe é incrível, acabamento impecável.',
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
  ),
  ReviewModel(
    id: 'rev_02',
    appointmentId: 'apt_013',
    clientId: 'usr_c02',
    clientName: 'Rodrigo Alves',
    barberId: 'brb_01',
    rating: 5.0,
    comment: 'Atendimento top, ambiente muito agradável. Voltarei sempre!',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  ReviewModel(
    id: 'rev_03',
    appointmentId: 'apt_012',
    clientId: 'usr_c01',
    clientName: 'Gabriel Freitas',
    barberId: 'brb_02',
    rating: 4.8,
    comment: 'Carlos é muito atencioso. Corte perfeito!',
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
  ),
];

List<NotificationItem> _seedNotifications(DateTime now) => [
      NotificationItem(
        id: 'ntf_01',
        userId: 'usr_c01',
        title: 'Agendamento confirmado',
        body:
            'Seu Corte e barba com Felipe Mota foi confirmado para hoje às 09h.',
        type: NotificationType.appointmentConfirmed,
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 2)),
        actionRoute: '/client/appointments',
      ),
      NotificationItem(
        id: 'ntf_02',
        userId: 'usr_c01',
        title: 'Lembrete de agendamento',
        body: 'Seu horário amanhã às 10h com Felipe Mota está chegando.',
        type: NotificationType.appointmentReminder,
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 5)),
        actionRoute: '/client/appointments',
      ),
      NotificationItem(
        id: 'ntf_03',
        userId: 'usr_c01',
        title: 'Promoção especial',
        body:
            'Combo Corte e barba + Sobrancelha por apenas R\$99. Oferta válida hoje.',
        type: NotificationType.promotion,
        isRead: true,
        createdAt: now.subtract(const Duration(days: 1)),
        actionRoute: '/client/book',
      ),
      NotificationItem(
        id: 'ntf_04',
        userId: 'usr_c01',
        title: 'Avalie seu atendimento',
        body: 'Como foi seu corte com Felipe Mota semana passada?',
        type: NotificationType.system,
        isRead: true,
        createdAt: now.subtract(const Duration(days: 7)),
      ),
      NotificationItem(
        id: 'ntf_adm_01',
        userId: 'usr_adm',
        title: 'Resumo diário',
        body: 'Hoje há 5 agendamentos confirmados na unidade.',
        type: NotificationType.system,
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
    ];

// ═══════════════════════════════════════════════════════════════════════════
// Static façade (imports existentes: `MockData.barbers`)
// ═══════════════════════════════════════════════════════════════════════════

abstract final class MockData {
  static List<ServiceModel> get services =>
      MockDataStore.instance.services;

  static List<BarberModel> get barbers => MockDataStore.instance.barbers;

  static List<UserModel> get clients => MockDataStore.instance.clients;

  static List<UserModel> get barberUsers => MockDataStore.instance.barberUsers;

  static UserModel get adminUser => MockDataStore.instance.adminUser;

  static UserModel get demoClient => clients.first;

  static UserModel get demoBarber => barberUsers.first;

  static List<AppointmentModel> get appointments =>
      MockDataStore.instance.appointments;

  static List<ReviewModel> get reviews => MockDataStore.instance.reviews;

  static List<NotificationItem> get notifications =>
      MockDataStore.instance.notifications;

  /// KPIs estáticos de referência (telas que ainda não injetam [IDashboardRepository]).
  static List<DashboardMetric> get adminMetrics => const [
        DashboardMetric(
          id: 'mtc_01',
          label: 'Faturamento',
          value: 'R\$ 9.600',
          subtitle: 'Este mês',
          icon: Icons.attach_money_rounded,
          trend: MetricTrend.up,
          trendLabel: '+18%',
          numericValue: 9600,
        ),
        DashboardMetric(
          id: 'mtc_02',
          label: 'Agendamentos',
          value: '142',
          subtitle: 'Este mês',
          icon: Icons.calendar_today_rounded,
          trend: MetricTrend.up,
          trendLabel: '+12%',
          numericValue: 142,
        ),
        DashboardMetric(
          id: 'mtc_03',
          label: 'Clientes',
          value: '87',
          subtitle: 'Ativos',
          icon: Icons.people_outline_rounded,
          trend: MetricTrend.up,
          trendLabel: '+5',
          numericValue: 87,
        ),
        DashboardMetric(
          id: 'mtc_04',
          label: 'Nota média',
          value: '4.9',
          subtitle: '248 avaliações',
          icon: Icons.star_rounded,
          trend: MetricTrend.up,
          trendLabel: '↑',
          numericValue: 4.9,
        ),
      ];

  static const List<Map<String, dynamic>> promotions = [
    {
      'id': 'prm_01',
      'title': 'Combo Gold',
      'subtitle': 'Corte + Barba + Sobrancelha',
      'originalPrice': 105.0,
      'promoPrice': 89.0,
      'validUntil': '30/04/2026',
      'tag': 'MAIS POPULAR',
    },
    {
      'id': 'prm_02',
      'title': 'Terça Premium',
      'subtitle': 'Todo corte com 15% OFF às terças',
      'originalPrice': 50.0,
      'promoPrice': 42.5,
      'validUntil': 'Toda terça',
      'tag': 'RECORRENTE',
    },
    {
      'id': 'prm_03',
      'title': 'Hidratação grátis',
      'subtitle': 'Ganhe hidratação na 5ª visita',
      'originalPrice': 40.0,
      'promoPrice': 0.0,
      'validUntil': 'Acúmulo',
      'tag': 'FIDELIDADE',
    },
  ];

  static const List<Map<String, dynamic>> monthlyRevenue = [
    {'month': 'Nov', 'value': 8200.0},
    {'month': 'Dez', 'value': 11400.0},
    {'month': 'Jan', 'value': 9800.0},
    {'month': 'Fev', 'value': 10500.0},
    {'month': 'Mar', 'value': 12200.0},
    {'month': 'Abr', 'value': 9600.0},
  ];

  @Deprecated('Use IBarberRepository / IAppointmentRepository scheduling')
  static const List<String> availableSlots = [
    '08:00', '08:30', '09:00', '09:30', '10:00', '10:30',
    '11:00', '11:30', '13:00', '13:30', '14:00', '14:30',
    '15:00', '15:30', '16:00', '16:30', '17:00', '17:30',
    '18:00', '18:30',
  ];

  @Deprecated('Use scheduling engine')
  static const List<String> bookedSlots = ['09:00', '10:00', '11:00', '14:00'];
}
