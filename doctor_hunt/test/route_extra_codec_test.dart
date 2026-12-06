import 'dart:convert';

import 'package:doctor_hunt/core/models/booking_draft.dart';
import 'package:doctor_hunt/core/models/doctor.dart';
import 'package:doctor_hunt/core/routes/extra_codec.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  final draft = BookingDraft(
    doctor: Doctor(uid: 'doc-1', name: 'Dr. Sara'),
    date: DateTime(2026, 12, 5),
    timeSlot: '10:30 AM',
    clinicLocation: 'Central Clinic',
  );

  Future<String> serialize(
    WidgetTester tester,
    GoRouter router, {
    required Object extra,
  }) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.go('/review', extra: extra);
    await tester.pumpAndSettle();

    final information = router.routeInformationParser.restoreRouteInformation(
      router.routerDelegate.currentConfiguration,
    );
    expect(information, isNotNull);
    return jsonEncode(information!.state);
  }

  testWidgets('GoRouter serializes BookingDraft through the extra codec', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/',
      extraCodec: const AppExtraCodec(),
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
        GoRoute(path: '/review', builder: (_, _) => const SizedBox.shrink()),
      ],
    );
    addTearDown(router.dispose);

    final encoded = await serialize(tester, router, extra: draft);
    expect(
      encoded,
      contains('bookingDraft'),
      reason: 'the extra codec should encode the draft instead of dropping it',
    );
  });

  testWidgets('without a codec the BookingDraft is dropped', (tester) async {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
        GoRoute(path: '/review', builder: (_, _) => const SizedBox.shrink()),
      ],
    );
    addTearDown(router.dispose);

    final encoded = await serialize(tester, router, extra: draft);
    expect(encoded, isNot(contains('bookingDraft')));
  });
}
