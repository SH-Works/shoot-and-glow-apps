import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'core/config/app_config.dart';
import 'core/network/network_info.dart';
import 'core/network/token_interceptor.dart';
import 'core/router/app_router.dart';

// Auth
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Artists
import 'features/artists/data/datasources/artist_remote_datasource.dart';
import 'features/artists/data/repositories/artist_repository_impl.dart';
import 'features/artists/domain/repositories/artist_repository.dart';
import 'features/artists/domain/usecases/get_artist_by_id_usecase.dart';
import 'features/artists/domain/usecases/get_artists_usecase.dart';
import 'features/artists/domain/usecases/get_featured_artists_usecase.dart';
import 'features/artists/domain/usecases/search_artists_usecase.dart';
import 'features/artists/presentation/cubit/artist_detail_cubit.dart';
import 'features/artists/presentation/cubit/artist_list_cubit.dart';

// Photographers
import 'features/photographers/data/datasources/photographer_remote_datasource.dart';
import 'features/photographers/data/repositories/photographer_repository_impl.dart';
import 'features/photographers/domain/repositories/photographer_repository.dart';
import 'features/photographers/domain/usecases/get_featured_photographers_usecase.dart';
import 'features/photographers/domain/usecases/get_photographer_by_id_usecase.dart';
import 'features/photographers/domain/usecases/get_photographers_usecase.dart';
import 'features/photographers/presentation/cubit/photographer_detail_cubit.dart';
import 'features/photographers/presentation/cubit/photographer_list_cubit.dart';

// Booking
import 'features/booking/data/datasources/booking_remote_datasource.dart';
import 'features/booking/data/repositories/booking_repository_impl.dart';
import 'features/booking/domain/repositories/booking_repository.dart';
import 'features/booking/domain/usecases/cancel_booking_usecase.dart';
import 'features/booking/domain/usecases/create_booking_usecase.dart';
import 'features/booking/domain/usecases/get_available_slots_usecase.dart';
import 'features/booking/domain/usecases/get_my_bookings_usecase.dart';
import 'features/booking/presentation/cubit/booking_cubit.dart';

// Profile
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/update_profile_usecase.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';

// Reviews
import 'features/reviews/data/datasources/review_remote_datasource.dart';
import 'features/reviews/data/repositories/review_repository_impl.dart';
import 'features/reviews/domain/repositories/review_repository.dart';
import 'features/reviews/domain/usecases/create_review_usecase.dart';
import 'features/reviews/domain/usecases/get_reviews_usecase.dart';
import 'features/reviews/presentation/cubit/review_cubit.dart';

// Home
import 'features/home/presentation/cubit/home_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Hot restart re-runs main(); clear prior registrations to avoid crashes.
  if (sl.isRegistered<FlutterSecureStorage>()) {
    await sl.reset(dispose: true);
  }

  // ─── External ──────────────────────────────────────────────────────────────
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  sl.registerSingleton<FlutterSecureStorage>(secureStorage);

  // ─── Core ──────────────────────────────────────────────────────────────────
  sl.registerSingleton<NetworkInfo>(NetworkInfoImpl());
  sl.registerSingleton<TokenInterceptor>(TokenInterceptor(sl()));

  sl.registerSingleton<Dio>(_buildDio());

  sl.registerSingleton<AppRouter>(AppRouter(sl()));

  // ─── Auth ──────────────────────────────────────────────────────────────────
  sl.registerSingleton<AuthRemoteDataSource>(AuthRemoteDataSourceImpl(sl()));
  sl.registerSingleton<AuthLocalDataSource>(AuthLocalDataSourceImpl(sl()));
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(sl(), sl()));

  sl.registerFactory(() => LoginUseCase(sl()));
  sl.registerFactory(() => RegisterUseCase(sl()));
  sl.registerFactory(() => LogoutUseCase(sl()));
  sl.registerFactory(() => GetCurrentUserUseCase(sl()));

  sl.registerFactory(() => AuthBloc(sl(), sl(), sl(), sl()));

  // ─── Artists ───────────────────────────────────────────────────────────────
  sl.registerSingleton<ArtistRemoteDataSource>(ArtistRemoteDataSourceImpl(sl()));
  sl.registerSingleton<ArtistRepository>(ArtistRepositoryImpl(sl()));

  sl.registerFactory(() => GetArtistsUseCase(sl()));
  sl.registerFactory(() => GetArtistByIdUseCase(sl()));
  sl.registerFactory(() => GetFeaturedArtistsUseCase(sl()));
  sl.registerFactory(() => SearchArtistsUseCase(sl()));

  sl.registerFactory(() => ArtistListCubit(sl(), sl()));
  sl.registerFactory(() => ArtistDetailCubit(sl()));

  // ─── Photographers ─────────────────────────────────────────────────────────
  sl.registerSingleton<PhotographerRemoteDataSource>(
      PhotographerRemoteDataSourceImpl(sl()));
  sl.registerSingleton<PhotographerRepository>(PhotographerRepositoryImpl(sl()));

  sl.registerFactory(() => GetPhotographersUseCase(sl()));
  sl.registerFactory(() => GetPhotographerByIdUseCase(sl()));
  sl.registerFactory(() => GetFeaturedPhotographersUseCase(sl()));

  sl.registerFactory(() => PhotographerListCubit(sl()));
  sl.registerFactory(() => PhotographerDetailCubit(sl()));

  // ─── Booking ───────────────────────────────────────────────────────────────
  sl.registerSingleton<BookingRemoteDataSource>(BookingRemoteDataSourceImpl(sl()));
  sl.registerSingleton<BookingRepository>(BookingRepositoryImpl(sl()));

  sl.registerFactory(() => GetAvailableSlotsUseCase(sl()));
  sl.registerFactory(() => CreateBookingUseCase(sl()));
  sl.registerFactory(() => GetMyBookingsUseCase(sl()));
  sl.registerFactory(() => CancelBookingUseCase(sl()));

  sl.registerFactory(
      () => BookingCubit(sl(), sl(), sl(), sl()));

  // ─── Profile ───────────────────────────────────────────────────────────────
  sl.registerSingleton<ProfileRemoteDataSource>(ProfileRemoteDataSourceImpl(sl()));
  sl.registerSingleton<ProfileRepository>(ProfileRepositoryImpl(sl()));

  sl.registerFactory(() => GetProfileUseCase(sl()));
  sl.registerFactory(() => UpdateProfileUseCase(sl()));

  sl.registerFactory(() => ProfileCubit(sl(), sl()));

  // ─── Reviews ───────────────────────────────────────────────────────────────
  sl.registerSingleton<ReviewRemoteDataSource>(ReviewRemoteDataSourceImpl(sl()));
  sl.registerSingleton<ReviewRepository>(ReviewRepositoryImpl(sl()));

  sl.registerFactory(() => GetReviewsUseCase(sl()));
  sl.registerFactory(() => CreateReviewUseCase(sl()));

  sl.registerFactory(() => ReviewCubit(sl(), sl()));

  // ─── Home ──────────────────────────────────────────────────────────────────
  sl.registerFactory(() => HomeCubit(sl(), sl()));
}

Dio _buildDio() {
  final config = AppConfig.instance;
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: Duration(milliseconds: config.connectTimeoutMs),
      receiveTimeout: Duration(milliseconds: config.receiveTimeoutMs),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(sl<TokenInterceptor>());

  if (config.enableLogging) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
      ),
    );
  }

  return dio;
}
