import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/view/components/common/app_image.dart';

void main() {
  group('AppImage Tests', () {
    testWidgets('Shows fallback icon when no image source is provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppImage(fallbackIcon: Icons.eco),
          ),
        ),
      );

      expect(find.byIcon(Icons.eco), findsOneWidget);
    });

    testWidgets('Shows fallback icon when blank strings are provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppImage(
              imageUrl: '   ',
              assetPath: '',
              fallbackIcon: Icons.image_outlined,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.image_outlined), findsOneWidget);
    });

    testWidgets('Shows fallback icon when asset fails to load', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppImage(
              assetPath: 'assets/images/does_not_exist.png',
              fallbackIcon: Icons.broken_image,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byIcon(Icons.broken_image), findsOneWidget);
    });
  });
}
