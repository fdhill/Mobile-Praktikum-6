import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prak_m6/main.dart';

void main() {
  testWidgets('FAB -> Snackbar -> Add -> Dialog -> Save menambah item ListView',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Awalnya ListView kosong.
    expect(find.byType(ListTile), findsNothing);

    // 1. Tekan FAB -> Snackbar muncul.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('FAB Clicked'), findsOneWidget);

    // 2. Tekan action Add -> Dialog muncul.
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Add New Tech'), findsOneWidget);

    // 3. Isi form.
    await tester.enterText(find.byKey(const Key('nameField')), 'Test');
    await tester.enterText(
        find.byKey(const Key('platformField')), 'Platform Test');
    await tester.enterText(find.byKey(const Key('langField')), 'Lang Test');

    // Date Picker.
    await tester.tap(find.text('Select Date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('No date selected'), findsNothing);

    // Dropdown Color.
    await tester.tap(find.byKey(const Key('colorDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blue').last);
    await tester.pumpAndSettle();

    // 4. Save -> Dialog tertutup, item baru ada di ListView.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Add New Tech'), findsNothing);
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('Test'), findsOneWidget);
  });

  testWidgets('Save dengan form kosong tidak menutup dialog',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Add New Tech'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
  });
}
