// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:front_usuarios/main.dart';

void main() {
  testWidgets('Exibe menu principal com as ações principais',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UsuariosApp());

    expect(find.text('Menu Principal'), findsOneWidget);
    expect(find.text('CADASTRAR USUÁRIO'), findsOneWidget);
    expect(find.text('LISTAR USUÁRIOS'), findsOneWidget);
  });
}
