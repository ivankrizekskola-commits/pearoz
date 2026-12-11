import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:filmoteka/main.dart';
import 'package:filmoteka/validators.dart';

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
    expect(validateTitle('Dune'), isNull);
    expect(validateYear(''), 'Unesite godinu');
    expect(validateYear('abc'), 'Godina mora biti cijeli broj');
    expect(validateYear('1500'), startsWith('Godina mora biti između'));
    expect(validateYear('2021'), isNull);
  });

  testWidgets('shows the list and the watched count', (tester) async {
    await tester.pumpWidget(const FilmotekaApp());

    expect(find.text('Interstellar'), findsOneWidget);
    expect(find.text('Pogledano: 1 / 3'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('Pogledano: 2 / 3'), findsOneWidget);
  });

  testWidgets('form shows errors and adds a movie', (tester) async {
    await tester.pumpWidget(const FilmotekaApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tapSave(tester);

    expect(find.text('Unesite naslov'), findsOneWidget);
    expect(find.text('Unesite godinu'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Dune');
    await tester.enterText(find.byType(TextFormField).at(1), '1500');
    await tester.pump();

    expect(find.textContaining('Godina mora biti između'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(1), '2021');
    await tapSave(tester);

    expect(find.text('Dune'), findsOneWidget);
    expect(find.text('Pogledano: 1 / 4'), findsOneWidget);
  });

  testWidgets('long press opens editing', (tester) async {
    await tester.pumpWidget(const FilmotekaApp());

    await tester.longPress(find.text('Shrek'));
    await tester.pumpAndSettle();

    expect(find.text('Uredi film'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Shrek 2');
    await tapSave(tester);

    expect(find.text('Shrek 2'), findsOneWidget);
    expect(find.text('Pogledano: 1 / 3'), findsOneWidget);
  });

  testWidgets('double tap toggles favorite', (tester) async {
    await tester.pumpWidget(const FilmotekaApp());

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.text('Interstellar'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.text('Interstellar'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsNWidgets(2));
  });

  testWidgets('swipe deletes and undo restores the movie', (tester) async {
    await tester.pumpWidget(const FilmotekaApp());

    await tester.drag(find.text('Breaking Bad'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Breaking Bad'), findsNothing);
    expect(find.text('Pogledano: 1 / 2'), findsOneWidget);

    await tester.tap(find.text('Poništi'));
    await tester.pumpAndSettle();

    expect(find.text('Breaking Bad'), findsOneWidget);
    expect(find.text('Pogledano: 1 / 3'), findsOneWidget);
  });
}
