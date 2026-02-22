import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:campuslink/main.dart';

void main() {
  testWidgets('CampusLink app builds and shows splash/login screens', (
    WidgetTester tester,
  ) async {
    // Wrap with Provider just like in main()
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const CampusLinkApp(),
      ),
    );

    // Verify that the splash screen appears
    expect(find.text('CampusLink'), findsOneWidget);

    // Wait for splash screen to complete its delay (3s)
    await tester.pump(const Duration(seconds: 4));

    // After navigation, check for login screen text
    expect(find.text('Welcome to CampusLink'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
