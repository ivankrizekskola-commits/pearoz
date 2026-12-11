import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mangateka/main.dart';
import 'package:mangateka/validators.dart';

Future<void> tapSave(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text('Spremi'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Spremi'));
  await tester.pumpAndSettle();
}

void main() {
  test('validators return messages for invalid input', () {
    expect(validateTitle(''), 'Unesite naslov');
    expect(validateTitle('A'), 'Naslov mora imati barem 2 znaka');
    expect(validateTitle('Bleach'), isNull);
    expect(validateYear(''), 'Unesite godinu');
    expect(validateYear('abc'), 'Godina mora biti cijeli broj');
    expect(validateYear('1500'), startsWith('Godina mora biti između'));
    expect(validateYear('1989'), isNull);
  });

  testWidgets('shows the list and the read count', (tester) async {
    await tester.pumpWidget(const MangatekaApp());

    expect(find.text('One Piece'), findsOneWidget);
    expect(find.text('Pročitano: 1 / 3'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('Pročitano: 2 / 3'), findsOneWidget);
  });

  testWidgets('form shows errors and adds a manga', (tester) async {
    await tester.pumpWidget(const MangatekaApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tapSave(tester);

    expect(find.text('Unesite naslov'), findsOneWidget);
    expect(find.text('Unesite godinu'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Berserk');
    await tester.enterText(find.byType(TextFormField).at(1), '1500');
    await tester.pump();

    expect(find.textContaining('Godina mora biti između'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(1), '1989');
    await tapSave(tester);

    expect(find.text('Berserk'), findsOneWidget);
    expect(find.text('Pročitano: 1 / 4'), findsOneWidget);
  });

  testWidgets('long press opens editing', (tester) async {
    await tester.pumpWidget(const MangatekaApp());

    await tester.longPress(find.text('Naruto'));
    await tester.pumpAndSettle();

    expect(find.text('Uredi mangu'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Naruto Gaiden');
    await tapSave(tester);

    expect(find.text('Naruto Gaiden'), findsOneWidget);
    expect(find.text('Pročitano: 1 / 3'), findsOneWidget);
  });

  testWidgets('double tap toggles favorite', (tester) async {
    await tester.pumpWidget(const MangatekaApp());

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.text('One Piece'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.text('One Piece'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsNWidgets(2));
  });

  testWidgets('swipe deletes and undo restores the manga', (tester) async {
    await tester.pumpWidget(const MangatekaApp());

    await tester.drag(find.text('Death Note'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Death Note'), findsNothing);
    expect(find.text('Pročitano: 1 / 2'), findsOneWidget);

    await tester.tap(find.text('Poništi'));
    await tester.pumpAndSettle();

    expect(find.text('Death Note'), findsOneWidget);
    expect(find.text('Pročitano: 1 / 3'), findsOneWidget);
  });
}
