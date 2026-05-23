import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/artists/presentation/pages/artist_list_page.dart';
import '../../features/artists/presentation/pages/artist_detail_page.dart';
import '../../features/photographers/presentation/pages/photographer_list_page.dart';
import '../../features/photographers/presentation/pages/photographer_detail_page.dart';
import '../../features/booking/presentation/pages/select_slot_page.dart';
import '../../features/booking/presentation/pages/booking_confirm_page.dart';
import '../../features/booking/presentation/pages/booking_success_page.dart';
import '../../features/booking/presentation/pages/my_bookings_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../config/splash_config.dart';
import '../constants/app_constants.dart';
import 'routes.dart';

class AppRouter {
  final FlutterSecureStorage _storage;

  AppRouter(this._storage);

  late final GoRouter router = GoRouter(
    initialLocation: kSkipFlutterSplash ? Routes.login : Routes.splash,
    redirect: _authGuard,
    routes: [
      GoRoute(
        path: Routes.splash,
        name: Routes.splash,
        builder: (_, __) => const SplashPage(),
      ),
      GoRoute(
        path: Routes.login,
        name: Routes.login,
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.register,
        name: Routes.register,
        builder: (_, __) => const RegisterPage(),
      ),
      GoRoute(
        path: Routes.home,
        name: Routes.home,
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: Routes.artists,
        name: Routes.artists,
        builder: (_, __) => const ArtistListPage(),
        routes: [
          GoRoute(
            path: ':id',
            name: Routes.artistDetail,
            builder: (_, state) =>
                ArtistDetailPage(artistId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: Routes.photographers,
        name: Routes.photographers,
        builder: (_, __) => const PhotographerListPage(),
        routes: [
          GoRoute(
            path: ':id',
            name: Routes.photographerDetail,
            builder: (_, state) => PhotographerDetailPage(
              photographerId: state.pathParameters['id']!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: Routes.selectSlot,
        name: Routes.selectSlot,
        builder: (_, state) {
          final extra = state.extra as Map<String, String>;
          return SelectSlotPage(
            providerId: extra['providerId']!,
            providerType: extra['providerType']!,
          );
        },
      ),
      GoRoute(
        path: Routes.bookingConfirm,
        name: Routes.bookingConfirm,
        builder: (_, state) =>
            BookingConfirmPage(booking: state.extra as Map<String, dynamic>),
      ),
      GoRoute(
        path: Routes.bookingSuccess,
        name: Routes.bookingSuccess,
        builder: (_, __) => const BookingSuccessPage(),
      ),
      GoRoute(
        path: Routes.myBookings,
        name: Routes.myBookings,
        builder: (_, __) => const MyBookingsPage(),
      ),
      GoRoute(
        path: Routes.profile,
        name: Routes.profile,
        builder: (_, __) => const ProfilePage(),
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.uri}')),
    ),
  );

  Future<String?> _authGuard(BuildContext context, GoRouterState state) async {
    final location = state.matchedLocation;

    // Splash handles its own navigation to login/home.
    if (location == Routes.splash) return null;

    final isOnAuthPage =
        location == Routes.login || location == Routes.register;

    try {
      final token = await _storage.read(key: AppConstants.tokenKey);
      final isAuthenticated = token != null && token.isNotEmpty;

      if (!isAuthenticated && !isOnAuthPage) return Routes.login;
      if (isAuthenticated && isOnAuthPage) return Routes.home;
      return null;
    } catch (_) {
      if (!isOnAuthPage) return Routes.login;
      return null;
    }
  }
}
