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

    testWidgets('Applies alignment and handles infinite width safely', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppImage(
              width: double.infinity,
              height: 60,
              alignment: Alignment.centerLeft,
              fallbackIcon: Icons.eco,
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container));
      expect(container.alignment, Alignment.centerLeft);
      expect(find.byIcon(Icons.eco), findsOneWidget);
    });

    testWidgets(
      'Computes cacheHeight from DPR and skips cacheWidth for infinite width',
      (tester) async {
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: AppImage(
                assetPath: 'assets/images/does_not_exist.png',
                width: double.infinity,
                height: 60,
              ),
            ),
          ),
        );

        final image = tester.widget<Image>(find.byType(Image));
        expect(image.image, isA<ResizeImage>());
        final resized = image.image as ResizeImage;
        expect(resized.height, 120);
        expect(resized.width, isNull);
      },
    );
  });
}
