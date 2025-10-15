import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_4/main.dart';

void main() {
  testWidgets('Menú Principal se renderiza correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(HojaDeVidaApp());

    expect(find.text('Menú Principal'), findsOneWidget);
    expect(find.text('Datos Personales'), findsOneWidget);
    expect(find.text('Empleos'), findsOneWidget);
    expect(find.text('Estudios'), findsOneWidget);
  });
}
