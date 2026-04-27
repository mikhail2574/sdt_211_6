import 'package:flutter_test/flutter_test.dart';

import 'package:sdt_211_4/main.dart';

void main() {
  testWidgets('library screen borrows and returns an item', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Library OOP'), findsOneWidget);
    expect(find.text('Clean Code'), findsOneWidget);
    expect(find.text('Science Weekly'), findsOneWidget);

    await tester.tap(find.text('Borrow').first);
    await tester.pumpAndSettle();

    expect(find.text('Return'), findsOneWidget);
    await tester.tap(find.text('Return'));
    await tester.pumpAndSettle();

    expect(find.text('Borrow'), findsNWidgets(3));
  });
}
