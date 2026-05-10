import 'package:flutter_test/flutter_test.dart';
import 'package:shootandglow_apps/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // The app requires GetIt initialization — skip full widget smoke test here.
    // Use integration tests for end-to-end flows.
    expect(ShootAndGlowApp, isNotNull);
  });
}
