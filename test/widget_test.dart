import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:addons_maker_desktop/main.dart';
import 'package:addons_maker_desktop/services/app_settings.dart';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    // Mock application settings.
    SharedPreferences.setMockInitialValues({});

    // Mock recent projects storage.
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();

    // Mock application metadata.
    PackageInfo.setMockInitialValues(
      appName: 'Addons Maker Ultimate',
      packageName: 'addons_maker_desktop',
      version: '0.2.0',
      buildNumber: '1',
      buildSignature: '',
    );

    await AppSettings.instance.load();
  });

  testWidgets(
    'renders the project welcome screen',
    (WidgetTester tester) async {
      // Provide a desktop-sized viewport.
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(1280, 800);

      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const Application());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      expect(
        find.text('Minecraft Addons Maker Ultimate'),
        findsOneWidget,
      );

      expect(
        find.text('Pick up the project where you left off.'),
        findsOneWidget,
      );

      expect(find.text('Open Project'), findsOneWidget);
      expect(find.text('New Project'), findsOneWidget);
      expect(find.text('Recent Projects'), findsOneWidget);
      expect(find.text('No recent projects found.'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Version 0.2.0+1'), findsOneWidget);
    },
  );

  testWidgets(
    'renders the project welcome screen in a narrow window',
    (WidgetTester tester) async {
      // Simulate a resized desktop window.
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(640, 800);

      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const Application());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      expect(
        find.text('Minecraft Addons Maker Ultimate'),
        findsOneWidget,
      );

      expect(
        find.text('Pick up the project where you left off.'),
        findsOneWidget,
      );

      expect(find.text('Open Project'), findsOneWidget);
      expect(find.text('New Project'), findsOneWidget);
      expect(find.text('Recent Projects'), findsOneWidget);
      expect(find.text('No recent projects found.'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Version 0.2.0+1'), findsOneWidget);
    },
  );
}
