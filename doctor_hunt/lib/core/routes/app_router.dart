import 'package:go_router/go_router.dart';

import '../di/service_locator.dart';
import 'app_router_routes.dart';
import 'app_routes.dart';
import 'extra_codec.dart';
import 'route_error_screen.dart';
import 'route_guard.dart';
import 'session_controller.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    // Keep typed `extra` payloads (Doctor, BookingDraft, appointment maps)
    // alive when GoRouter serializes route state for web history / restoration.
    extraCodec: const AppExtraCodec(),
    refreshListenable: sl<SessionController>(),
    redirect: (context, state) {
      final session = sl<SessionController>();
      final location = state.matchedLocation.isEmpty
          ? state.uri.path
          : state.matchedLocation;

      final guarded = RouteGuard.resolveRedirect(
        location: location,
        status: session.status,
        role: session.role,
      );
      if (guarded != null) return guarded;

      // Deep links cannot carry `extra`, so send the user somewhere safe instead
      // of letting the `as Doctor` cast in a page builder throw.
      if (RouteGuard.extraRequiredRoutes.contains(location) &&
          state.extra == null) {
        return RouteGuard.fallbackFor(session.role);
      }
      return null;
    },
    errorBuilder: (context, state) => const RouteErrorScreen(),
    routes: appRoutes,
  );
}
