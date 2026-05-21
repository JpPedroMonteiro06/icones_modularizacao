import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meu_app_de_icones/main.dart';

void main() {
  testWidgets('App inicia exibindo o título Meu App de Ícones',
      (WidgetTester tester) async {
    await tester.pumpWidget(MeuApp());

    expect(find.text('Meu App de Ícones'), findsOneWidget);
  });
}
