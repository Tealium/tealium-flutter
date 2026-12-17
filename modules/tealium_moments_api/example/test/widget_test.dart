import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tealium_moments_api_example/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('tealium');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      return call.method == 'getVisitorId' ? 'testVisitorId' : null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets('Example app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Moments API Plugin Example App'), findsOneWidget);
  });
}
