import '../../models/user_model.dart';
import '../../models/barber_model.dart';
import '../../models/service_model.dart';
import '../../models/appointment_model.dart';
import '../../models/review_model.dart';
import '../../models/notification_model.dart';

abstract final class MockData {
  // ── Services ───────────────────────────────────────────────────────────────
  static final List<ServiceModel> services = [
    const ServiceModel(
      id: 'svc_01',
      name: 'Corte',
      description: 'Corte masculino clássico ou moderno, tesoura ou máquina.',
      price: 50,
      durationMinutes: 45,
      iconName: 'cut',
    ),
    const ServiceModel(
      id: 'svc_02',
      name: 'Selagem',
      description:
          'Selagem capilar com nutrição profunda e efeito liso e brilhoso.',
      price: 70,
      durationMinutes: 60,
      iconName: 'spa',
    ),
    const ServiceModel(
      id: 'svc_03',
      name: 'Barba',
      description: 'Modelagem e acabamento de barba com navalha e produtos.',
      price: 45,
      durationMinutes: 30,
      iconName: 'face',
    ),
    const ServiceModel(
      id: 'svc_04',
      name: 'Corte & Barba',
      description: 'Combo completo: corte + barba com acabamento impecável.',
      price: 90,
      durationMinutes: 75,
      iconName: 'star',
    ),
    const ServiceModel(
      id: 'svc_05',
      name: 'Sobrancelha',
      description: 'Design e acabamento de sobrancelha masculina.',
      price: 15,
      durationMinutes: 15,
      iconName: 'brush',
    ),
    const ServiceModel(
      id: 'svc_06',
      name: 'Hidratação',
      description: 'Hidratação capilar profunda com máscara nutritiva.',
      price: 40,
      durationMinutes: 30,
      iconName: 'water_drop',
    ),
  ];

  // ── Barbers ────────────────────────────────────────────────────────────────
  static final List<BarberModel> barbers = [
    const BarberModel(
      id: 'brb_01',
      userId: 'usr_b01',
      name: 'Felipe Mota',
      specialty: 'Fundador · Degradê & Navalhado',
      bio:
          'Fundador da Mota\'s Barbearia com mais de 12 anos de experiência. '
          'Especialista em degradê e acabamentos com navalha. '
          'Apaixonado pela arte da barbearia clássica com toque moderno.',
      rating: 5.0,
      reviewCount: 248,
      totalCuts: 3800,
      serviceIds: ['svc_01', 'svc_02', 'svc_03', 'svc_04', 'svc_05', 'svc_06'],
      workingDays: ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'],
      workingHoursStart: '09:00',
      workingHoursEnd: '19:00',
    ),
    const BarberModel(
      id: 'brb_02',
      userId: 'usr_b02',
      name: 'Carlos Eduardo',
      specialty: 'Barba & Acabamentos',
      bio:
          '8 anos de experiência com foco em barba e acabamentos precisos. '
          'Formado pelo Senac em técnicas de barbearia. '
          'Atende com paciência e atenção aos detalhes.',
      rating: 4.8,
      reviewCount: 182,
      totalCuts: 2600,
      serviceIds: ['svc_01', 'svc_03', 'svc_04', 'svc_05'],
      workingDays: ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta'],
      workingHoursStart: '10:00',
      workingHoursEnd: '18:00',
    ),
    const BarberModel(
      id: 'brb_03',
      userId: 'usr_b03',
      name: 'André Santos',
      specialty: 'Coloração & Tratamentos',
      bio:
          'Especialista em coloração e tratamentos capilares masculinos. '
          '6 anos de experiência, sempre atualizado com as últimas tendências. '
          'Mestre na selagem e hidratação profissional.',
      rating: 4.9,
      reviewCount: 134,
      totalCuts: 1950,
      serviceIds: ['svc_01', 'svc_02', 'svc_03', 'svc_06'],
      workingDays: ['Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'],
      workingHoursStart: '09:00',
      workingHoursEnd: '17:00',
    ),
    const BarberModel(
      id: 'brb_04',
      userId: 'usr_b04',
      name: 'Lucas Barbosa',
      specialty: 'Cortes Modernos & Degradê',
      bio:
          'Jovem talento da barbearia com 4 anos de experiência. '
          'Especializado em cortes modernos, degradê e estilos urbanos. '
          'Referência em cortes para o público jovem.',
      rating: 4.7,
      reviewCount: 97,
      totalCuts: 1200,
      serviceIds: ['svc_01', 'svc_03', 'svc_04', 'svc_05'],
      workingDays: ['Segunda', 'Quarta', 'Sexta', 'Sábado'],
      workingHoursStart: '11:00',
      workingHoursEnd: '19:00',
    ),
  ];

  // ── Users (Clients) ────────────────────────────────────────────────────────
  static final List<UserModel> clients = [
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

  // ── Barber Users ───────────────────────────────────────────────────────────
  static final List<UserModel> barberUsers = [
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

  // ── Admin User ─────────────────────────────────────────────────────────────
  static final UserModel adminUser = UserModel(
    id: 'usr_adm',
    name: 'Admin Mota',
    email: 'admin@motasbarbearia.com',
    phone: '(11) 99999-9999',
    role: UserRole.admin,
    createdAt: DateTime(2020, 1, 1),
  );

  // ── Profile Selection Users (for demo login) ───────────────────────────────
  static UserModel get demoClient => clients.first;
  static UserModel get demoBarber => barberUsers.first;

  // ── Appointments ───────────────────────────────────────────────────────────
  static List<AppointmentModel> get appointments {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return [
      // ── Today's appointments ──────────────────────────────────────────────
      AppointmentModel(
        id: 'apt_001',
        clientId: 'usr_c01',
        clientName: 'Gabriel Freitas',
        barberId: 'brb_01',
        barberName: 'Felipe Mota',
        serviceId: 'svc_04',
        serviceName: 'Corte & Barba',
        servicePrice: 90,
        serviceDurationMinutes: 75,
        scheduledAt: today.add(const Duration(hours: 9)),
        status: AppointmentStatus.confirmed,
        createdAt: today.subtract(const Duration(days: 2)),
      ),
      AppointmentModel(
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
        createdAt: today.subtract(const Duration(days: 1)),
      ),
      AppointmentModel(
        id: 'apt_003',
        clientId: 'usr_c03',
        clientName: 'Matheus Costa',
        barberId: 'brb_01',
        barberName: 'Felipe Mota',
        serviceId: 'svc_03',
        serviceName: 'Barba',
        servicePrice: 45,
        serviceDurationMinutes: 30,
        scheduledAt: today.add(const Duration(hours: 11)),
        status: AppointmentStatus.scheduled,
        createdAt: today.subtract(const Duration(days: 3)),
      ),
      AppointmentModel(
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
        createdAt: today.subtract(const Duration(days: 1)),
      ),
      AppointmentModel(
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
        createdAt: today.subtract(const Duration(hours: 5)),
      ),
      // ── Tomorrow ──────────────────────────────────────────────────────────
      AppointmentModel(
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
        createdAt: today.subtract(const Duration(days: 1)),
      ),
      AppointmentModel(
        id: 'apt_007',
        clientId: 'usr_c02',
        clientName: 'Rodrigo Alves',
        barberId: 'brb_02',
        barberName: 'Carlos Eduardo',
        serviceId: 'svc_04',
        serviceName: 'Corte & Barba',
        servicePrice: 90,
        serviceDurationMinutes: 75,
        scheduledAt: today.add(const Duration(days: 1, hours: 14)),
        status: AppointmentStatus.scheduled,
        createdAt: today,
      ),
      // ── This week ─────────────────────────────────────────────────────────
      AppointmentModel(
        id: 'apt_008',
        clientId: 'usr_c03',
        clientName: 'Matheus Costa',
        barberId: 'brb_01',
        barberName: 'Felipe Mota',
        serviceId: 'svc_04',
        serviceName: 'Corte & Barba',
        servicePrice: 90,
        serviceDurationMinutes: 75,
        scheduledAt: today.add(const Duration(days: 3, hours: 9)),
        status: AppointmentStatus.scheduled,
        createdAt: today.subtract(const Duration(days: 1)),
      ),
      AppointmentModel(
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
        createdAt: today.subtract(const Duration(days: 2)),
      ),
      // ── Past appointments (history) ────────────────────────────────────────
      AppointmentModel(
        id: 'apt_010',
        clientId: 'usr_c01',
        clientName: 'Gabriel Freitas',
        barberId: 'brb_01',
        barberName: 'Felipe Mota',
        serviceId: 'svc_04',
        serviceName: 'Corte & Barba',
        servicePrice: 90,
        serviceDurationMinutes: 75,
        scheduledAt: today.subtract(const Duration(days: 7, hours: -10)),
        status: AppointmentStatus.completed,
        createdAt: today.subtract(const Duration(days: 10)),
      ),
      AppointmentModel(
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
      AppointmentModel(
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
      AppointmentModel(
        id: 'apt_013',
        clientId: 'usr_c02',
        clientName: 'Rodrigo Alves',
        barberId: 'brb_01',
        barberName: 'Felipe Mota',
        serviceId: 'svc_04',
        serviceName: 'Corte & Barba',
        servicePrice: 90,
        serviceDurationMinutes: 75,
        scheduledAt: today.subtract(const Duration(days: 5, hours: -9)),
        status: AppointmentStatus.completed,
        createdAt: today.subtract(const Duration(days: 7)),
      ),
      AppointmentModel(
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

  // ── Reviews ────────────────────────────────────────────────────────────────
  static final List<ReviewModel> reviews = [
    ReviewModel(
      id: 'rev_01',
      appointmentId: 'apt_010',
      clientId: 'usr_c01',
      clientName: 'Gabriel Freitas',
      barberId: 'brb_01',
      rating: 5.0,
      comment:
          'Melhor barbearia da cidade! Felipe é incrível, acabamento impecável.',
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

  // ── Notifications ──────────────────────────────────────────────────────────
  static List<NotificationModel> get notifications {
    final now = DateTime.now();
    return [
      NotificationModel(
        id: 'ntf_01',
        userId: 'usr_c01',
        title: 'Agendamento confirmado!',
        body: 'Seu Corte & Barba com Felipe Mota foi confirmado para hoje às 09h.',
        type: NotificationType.appointmentConfirmed,
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 2)),
        actionRoute: '/client/appointments',
      ),
      NotificationModel(
        id: 'ntf_02',
        userId: 'usr_c01',
        title: 'Lembrete de agendamento',
        body: 'Seu horário amanhã às 10h com Felipe Mota está chegando.',
        type: NotificationType.appointmentReminder,
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 5)),
        actionRoute: '/client/appointments',
      ),
      NotificationModel(
        id: 'ntf_03',
        userId: 'usr_c01',
        title: 'Promoção especial! 🔥',
        body: 'Combo Corte & Barba + Sobrancelha por apenas R\$99. Oferta válida hoje!',
        type: NotificationType.promotion,
        isRead: true,
        createdAt: now.subtract(const Duration(days: 1)),
        actionRoute: '/client/book',
      ),
      NotificationModel(
        id: 'ntf_04',
        userId: 'usr_c01',
        title: 'Avalie seu atendimento',
        body: 'Como foi seu corte com Felipe Mota semana passada?',
        type: NotificationType.system,
        isRead: true,
        createdAt: now.subtract(const Duration(days: 7)),
      ),
    ];
  }

  // ── Promotions ─────────────────────────────────────────────────────────────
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
      'title': 'Hidratação Grátis',
      'subtitle': 'Ganhe hidratação na 5ª visita',
      'originalPrice': 40.0,
      'promoPrice': 0.0,
      'validUntil': 'Acúmulo',
      'tag': 'FIDELIDADE',
    },
  ];

  // ── Monthly Revenue (mock for admin charts) ────────────────────────────────
  static const List<Map<String, dynamic>> monthlyRevenue = [
    {'month': 'Nov', 'value': 8200.0},
    {'month': 'Dez', 'value': 11400.0},
    {'month': 'Jan', 'value': 9800.0},
    {'month': 'Fev', 'value': 10500.0},
    {'month': 'Mar', 'value': 12200.0},
    {'month': 'Abr', 'value': 9600.0},
  ];

  // ── Available time slots ───────────────────────────────────────────────────
  static const List<String> availableSlots = [
    '08:00', '08:30', '09:00', '09:30', '10:00', '10:30',
    '11:00', '11:30', '13:00', '13:30', '14:00', '14:30',
    '15:00', '15:30', '16:00', '16:30', '17:00', '17:30',
    '18:00', '18:30',
  ];

  static const List<String> bookedSlots = [
    '09:00', '10:00', '11:00', '14:00',
  ];
}
