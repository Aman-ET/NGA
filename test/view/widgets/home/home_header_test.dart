
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nga/view/widgets/home/home_header.dart';

void main() {

  group('HomeHeader Tests', () {

    testWidgets('Displays welcome text and username',
            (tester) async {

          await tester.pumpWidget(
            const MaterialApp(
              home: Scaffold(
                body: HomeHeader(
                  userName: 'Cameron Williamson',
                ),
              ),
            ),
          );

          expect(find.text('Welcome Back'), findsOneWidget);

          expect(
            find.text('Cameron Williamson'),
            findsOneWidget,
          );

          expect(find.byIcon(Icons.person), findsOneWidget);
        });

    testWidgets('Profile button callback works',
            (tester) async {

          bool isTapped = false;

          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: HomeHeader(
                  userName: 'Cameron Williamson',
                  onProfileTap: () {
                    isTapped = true;
                  },
                ),
              ),
            ),
          );

          await tester.tap(find.byIcon(Icons.person));

          expect(isTapped, true);
        });
  });
}
