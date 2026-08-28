import 'dart:io';

import 'package:explore_mundo/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpEvidenceApp(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp(fontFamily: 'EvidenceFont'));
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 800)),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    final bytes = await File(r'C:\Windows\Fonts\segoeui.ttf').readAsBytes();
    final loader = FontLoader('EvidenceFont')
      ..addFont(Future.value(ByteData.sublistView(bytes)));
    await loader.load();

    final iconBytes = await File(
      r'build\web\assets\fonts\MaterialIcons-Regular.otf',
    ).readAsBytes();
    final iconLoader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(iconBytes)));
    await iconLoader.load();
  });

  testWidgets('gera evidência da tela inicial mobile', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpEvidenceApp(tester);

    await expectLater(
      find.byType(Scaffold).first,
      matchesGoldenFile('../docs/screenshots/tela_inicial_mobile.png'),
    );
  });

  testWidgets('gera evidência dos detalhes do destino', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpEvidenceApp(tester);
    await tester.tap(find.byKey(const Key('hero-destination-patagonia')));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold).last,
      matchesGoldenFile('../docs/screenshots/detalhe_destino_mobile.png'),
    );
  });

  testWidgets('gera evidência da tela inicial desktop', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpEvidenceApp(tester);

    await expectLater(
      find.byType(Scaffold).first,
      matchesGoldenFile('../docs/screenshots/tela_inicial_desktop.png'),
    );
  });

  testWidgets('gera evidências de pacotes e reserva', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpEvidenceApp(tester);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-packages')));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold).last,
      matchesGoldenFile('../docs/screenshots/pacotes_mobile.png'),
    );

    await tester.scrollUntilVisible(find.text('Reservar agora').first, 350);
    await tester.tap(find.text('Reservar agora').first);
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold).last,
      matchesGoldenFile('../docs/screenshots/reserva_mobile.png'),
    );
  });
}
