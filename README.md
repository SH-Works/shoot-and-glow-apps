# ShootAndGlow

A Flutter mobile application for booking **makeup artists** and **photographers**. Built with Clean Architecture, BLoC/Cubit state management, and a REST API backend.

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Project Structure](#2-project-structure)
3. [Layer Responsibilities](#3-layer-responsibilities)
   - [Domain Layer](#31-domain-layer)
   - [Data Layer](#32-data-layer)
   - [Presentation Layer](#33-presentation-layer)
4. [Core Module](#4-core-module)
5. [Features](#5-features)
6. [State Management — BLoC / Cubit](#6-state-management--bloc--cubit)
7. [Dependency Injection — GetIt](#7-dependency-injection--getit)
8. [Navigation — GoRouter](#8-navigation--gorouter)
9. [Network Layer](#9-network-layer)
10. [Error Handling](#10-error-handling)
11. [Theming](#11-theming)
12. [Key Packages](#12-key-packages)
13. [Getting Started](#13-getting-started)
14. [Flavors & Environments](#14-flavors--environments)
    - [Overview](#141-overview)
    - [AppFlavor & AppConfig](#142-appflavor--appconfig)
    - [Entry Points](#143-entry-points)
    - [What Changes per Environment](#144-what-changes-per-environment)
    - [Running with a Flavor](#145-running-with-a-flavor)
    - [Building for Release](#146-building-for-release)
    - [Android Setup](#147-android-setup)
    - [iOS Setup](#148-ios-setup)
    - [VS Code Integration](#149-vs-code-integration)
    - [App Icons](#1410-app-icons)
    - [Adding a New Config Value](#1411-adding-a-new-config-value)
15. [Adding a New Feature — Step-by-Step](#15-adding-a-new-feature--step-by-step)

---

## 1. Architecture Overview

ShootAndGlow follows **Clean Architecture** as described by Robert C. Martin ("Uncle Bob"), adapted to Flutter conventions. The codebase is organized into **three concentric layers**, where the dependency rule states:

> **Inner layers must never depend on outer layers.**

```
┌──────────────────────────────────────────────────────────┐
│                  Presentation Layer                      │
│         (Pages · Widgets · BLoC · Cubit)                 │
│                                                          │
│  ┌───────────────────────────────────────────────────┐   │
│  │                  Domain Layer                     │   │
│  │       (Entities · Use Cases · Repo Interfaces)   │   │
│  │                                                   │   │
│  │  ┌──────────────────────────────────────────┐    │   │
│  │  │              Data Layer                  │    │   │
│  │  │  (Models · DataSources · Repo Impls)    │    │   │
│  │  └──────────────────────────────────────────┘    │   │
│  └───────────────────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────┘
```

### Why Clean Architecture?

| Benefit | How it manifests in this project |
|---|---|
| **Testability** | Domain use cases have zero Flutter dependencies — pure Dart, easily unit-tested |
| **Maintainability** | Each feature is self-contained in its own folder |
| **Scalability** | Adding a new feature follows a consistent, repeatable pattern |
| **Backend independence** | Swapping from REST to GraphQL only touches the Data layer |
| **UI independence** | Business rules in Use Cases survive any widget tree refactor |

---

## 2. Project Structure

```
lib/
├── core/                          # Shared infrastructure
│   ├── config/
│   │   ├── app_flavor.dart        # AppFlavor enum (dev | staging | prod)
│   │   └── app_config.dart        # AppConfig singleton — env-specific values
│   ├── constants/
│   │   ├── api_constants.dart     # API endpoint paths (reads base URL from AppConfig)
│   │   └── app_constants.dart     # App-wide config values
│   ├── errors/
│   │   ├── failures.dart          # Failure sealed classes (domain-level)
│   │   └── exceptions.dart        # Exception types (data-level)
│   ├── network/
│   │   ├── dio_client.dart        # Dio factory (GetIt module)
│   │   ├── token_interceptor.dart # Auth token attach + refresh
│   │   ├── network_info.dart      # Connectivity abstraction
│   │   └── api_response.dart      # Generic response envelope
│   ├── router/
│   │   ├── app_router.dart        # GoRouter + auth guard
│   │   └── routes.dart            # Route path constants
│   ├── theme/
│   │   ├── app_theme.dart         # Material 3 ThemeData
│   │   ├── app_colors.dart        # Brand color palette
│   │   └── app_text_styles.dart   # Typography constants
│   ├── usecases/
│   │   └── usecase.dart           # Base UseCase<Output, Params>
│   └── utils/
│       ├── date_formatter.dart    # Date / currency formatting
│       ├── validators.dart        # Form field validators
│       └── extensions.dart        # BuildContext / String extensions
│
├── features/
│   ├── auth/                      # Login, Register, Logout
│   ├── home/                      # Home screen (featured content)
│   ├── artists/                   # Makeup artist browse & detail
│   ├── photographers/             # Photographer browse & detail
│   ├── booking/                   # Full booking flow
│   ├── profile/                   # User profile view & edit
│   └── reviews/                   # Provider reviews
│
├── app.dart                       # Shared ShootAndGlowApp widget
├── injection_container.dart       # GetIt manual DI registration
├── main.dart                      # Default entry point (runs dev flavor)
├── main_dev.dart                  # Development entry point
├── main_staging.dart              # Staging entry point
└── main_prod.dart                 # Production entry point
```

Each feature mirrors the same internal structure:

```
features/<name>/
├── data/
│   ├── datasources/
│   │   └── <name>_remote_datasource.dart
│   ├── models/
│   │   └── <name>_model.dart
│   └── repositories/
│       └── <name>_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── <name>.dart
│   ├── repositories/
│   │   └── <name>_repository.dart     ← abstract interface
│   └── usecases/
│       ├── get_<name>_usecase.dart
│       └── ...
└── presentation/
    ├── bloc/         or   cubit/
    │   ├── <name>_bloc.dart
    │   ├── <name>_event.dart
    │   └── <name>_state.dart
    ├── pages/
    │   └── <name>_page.dart
    └── widgets/
        └── <name>_card.dart
```

---

## 3. Layer Responsibilities

### 3.1 Domain Layer

The **innermost layer**. Contains only pure Dart — no Flutter, no Dio, no third-party packages (except `equatable` and `dartz`).

#### Entities

Plain Dart classes that represent the core business objects. They have **no JSON parsing logic** — that lives in the Data layer.

```dart
// lib/features/artists/domain/entities/artist.dart
class Artist extends Equatable {
  final String id;
  final String name;
  final List<String> specialties;
  final double rating;
  final double priceFrom;
  // ...
}
```

#### Repository Interfaces

Abstract contracts that define **what** the application can do with data, without caring **how** it is done.

```dart
// lib/features/artists/domain/repositories/artist_repository.dart
abstract class ArtistRepository {
  Future<Either<Failure, List<Artist>>> getArtists({ int page, String? city });
  Future<Either<Failure, Artist>> getArtistById(String id);
  Future<Either<Failure, List<Artist>>> getFeaturedArtists();
  Future<Either<Failure, List<Artist>>> searchArtists(String query);
}
```

The return type `Either<Failure, T>` (from the `dartz` package) means the function either returns a `Failure` on the left, or the expected data on the right. This eliminates exception-based control flow from the domain upward.

#### Use Cases

Each use case encapsulates **one single business operation**. It receives a Params object, calls the repository interface, and returns an `Either`.

```dart
// lib/features/artists/domain/usecases/get_artists_usecase.dart
class GetArtistsUseCase implements UseCase<List<Artist>, GetArtistsParams> {
  final ArtistRepository _repository;
  GetArtistsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Artist>>> call(GetArtistsParams params) {
    return _repository.getArtists(page: params.page, city: params.city);
  }
}
```

The base contract from `core/usecases/usecase.dart`:

```dart
abstract class UseCase<Output, Params> {
  Future<Either<Failure, Output>> call(Params params);
}

class NoParams extends Equatable {
  const NoParams();
  @override
  List<Object?> get props => [];
}
```

Use `NoParams` for use cases that take no arguments (e.g., `GetMyBookingsUseCase`).

---

### 3.2 Data Layer

Implements the domain interfaces. Knows about HTTP, JSON, and local storage. The Domain layer never imports from here.

#### Models

Extend the domain Entity and add serialization:

```dart
// lib/features/artists/data/models/artist_model.dart
class ArtistModel extends Artist {
  const ArtistModel({ required super.id, required super.name, ... });

  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    return ArtistModel(
      id: json['id'] as String,
      name: json['name'] as String,
      rating: (json['rating'] as num).toDouble(),
      // ...
    );
  }
}
```

Because `ArtistModel` extends `Artist`, it can be passed anywhere an `Artist` is expected.

#### Remote DataSources

Contain the actual Dio HTTP calls. They throw typed exceptions (`ServerException`, `NetworkException`, `UnauthorizedException`) — never Failures. The repository translates exceptions into Failures.

```dart
// lib/features/artists/data/datasources/artist_remote_datasource.dart
class ArtistRemoteDataSourceImpl implements ArtistRemoteDataSource {
  final Dio _dio;

  @override
  Future<List<ArtistModel>> getArtists({ int page = 1, ... }) async {
    try {
      final response = await _dio.get('/artists', queryParameters: { 'page': page });
      return (response.data['data'] as List)
          .map((e) => ArtistModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      _handleError(e);   // throws ServerException / NetworkException
    }
  }

  Never _handleError(DioException e) {
    if (e.type == DioExceptionType.connectionError) throw const NetworkException();
    if (e.response?.statusCode == 401) throw const UnauthorizedException();
    throw ServerException(message: e.response?.data?['message'] ?? 'Server error');
  }
}
```

Note `Never` as the return type of `_handleError` — this tells Dart the function always throws, so no dead-code warnings occur in callers.

#### Repository Implementations

Bridge between DataSources and the domain interface. Catch data-layer exceptions and map them to domain-level `Failure` types:

```dart
// lib/features/artists/data/repositories/artist_repository_impl.dart
@Singleton(as: ArtistRepository)
class ArtistRepositoryImpl implements ArtistRepository {
  final ArtistRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<Artist>>> getArtists({ ... }) async {
    try {
      final artists = await _remote.getArtists(...);
      return Right(artists);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on UnauthorizedException {
      return const Left(UnauthorizedFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
```

---

### 3.3 Presentation Layer

Contains Flutter widgets, pages, and state management (BLoC/Cubit). It calls use cases and reacts to state changes. It **must never** call a DataSource or Repository directly.

```
Presentation  →  UseCase  →  Repository (interface)  →  RepositoryImpl  →  DataSource
```

---

## 4. Core Module

### `core/errors/`

Two separate files keep concerns separate:

| File | Used by | Contains |
|---|---|---|
| `exceptions.dart` | Data layer only | `ServerException`, `NetworkException`, `CacheException`, `UnauthorizedException` |
| `failures.dart` | Domain + Presentation | `ServerFailure`, `NetworkFailure`, `CacheFailure`, `UnauthorizedFailure`, `ValidationFailure` |

```dart
// failures.dart
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure { const ServerFailure(super.message); }
class NetworkFailure extends Failure { const NetworkFailure([super.message = 'No internet connection.']); }
class UnauthorizedFailure extends Failure { ... }
```

### `core/usecases/usecase.dart`

```dart
abstract class UseCase<Output, Params> {
  Future<Either<Failure, Output>> call(Params params);
}
```

- `Output` — the success type (e.g., `Artist`, `List<Booking>`, `void`)
- `Params` — an `Equatable` value object holding the inputs
- `NoParams` — used when a use case needs no inputs

### `core/network/`

| File | Responsibility |
|---|---|
| `token_interceptor.dart` | Attaches `Authorization: Bearer <token>` to every request. On 401, attempts a token refresh, saves the new token, and retries the original request. On refresh failure, clears all tokens. |
| `network_info.dart` | Abstract connectivity check — swap in `connectivity_plus` for production |
| `api_response.dart` | Envelope type matching `{ success, message, data, meta }` from the API |

### `core/router/`

GoRouter is configured in `AppRouter`. An async `redirect` function (`_authGuard`) reads the stored token from `FlutterSecureStorage` on every navigation event:

- No token → redirect to `/login`
- Has token + going to `/login` or `/register` → redirect to `/`

```dart
Future<String?> _authGuard(BuildContext context, GoRouterState state) async {
  final token = await _storage.read(key: AppConstants.tokenKey);
  final isAuthenticated = token != null;
  final isOnAuthPage = state.matchedLocation == Routes.login || ...;

  if (!isAuthenticated && !isOnAuthPage) return Routes.login;
  if (isAuthenticated && isOnAuthPage) return Routes.home;
  return null; // no redirect needed
}
```

---

## 5. Features

### Auth

Handles user authentication. Uses a full **BLoC** (not Cubit) because the events are numerous and distinct.

| Event | Trigger | Resulting State |
|---|---|---|
| `AuthCheckRequested` | App startup / splash | `AuthAuthenticated` or `AuthUnauthenticated` |
| `AuthLoginRequested` | Login button tap | `AuthLoading` → `AuthAuthenticated` or `AuthError` |
| `AuthRegisterRequested` | Register button tap | `AuthLoading` → `AuthAuthenticated` or `AuthError` |
| `AuthLogoutRequested` | Logout menu tap | `AuthUnauthenticated` |

Tokens are stored in `FlutterSecureStorage` (hardware-backed on Android/iOS).

---

### Home

Aggregates featured artists and photographers in a single `HomeCubit.loadHome()` call. Displays a hero search bar, horizontal artist carousel, and horizontal photographer carousel.

---

### Artists

| Component | File |
|---|---|
| Entity | `domain/entities/artist.dart` — `Artist` + `Portfolio` |
| Use Cases | `GetArtistsUseCase`, `GetArtistByIdUseCase`, `GetFeaturedArtistsUseCase`, `SearchArtistsUseCase` |
| List Cubit | `ArtistListCubit` — load + search |
| Detail Cubit | `ArtistDetailCubit` — load single artist |
| Pages | `ArtistListPage` (searchable list) + `ArtistDetailPage` (profile + portfolio + Book Now) |

---

### Photographers

Mirrors the artists feature with these differences:

| Artist | Photographer |
|---|---|
| `specialties: List<String>` | `genres: List<String>` |
| No equipment | `equipment: List<String>` |
| Pink accent | Blue accent |

Both share the same booking entry point — the "Book Now" button pushes to `/booking/select-slot` with `{ providerId, providerType }` as route extras.

---

### Booking

The booking flow spans three pages:

```
ArtistDetailPage / PhotographerDetailPage
        ↓ "Book Now"
SelectSlotPage          ← date picker + time slot grid
        ↓ "Continue"
BookingConfirmPage      ← summary + optional notes
        ↓ "Confirm Booking"  (CreateBookingUseCase)
BookingSuccessPage      ← success + navigation options
```

`MyBookingsPage` lists all bookings with color-coded status badges:

| Status | Color |
|---|---|
| `pending` | Amber / Warning |
| `confirmed` | Green / Success |
| `cancelled` | Red / Error |
| `completed` | Grey |

The `BookingCubit` handles all four states with separate state classes per operation phase (`BookingSlotsLoaded`, `BookingCreating`, `BookingCreated`, `BookingListLoaded`).

---

### Profile

`ProfileCubit` exposes `loadProfile()` and `updateProfile(UserProfile)`. The repository uses `UserProfileModel.toJson()` to serialize only mutable fields (name, phone, bio, city) — `id` and `email` are never sent in update requests.

---

### Reviews

`ReviewCubit` exposes `loadReviews(providerId)` and `createReview(providerId, rating, comment)`. After a review is successfully submitted, `loadReviews` is called automatically to refresh the list.

---

## 6. State Management — BLoC / Cubit

The project uses both `Bloc` and `Cubit` from the `flutter_bloc` package.

### When to use Cubit vs Bloc

| Use Cubit when... | Use Bloc when... |
|---|---|
| Operations map 1-to-1 with method calls | Many distinct named events are needed |
| State transitions are simple and linear | Complex event-to-state mappings required |
| No event → event transformations needed | Events need to be queued / debounced |

In this project:
- **AuthBloc** uses events (`AuthLoginRequested`, `AuthLogoutRequested`, etc.)
- All other features use **Cubit** with simple method calls (`loadArtists()`, `createBooking()`)

### State class pattern

Every feature follows the same state hierarchy:

```dart
abstract class ArtistListState extends Equatable { ... }

class ArtistListInitial extends ArtistListState { ... }
class ArtistListLoading extends ArtistListState { ... }
class ArtistListLoaded extends ArtistListState {
  final List<Artist> artists;
  ...
}
class ArtistListError extends ArtistListState {
  final String message;
  ...
}
```

States extend `Equatable` so `BlocBuilder` only rebuilds when state actually changes.

### Providing BLoCs / Cubits to pages

BLoCs are registered as **factories** in GetIt (a new instance per page):

```dart
// In a Page's build():
BlocProvider(
  create: (_) => sl<ArtistListCubit>()..loadArtists(),
  child: Scaffold( ... ),
)
```

Calling `..loadArtists()` in the `create` callback triggers the first data load immediately.

### Consuming state in widgets

```dart
BlocConsumer<AuthBloc, AuthState>(
  listener: (context, state) {
    // Side effects: navigation, snackbars
    if (state is AuthAuthenticated) context.go(Routes.home);
    if (state is AuthError) context.showSnackBar(state.message, isError: true);
  },
  builder: (context, state) {
    // UI rebuild
    if (state is AuthLoading) return CircularProgressIndicator();
    return LoginForm(...);
  },
)
```

Use `BlocListener` for side effects only, `BlocBuilder` for pure UI, `BlocConsumer` for both.

---

## 7. Dependency Injection — GetIt

All dependencies are registered in `lib/injection_container.dart` and accessed via the global `sl` (service locator) instance.

```dart
final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  sl.registerSingleton<FlutterSecureStorage>( FlutterSecureStorage(...) );

  // Core
  sl.registerSingleton<TokenInterceptor>( TokenInterceptor(sl()) );
  sl.registerSingleton<Dio>( _buildDio() );

  // Feature — Data
  sl.registerSingleton<ArtistRemoteDataSource>( ArtistRemoteDataSourceImpl(sl()) );
  sl.registerSingleton<ArtistRepository>( ArtistRepositoryImpl(sl()) );

  // Feature — Domain (Use Cases as factories)
  sl.registerFactory(() => GetArtistsUseCase(sl()));

  // Feature — Presentation (BLoCs / Cubits as factories)
  sl.registerFactory(() => ArtistListCubit(sl(), sl()));
}
```

### Registration lifetime rules

| Lifetime | `GetIt` method | Used for |
|---|---|---|
| **Singleton** | `registerSingleton` | `Dio`, DataSources, Repositories, Storage |
| **Factory** | `registerFactory` | Use Cases, BLoCs, Cubits |

BLoCs and Cubits are factories because each page needs its own fresh instance. Repositories are singletons because they are stateless bridges.

### Accessing registered objects

```dart
// In a page widget:
create: (_) => sl<ArtistListCubit>()

// In injection_container when building a dependency:
sl.registerFactory(() => ArtistListCubit(sl(), sl()))
//                                               ↑    ↑
//                        GetArtistsUseCase   SearchArtistsUseCase
```

`sl()` is shorthand for `sl.get<T>()` — GetIt infers the type from the constructor parameter.

---

## 8. Navigation — GoRouter

All routes are defined as constants in `core/router/routes.dart` and wired in `core/router/app_router.dart`.

### Route constants

```dart
class Routes {
  static const String home         = '/';
  static const String login        = '/login';
  static const String artists      = '/artists';
  static const String artistDetail = 'artist-detail';   // child route
  static const String selectSlot   = '/booking/select-slot';
  // ...
}
```

### Navigating between pages

```dart
// Push a new page (adds to stack)
context.push(Routes.artists);

// Push with path parameter
context.push('${Routes.artists}/${artist.id}');

// Push with extra object (for complex data)
context.push(Routes.selectSlot, extra: {
  'providerId': artist.id,
  'providerType': 'artist',
});

// Replace entire stack (used after login / logout)
context.go(Routes.home);
```

### Receiving extra data in a route

```dart
GoRoute(
  path: Routes.selectSlot,
  builder: (_, state) {
    final extra = state.extra as Map<String, String>;
    return SelectSlotPage(
      providerId: extra['providerId']!,
      providerType: extra['providerType']!,
    );
  },
),
```

---

## 9. Network Layer

### Request / Response flow

```
Widget calls Cubit method
  → Cubit calls UseCase
    → UseCase calls Repository (abstract)
      → RepositoryImpl calls RemoteDataSource
        → DataSource calls Dio
          → TokenInterceptor attaches Bearer token
            → HTTP request to REST API
          ← Response received
        ← DataSource parses JSON → Model
      ← RepositoryImpl catches exceptions → Either<Failure, Model>
    ← UseCase returns Either<Failure, Entity>
  ← Cubit emits new State
← Widget rebuilds via BlocBuilder
```

### Token refresh flow

```
Request made
  → 401 Unauthorized received
    → TokenInterceptor._tryRefreshToken()
      → POST /auth/refresh with refresh_token
      ← New access_token received
      → Save new token to FlutterSecureStorage
      → Retry original request with new token
    ← Success response
← Original caller receives data transparently
```

If refresh fails (e.g., refresh token expired), all tokens are deleted and the next navigation attempt will be caught by the auth guard and redirect to login.

### API response envelope

The API is expected to return:

```json
{
  "success": true,
  "message": "OK",
  "data": { ... },
  "meta": { "total": 100, "page": 1, "per_page": 20 }
}
```

---

## 10. Error Handling

The project uses a two-tier error system:

### Tier 1 — Exceptions (Data layer)

Thrown by DataSources, caught by Repository implementations:

```dart
class ServerException implements Exception {
  final String message;
  final int? statusCode;
}
class NetworkException implements Exception {}
class CacheException implements Exception {}
class UnauthorizedException implements Exception {}
```

### Tier 2 — Failures (Domain layer and above)

Returned inside `Left(...)` by Repositories, handled in Cubits/BLoCs:

```dart
abstract class Failure extends Equatable {
  final String message;
}
class ServerFailure extends Failure { ... }
class NetworkFailure extends Failure { ... }
class UnauthorizedFailure extends Failure { ... }
class ValidationFailure extends Failure { ... }
```

### Handling in Cubits

```dart
final result = await _getArtistsUseCase(GetArtistsParams());
result.fold(
  (failure) => emit(ArtistListError(failure.message)),  // Left
  (artists)  => emit(ArtistListLoaded(artists)),        // Right
);
```

### Displaying errors in UI

```dart
BlocConsumer<ArtistListCubit, ArtistListState>(
  listener: (context, state) {
    if (state is ArtistListError) {
      context.showSnackBar(state.message, isError: true);
    }
  },
  builder: (context, state) { ... },
)
```

---

## 11. Theming

Defined in `core/theme/` and applied once in `main.dart` via `MaterialApp.router(theme: AppTheme.light)`.

### Brand colors (`app_colors.dart`)

| Token | Hex | Usage |
|---|---|---|
| `primary` | `#E91E8C` | Buttons, active elements, artist accent |
| `primaryDark` | `#C2185B` | Gradient end, pressed states |
| `secondary` | `#1A237E` | Photographer accent |
| `success` | `#388E3C` | Confirmed booking status |
| `warning` | `#F57C00` | Pending booking status |
| `error` | `#D32F2F` | Cancelled status, error snackbars |

### Theme configuration highlights

- **Material 3** (`useMaterial3: true`)
- `ElevatedButton` — full-width by default (`minimumSize: Size(double.infinity, 52)`)
- `InputDecorationTheme` — rounded 12px corners, pink focus border
- `CardThemeData` — zero elevation, outlined with `cardBorder` color

---

## 12. Key Packages

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | ^9.1.1 | BLoC and Cubit state management |
| `equatable` | ^2.0.7 | Value equality for states and entities |
| `dio` | ^5.8.0 | HTTP client |
| `pretty_dio_logger` | ^1.4.0 | Readable network request/response logs |
| `get_it` | ^8.0.3 | Service locator for dependency injection |
| `injectable` | ^2.5.0 | Annotation-based DI code generation (optional) |
| `go_router` | ^15.1.2 | Declarative routing with guards |
| `dartz` | ^0.10.1 | Functional `Either` type for error handling |
| `freezed_annotation` | ^2.4.4 | Immutable model code generation |
| `json_annotation` | ^4.9.0 | JSON serialization annotations |
| `shared_preferences` | ^2.5.3 | Simple key-value storage |
| `flutter_secure_storage` | ^9.2.4 | Encrypted storage for JWT tokens |
| `cached_network_image` | ^3.4.1 | Cached image loading with placeholder |
| `shimmer` | ^3.0.0 | Loading skeleton placeholder animation |
| `intl` | ^0.20.2 | Date formatting and currency |
| `build_runner` | ^2.4.15 | Code generation runner (dev) |
| `freezed` | ^2.5.7 | Code generation for immutable models (dev) |
| `json_serializable` | ^6.9.5 | JSON serialization code generation (dev) |

---

## 13. Getting Started

### Prerequisites

- Flutter SDK `>=3.8.0`
- Dart SDK `>=3.8.0`
- Android Studio / Xcode for device emulation

### Install dependencies

```bash
flutter pub get
```

### Run the app (quick start — dev flavor)

```bash
flutter run
# or explicitly:
flutter run --flavor dev -t lib/main_dev.dart
```

### Run the analyzer

```bash
flutter analyze
# or via Makefile:
make analyze
```

### Build release APK (production)

```bash
flutter build apk --flavor prod -t lib/main_prod.dart --release
# or via Makefile:
make build-prod-apk
```

### Build iOS (production)

```bash
flutter build ipa --flavor prod -t lib/main_prod.dart --release
# or via Makefile:
make build-prod-ipa
```

See [§14 Flavors & Environments](#14-flavors--environments) for the full command reference for all three environments.

---

## 14. Flavors & Environments

### 14.1 Overview

The app supports three named environments, each with its own API URL, app name,
bundle/package identifier, and runtime behavior. Environments are implemented using
**Flutter flavors** — a mechanism that links a Dart entry point to a native
build variant on Android (product flavors) and iOS (Xcode schemes).

```
flutter run --flavor dev -t lib/main_dev.dart
                │                    │
                │                    └── Dart entry point
                │                        calls AppConfig.initialize(AppConfig.dev)
                │
                └── Flavor name
                    Android → selects productFlavor "dev"
                    iOS     → selects Xcode scheme "dev"
```

The two sides work independently but together:

| Side | Mechanism | Controls |
|---|---|---|
| **Dart** | `AppConfig` singleton | API URL, timeouts, logging, Sentry DSN |
| **Android** | `productFlavors` in `build.gradle.kts` | Package ID, app label, signing |
| **iOS** | Xcode Schemes + Build Configurations | Bundle ID, display name, provisioning |

---

### 14.2 AppFlavor & AppConfig

#### `lib/core/config/app_flavor.dart`

```dart
enum AppFlavor { dev, staging, prod }
```

#### `lib/core/config/app_config.dart`

`AppConfig` is a singleton initialized once before `runApp()`. All environment-specific
values live here — nothing is hardcoded anywhere else in the codebase.

```dart
class AppConfig {
  final AppFlavor flavor;
  final String    appName;
  final String    apiBaseUrl;
  final int       connectTimeoutMs;
  final int       receiveTimeoutMs;
  final bool      enableLogging;   // false in prod → no logs in release builds
  final String    sentryDsn;       // empty string = Sentry disabled

  // Convenience helpers
  bool get isDev     => flavor == AppFlavor.dev;
  bool get isStaging => flavor == AppFlavor.staging;
  bool get isProd    => flavor == AppFlavor.prod;

  // Pre-built configs — one per environment
  static AppConfig get dev     => AppConfig._( ... );
  static AppConfig get staging => AppConfig._( ... );
  static AppConfig get prod    => AppConfig._( ... );

  static void initialize(AppConfig config) { _instance = config; }
  static AppConfig get instance => _instance;
}
```

`api_constants.dart` reads the base URL from `AppConfig` instead of using a hardcoded string:

```dart
// lib/core/constants/api_constants.dart
static String get baseUrl => AppConfig.instance.apiBaseUrl;
```

`injection_container.dart` configures Dio from `AppConfig` — including
conditionally attaching the network logger:

```dart
// lib/injection_container.dart
Dio _buildDio() {
  final config = AppConfig.instance;
  final dio = Dio(BaseOptions(
    baseUrl: config.apiBaseUrl,
    connectTimeout: Duration(milliseconds: config.connectTimeoutMs),
    receiveTimeout: Duration(milliseconds: config.receiveTimeoutMs),
  ));

  dio.interceptors.add(sl<TokenInterceptor>());

  if (config.enableLogging) {           // only added in dev & staging
    dio.interceptors.add(PrettyDioLogger(...));
  }
  return dio;
}
```

`app.dart` reads `appName` and hides the debug banner in production:

```dart
// lib/app.dart
MaterialApp.router(
  title: AppConfig.instance.appName,
  debugShowCheckedModeBanner: !AppConfig.instance.isProd,
  ...
)
```

---

### 14.3 Entry Points

Each flavor has its own `main_*.dart` file. All three call `AppConfig.initialize()`
**before** `initDependencies()` so that every singleton built by GetIt already sees
the correct config.

```
lib/main.dart          → AppConfig.dev     (default, same as main_dev.dart)
lib/main_dev.dart      → AppConfig.dev
lib/main_staging.dart  → AppConfig.staging
lib/main_prod.dart     → AppConfig.prod
```

```dart
// lib/main_dev.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize(AppConfig.dev);   // ← must come first
  await initDependencies();
  runApp(const ShootAndGlowApp());
}
```

The order matters: `AppConfig.initialize()` → `initDependencies()` → `runApp()`.

---

### 14.4 What Changes per Environment

| Property | Dev | Staging | Prod |
|---|---|---|---|
| API base URL | `api-dev.shootandglow.com` | `api-staging.shootandglow.com` | `api.shootandglow.com` |
| App name | ShootAndGlow **Dev** | ShootAndGlow **Staging** | ShootAndGlow |
| Android package ID | `com.shootandglow.app.dev` | `com.shootandglow.app.staging` | `com.shootandglow.app` |
| iOS bundle ID | `com.shootandglow.app.dev` | `com.shootandglow.app.staging` | `com.shootandglow.app` |
| Connect timeout | 30 s | 20 s | 15 s |
| Network logging | On | On | **Off** |
| Debug banner | Shown | Shown | **Hidden** |
| Sentry DSN | Disabled | staging key | prod key |
| Parallel install | Yes | Yes | Yes |

All three can be installed simultaneously on the same device because each has a
distinct package / bundle ID.

---

### 14.5 Running with a Flavor

#### Command line

```bash
# Development
flutter run --flavor dev -t lib/main_dev.dart

# Staging
flutter run --flavor staging -t lib/main_staging.dart

# Production (release mode)
flutter run --flavor prod -t lib/main_prod.dart --release
```

#### Makefile shortcuts

```bash
make run-dev
make run-staging
make run-prod
```

---

### 14.6 Building for Release

#### Android

```bash
# APK
flutter build apk --flavor dev     -t lib/main_dev.dart     --debug
flutter build apk --flavor staging -t lib/main_staging.dart --release
flutter build apk --flavor prod    -t lib/main_prod.dart    --release

# App Bundle (Play Store)
flutter build appbundle --flavor prod -t lib/main_prod.dart --release
```

#### iOS

```bash
flutter build ipa --flavor prod -t lib/main_prod.dart --release
```

#### Makefile shortcuts

```bash
make build-dev-apk       # debug APK — for device testing
make build-staging-apk   # release APK — for internal distribution
make build-prod-apk      # release APK — for direct distribution
make build-prod-aab      # App Bundle — for Play Store
make build-prod-ipa      # iOS archive — for App Store
```

---

### 14.7 Android Setup

Configured in `android/app/build.gradle.kts`:

```kotlin
flavorDimensions += "environment"

productFlavors {
    create("dev") {
        dimension = "environment"
        applicationIdSuffix = ".dev"          // com.shootandglow.app.dev
        versionNameSuffix = "-dev"
        resValue("string", "app_name", "ShootAndGlow Dev")
    }
    create("staging") {
        dimension = "environment"
        applicationIdSuffix = ".staging"      // com.shootandglow.app.staging
        versionNameSuffix = "-staging"
        resValue("string", "app_name", "ShootAndGlow Staging")
    }
    create("prod") {
        dimension = "environment"
        // no suffix — this is the real app id: com.shootandglow.app
        resValue("string", "app_name", "ShootAndGlow")
    }
}
```

`AndroidManifest.xml` references the dynamic resource:

```xml
<application android:label="@string/app_name" ...>
```

This means the launcher icon label automatically changes with the flavor — no
separate manifest file per environment is needed.

---

### 14.8 iOS Setup

iOS requires a one-time manual setup inside Xcode. A step-by-step guide is included
at `ios/FLAVOR_SETUP.md`. The summary:

1. **Build Configurations** — duplicate `Debug` and `Release` into
   `Debug-dev`, `Debug-staging`, `Debug-prod`, `Release-dev`, `Release-staging`, `Release-prod`.

2. **Schemes** — create three schemes named exactly `dev`, `staging`, `prod`.
   Point each scheme's Run config and Archive config to the corresponding build configuration.
   Mark all three schemes as **Shared** so they are committed to version control.

3. **Bundle ID per config** — set `PRODUCT_BUNDLE_IDENTIFIER` in Build Settings
   per configuration:

   | Configuration | Bundle ID |
   |---|---|
   | `*-dev` | `com.shootandglow.app.dev` |
   | `*-staging` | `com.shootandglow.app.staging` |
   | `*-prod` | `com.shootandglow.app` |

4. **Display name per config** — add a User-Defined build setting `APP_DISPLAY_NAME`
   and reference it in `Info.plist`:

   ```xml
   <key>CFBundleDisplayName</key>
   <string>$(APP_DISPLAY_NAME)</string>
   ```

After setup, verify with:

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

---

### 14.9 VS Code Integration

`.vscode/launch.json` defines six ready-to-use launch configurations, selectable
from the **Run & Debug** panel (⇧⌘D / Ctrl+Shift+D):

| Configuration name | Flavor | Mode |
|---|---|---|
| Run DEV (debug) | dev | debug |
| Run DEV (profile) | dev | profile |
| Run STAGING (debug) | staging | debug |
| Run STAGING (profile) | staging | profile |
| Run PROD (release) | prod | release |
| Run PROD (profile) | prod | profile |

No manual `--flavor` or `-t` flags needed — just select and press **F5**.

---

### 14.10 App Icons

#### Source files

Icons live in `assets/icons/`. The generator uses one master image per flavor.

| File | Size | Used for |
|---|---|---|
| `App_Store_1024x1024.png` | 1024×1024 | Master source — all iOS sizes + Android adaptive foreground |
| `Play_Store_512x512.png` | 512×512 | Play Store listing graphic (upload manually) |

#### Generated output

Running the generator produces:

**Android** — placed in flavor-specific `res/` directories so the correct icon
is automatically picked up by each build variant:

```
android/app/src/dev/res/
  mipmap-mdpi/ic_launcher.png          48×48
  mipmap-hdpi/ic_launcher.png          72×72
  mipmap-xhdpi/ic_launcher.png         96×96
  mipmap-xxhdpi/ic_launcher.png        144×144
  mipmap-xxxhdpi/ic_launcher.png       192×192
  mipmap-anydpi-v26/ic_launcher.xml    ← adaptive icon descriptor (API 26+)
  drawable-*/ic_launcher_foreground.png ← adaptive foreground layer
  values/colors.xml                    ← adaptive background color (#FFFFFF)
```

The same structure exists under `src/staging/` and `src/prod/`.

**iOS** — flavor-named icon sets in `ios/Runner/Assets.xcassets/`:

```
AppIcon-dev-20x20@1x.png  …  AppIcon-dev-1024x1024@1x.png   (21 sizes)
AppIcon-staging-…                                             (21 sizes)
AppIcon-prod-…                                                (21 sizes)
```

Each Xcode scheme (dev / staging / prod) references its corresponding icon set
via `Build Settings → ASSETCATALOG_COMPILER_APPICON_NAME`.

#### Regenerating icons

Run this whenever `App_Store_1024x1024.png` is replaced:

```bash
make icons
# equivalent to:
dart run flutter_launcher_icons -f flutter_launcher_icons-dev.yaml
dart run flutter_launcher_icons -f flutter_launcher_icons-staging.yaml
dart run flutter_launcher_icons -f flutter_launcher_icons-prod.yaml
```

#### Config files

| File | Flavor | Android output dir |
|---|---|---|
| `flutter_launcher_icons-dev.yaml` | dev | `android/app/src/dev/res/` |
| `flutter_launcher_icons-staging.yaml` | staging | `android/app/src/staging/res/` |
| `flutter_launcher_icons-prod.yaml` | prod | `android/app/src/prod/res/` |

All three use:
- `adaptive_icon_background: "#FFFFFF"` — white background layer
- `adaptive_icon_foreground: "assets/icons/App_Store_1024x1024.png"` — SG logo foreground layer
- `remove_alpha_ios: true` — required by the App Store

---

### 14.11 Adding a New Config Value

When you need a new value that differs between environments (e.g., a feature flag,
a third-party SDK key, or a WebSocket URL):

**Step 1** — Add the field to `AppConfig`:

```dart
// lib/core/config/app_config.dart
class AppConfig {
  // ... existing fields ...
  final String webSocketUrl;         // ← add here
  final bool enableNewCheckout;      // ← feature flag example

  AppConfig._({
    // ... existing params ...
    required this.webSocketUrl,
    required this.enableNewCheckout,
  });

  static AppConfig get dev => AppConfig._(
    // ... existing values ...
    webSocketUrl: 'wss://ws-dev.shootandglow.com',
    enableNewCheckout: true,    // enabled only in dev
  );

  static AppConfig get staging => AppConfig._(
    webSocketUrl: 'wss://ws-staging.shootandglow.com',
    enableNewCheckout: true,
  );

  static AppConfig get prod => AppConfig._(
    webSocketUrl: 'wss://ws.shootandglow.com',
    enableNewCheckout: false,   // still behind flag in prod
  );
}
```

**Step 2** — Read it wherever needed:

```dart
final wsUrl = AppConfig.instance.webSocketUrl;
```

```dart
if (AppConfig.instance.enableNewCheckout) {
  // show new checkout UI
}
```

No other files need to change. The value is automatically correct for whichever
flavor is running.

---

## 15. Adding a New Feature — Step-by-Step

Follow these steps when adding, for example, a **Notifications** feature:

### Step 1 — Domain Entity

```dart
// lib/features/notifications/domain/entities/notification.dart
class AppNotification extends Equatable {
  final String id;
  final String title;
  final String body;
  final bool isRead;
  final DateTime createdAt;
  // ...
}
```

### Step 2 — Repository Interface

```dart
// lib/features/notifications/domain/repositories/notification_repository.dart
abstract class NotificationRepository {
  Future<Either<Failure, List<AppNotification>>> getNotifications();
  Future<Either<Failure, void>> markAsRead(String id);
}
```

### Step 3 — Use Cases

```dart
// lib/features/notifications/domain/usecases/get_notifications_usecase.dart
@injectable
class GetNotificationsUseCase implements UseCase<List<AppNotification>, NoParams> {
  final NotificationRepository _repository;
  GetNotificationsUseCase(this._repository);

  @override
  Future<Either<Failure, List<AppNotification>>> call(NoParams params) =>
      _repository.getNotifications();
}
```

### Step 4 — Data Model

```dart
// lib/features/notifications/data/models/notification_model.dart
class NotificationModel extends AppNotification {
  factory NotificationModel.fromJson(Map<String, dynamic> json) { ... }
}
```

### Step 5 — Remote DataSource

```dart
// lib/features/notifications/data/datasources/notification_remote_datasource.dart
@Singleton(as: NotificationRemoteDataSource)
class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final Dio _dio;
  // implement getNotifications(), markAsRead()
}
```

### Step 6 — Repository Implementation

```dart
// lib/features/notifications/data/repositories/notification_repository_impl.dart
@Singleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  // catch exceptions → return Left(Failure) or Right(data)
}
```

### Step 7 — Cubit + States

```dart
// lib/features/notifications/presentation/cubit/notification_cubit.dart
@injectable
class NotificationCubit extends Cubit<NotificationState> {
  final GetNotificationsUseCase _getNotificationsUseCase;
  // ...
}
```

### Step 8 — Register in `injection_container.dart`

```dart
sl.registerSingleton<NotificationRemoteDataSource>( NotificationRemoteDataSourceImpl(sl()) );
sl.registerSingleton<NotificationRepository>( NotificationRepositoryImpl(sl()) );
sl.registerFactory(() => GetNotificationsUseCase(sl()));
sl.registerFactory(() => NotificationCubit(sl()));
```

### Step 9 — Add route to `app_router.dart`

```dart
GoRoute(
  path: Routes.notifications,
  builder: (_, __) => const NotificationsPage(),
),
```

### Step 10 — Build the Page

```dart
class NotificationsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NotificationCubit>()..loadNotifications(),
      child: Scaffold( ... ),
    );
  }
}
```

Every new feature follows this exact 10-step pattern, keeping the codebase consistent regardless of who writes it or when.

---

*ShootAndGlow - Clean Architecture Flutter App*
*Built with Flutter 3.41 | Dart 3.11 | BLoC 9 | GoRouter 15 | GetIt 8*
