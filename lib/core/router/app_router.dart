import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/user_model.dart';
import '../../domain/providers/auth_provider.dart';
import '../../features/admin/screens/admin_barbers_screen.dart';
import '../../features/admin/screens/admin_dashboard_screen.dart';
import '../../features/admin/screens/admin_reports_screen.dart';
import '../../features/admin/screens/admin_services_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/profile_selection_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/client/screens/booking_confirmation_screen.dart';
import '../../features/client/screens/booking_screen.dart';
import '../../features/client/screens/client_appointments_screen.dart';
import '../../features/client/screens/client_home_screen.dart';
import '../../features/client/screens/client_profile_screen.dart';
import '../../features/professional/screens/barber_home_screen.dart';
import '../../features/professional/screens/barber_profile_screen.dart';
import '../../features/professional/screens/barber_schedule_screen.dart';
import '../../shared/widgets/app_shell.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const selectProfile = '/select-profile';

  // Client
  static const clientHome = '/client/home';
  static const clientBook = '/client/book';
  static const clientAppointments = '/client/appointments';
  static const clientProfile = '/client/profile';

  // Barber
  static const barberHome = '/barber/home';
  static const barberSchedule = '/barber/schedule';
  static const barberProfile = '/barber/profile';

  // Admin
  static const adminDashboard = '/admin/dashboard';
  static const adminBarbers = '/admin/barbers';
  static const adminServices = '/admin/services';
  static const adminReports = '/admin/reports';
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final user = authState.valueOrNull;
      final loc = state.matchedLocation;

      final isOnAuth = loc == AppRoutes.splash ||
          loc == AppRoutes.login ||
          loc == AppRoutes.selectProfile;

      if (user != null && isOnAuth) {
        return switch (user.role) {
          UserRole.client => AppRoutes.clientHome,
          UserRole.barber => AppRoutes.barberHome,
          UserRole.admin => AppRoutes.adminDashboard,
        };
      }
      return null;
    },
    routes: [
      // Auth
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectProfile,
        builder: (_, __) => const ProfileSelectionScreen(),
      ),

      // ── Client shell ───────────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) =>
            AppShell(shell: shell, role: UserRole.client),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.clientHome,
                builder: (_, __) => const ClientHomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.clientBook,
              builder: (_, __) => const BookingScreen(),
              routes: [
                GoRoute(
                  path: 'confirm',
                  builder: (_, state) => BookingConfirmationScreen(
                    bookingData:
                        (state.extra as Map<String, dynamic>?) ?? {},
                  ),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.clientAppointments,
                builder: (_, __) => const ClientAppointmentsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.clientProfile,
                builder: (_, __) => const ClientProfileScreen()),
          ]),
        ],
      ),

      // ── Barber shell ───────────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) =>
            AppShell(shell: shell, role: UserRole.barber),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.barberHome,
                builder: (_, __) => const BarberHomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.barberSchedule,
                builder: (_, __) => const BarberScheduleScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.barberProfile,
                builder: (_, __) => const BarberProfileScreen()),
          ]),
        ],
      ),

      // ── Admin shell ────────────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) =>
            AppShell(shell: shell, role: UserRole.admin),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.adminDashboard,
                builder: (_, __) => const AdminDashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.adminBarbers,
                builder: (_, __) => const AdminBarbersScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.adminServices,
                builder: (_, __) => const AdminServicesScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.adminReports,
                builder: (_, __) => const AdminReportsScreen()),
          ]),
        ],
      ),
    ],
  );
});
