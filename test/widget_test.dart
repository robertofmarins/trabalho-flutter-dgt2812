import 'package:explore_mundo/app.dart';
import 'package:explore_mundo/data/destinations.dart';
import 'package:explore_mundo/screens/contact_page.dart';
import 'package:explore_mundo/screens/reservation_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpExploreMundo(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  group('Tela inicial', () {
    testWidgets('exibe os elementos principais do roteiro', (tester) async {
      await pumpExploreMundo(tester);

      expect(find.text('Explore Mundo'), findsOneWidget);
      expect(find.byKey(const Key('search-field')), findsOneWidget);
      expect(find.byKey(const Key('hero-page-view')), findsOneWidget);
      expect(find.text('Patagônia Essencial'), findsWidgets);
      expect(find.text('LIGAR'), findsOneWidget);
      expect(find.text('ROTA'), findsOneWidget);
      expect(find.text('COMPARTILHAR'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('filtra destinos por nome', (tester) async {
      await pumpExploreMundo(tester);

      await tester.enterText(find.byKey(const Key('search-field')), 'Paraty');
      await tester.pump();

      expect(find.byKey(const Key('destination-card-paraty')), findsOneWidget);
      expect(find.byKey(const Key('destination-card-patagonia')), findsNothing);
      expect(
        find.byKey(const Key('destination-card-fernando-de-noronha')),
        findsNothing,
      );
      expect(find.textContaining('1 resultado'), findsOneWidget);
    });

    testWidgets('banner abre os detalhes do destino', (tester) async {
      await pumpExploreMundo(tester);

      await tester.tap(find.byKey(const Key('hero-destination-patagonia')));
      await tester.pumpAndSettle();

      expect(find.text('Destaques do pacote'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Avaliações dos viajantes'),
        350,
      );
      expect(find.text('Avaliações dos viajantes'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const Key('reserve-button')),
        250,
      );
      expect(find.byKey(const Key('reserve-button')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('menu navega para os pacotes', (tester) async {
      await pumpExploreMundo(tester);

      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('nav-packages')));
      await tester.pumpAndSettle();

      expect(find.text('Pacotes de viagem'), findsOneWidget);
      expect(find.text('Escolha sua próxima aventura'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Formulários', () {
    testWidgets('reserva informa campos obrigatórios', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: ReservationPage(destination: destinations.first)),
      );
      await tester.pumpAndSettle();

      final submit = find.byKey(const Key('reservation-submit-button'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pump();

      expect(find.text('Informe seu nome completo.'), findsOneWidget);
      expect(find.text('Informe seu e-mail.'), findsOneWidget);
      expect(find.text('Selecione o período da viagem.'), findsOneWidget);
    });

    testWidgets('contato valida uma mensagem vazia', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ContactPage()));
      await tester.pumpAndSettle();

      final submit = find.byKey(const Key('contact-submit-button'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pump();

      expect(find.text('Informe seu nome.'), findsOneWidget);
      expect(find.text('Informe seu e-mail.'), findsOneWidget);
      expect(find.text('Informe o assunto.'), findsOneWidget);
      expect(find.text('Informe sua mensagem.'), findsOneWidget);
    });
  });
}
