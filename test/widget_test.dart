import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_01_first_app/main.dart';

void main() {
  testWidgets('the app builds one Scaffold with the title and the body text',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('A to Z'), findsOneWidget);
    expect(find.text('Hello Flutter'), findsOneWidget);
  });
}
