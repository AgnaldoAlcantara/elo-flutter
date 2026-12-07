import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_elo_dengue/app.dart';


void main() {
  testWidgets('abre a tela de login', (tester) async {
    await tester.pumpWidget(const EloDengueApp());

    expect(find.text('EloDengue'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}