import 'package:flutter_test/flutter_test.dart';
import 'package:gravity_snake/main.dart';

void main() {
  testWidgets('Muestra la pantalla inicial del juego', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GravitySnakeApp());

    expect(find.text('Gravity Snake'), findsOneWidget);
    expect(find.text('Puntuación: 0'), findsOneWidget);
    expect(find.text('Iniciar partida'), findsOneWidget);
  });
}
