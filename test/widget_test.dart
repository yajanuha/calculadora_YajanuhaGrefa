import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora_YajanuhaGrefa/main.dart';
import 'package:flutter/material.dart';

void main() {
  Future<void> tapButton(WidgetTester tester, String text) async {
    await tester.tap(find.byKey(Key('btn_$text')));
    await tester.pump();
  }

  testWidgets('Suma 2 + 3 = 5', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '2');
    await tapButton(tester, '+');
    await tapButton(tester, '3');
    await tapButton(tester, '=');
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('Resta 7 - 4 = 3', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '7');
    await tapButton(tester, '-');
    await tapButton(tester, '4');
    await tapButton(tester, '=');
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('División 8 ÷ 2 = 4', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '8');
    await tapButton(tester, '÷');
    await tapButton(tester, '2');
    await tapButton(tester, '=');
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('Botón C resetea la pantalla', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '9');
    await tapButton(tester, 'C');
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Botón ⌫ borra el último dígito', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '1');
    await tapButton(tester, '2');
    await tapButton(tester, '⌫');
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Porcentaje 50 % = 0.5', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapButton(tester, '5');
    await tapButton(tester, '0');
    await tapButton(tester, '%');
    await tapButton(tester, '=');
    expect(find.text('0.5'), findsOneWidget);
  });
}
