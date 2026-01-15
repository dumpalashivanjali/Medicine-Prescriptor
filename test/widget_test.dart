import 'package:flutter_test/flutter_test.dart';
import 'package:medicinetracker/main.dart';

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const MedicineTrackerApp());
    expect(find.byType(MedicineTrackerApp), findsOneWidget);
  });
}
