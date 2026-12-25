import 'package:go_router/go_router.dart';

import 'admin_router_routes.dart';
import 'patient_router_routes.dart';

/// All routes of the app, grouped in registration order.
final List<RouteBase> appRoutes = [...patientRoutes, ...adminRoutes];
