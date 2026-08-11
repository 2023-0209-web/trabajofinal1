import 'package:flutter_test/flutter_test.dart';
import 'package:trabajofinal1/main.dart';

void main() {
  testWidgets('El menú principal se muestra correctamente',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TrabajoFinalApp());

    expect(find.text('Trabajo Final Flutter'), findsOneWidget);
    expect(find.text('Ejercicios de Flutter'), findsOneWidget);
  });
}