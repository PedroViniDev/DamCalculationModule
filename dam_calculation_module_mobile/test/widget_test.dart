import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dam_calculation_module_mobile/main.dart';

void main() {
  group('Testes de Funcionalidade - DamSafetyApp', () {

    testWidgets('Alternância de Tema (Modo Claro/Escuro)', (WidgetTester tester) async {
      themeNotifier.value = ThemeMode.dark;

      await tester.pumpWidget(const DamSafetyApp());

      final themeButton = find.byTooltip('Alternar Tema').first;
      expect(themeButton, findsOneWidget);

      await tester.tap(themeButton);
      await tester.pumpAndSettle();

      expect(themeNotifier.value, ThemeMode.light);
    });

    testWidgets('Renderização e Campos da Tela de Login', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      expect(find.text('Acesso ao Módulo'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Entrar'), findsOneWidget);
      expect(find.text('Criar conta'), findsOneWidget);
    });

    testWidgets('Renderização e Campos da Tela de Registo', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: SignUpPage()));

      expect(find.text('Nova Conta'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(3));
      expect(find.text('Registrar'), findsOneWidget);
    });

    testWidgets('Fluxo de Edição de Parâmetros (BarragemScreen)', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: BarragemScreen()));

      expect(find.text('42.0 m'), findsOneWidget);

      await tester.tap(find.byTooltip('Editar Parâmetros'));
      await tester.pumpAndSettle();

      expect(find.text('Editar Parâmetros'), findsOneWidget);

      final alturaField = find.widgetWithText(TextField, 'Altura (m)');
      await tester.enterText(alturaField, '55.5');

      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();

      expect(find.text('55.5 m'), findsOneWidget);
      expect(find.text('42.0 m'), findsNothing);
    });

    testWidgets('Fluxo de Recálculo e Registo no Histórico (BarragemScreen)', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: BarragemScreen()));

      await tester.tap(find.text('Recalcular'));
      await tester.pumpAndSettle();

      expect(find.text('Cálculo realizado e salvo no histórico!'), findsOneWidget);

      await tester.tap(find.byTooltip('Ver Histórico'));
      await tester.pumpAndSettle();

      expect(find.text('Histórico de Simulações'), findsOneWidget);

      expect(find.textContaining('A: 42.0 m | Â: 27.0 ° | C: 18.0 kPa'), findsOneWidget);
      expect(find.textContaining('FS M: 1.62 | J: 1.31'), findsOneWidget);
    });

  });
}