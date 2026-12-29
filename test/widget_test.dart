import 'package:flutter_test/flutter_test.dart';
import 'package:vrtualph_manager/app.dart';

void main() {
  testWidgets(
    'VrtualPh Manager dashboard loads',
    (WidgetTester tester) async {
      await tester.pumpWidget(const VrtualPhApp());

      expect(find.text('VrtualPh Manager'), findsOneWidget);

      expect(find.text('Dashboard'), findsOneWidget);

      expect(find.text('Android Workspace'), findsOneWidget);
    },
  );
}