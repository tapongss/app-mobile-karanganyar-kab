import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sakti_karanganyar/data/catalog_data.dart';
import 'package:sakti_karanganyar/screens/offices_screen.dart';
import 'package:sakti_karanganyar/theme/app_theme.dart';

Future<void> _pumpScreen(
  WidgetTester tester, {
  ThemeData? theme,
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: const OfficesScreen(offices: offices),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder,
    {double delta = 300}) async {
  await tester.scrollUntilVisible(
    finder,
    delta,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('peta dan fasilitas tampil tanpa error Material', (tester) async {
    await _pumpScreen(tester);

    expect(find.text('Peta dan Fasilitas'), findsOneWidget);
    expect(find.text('Peta Fasilitas Karanganyar'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Semua'), findsOneWidget);

    await _scrollTo(tester, find.text('Fasilitas & Kantor'));
    expect(find.text('Fasilitas & Kantor'), findsOneWidget);

    await _scrollTo(tester, find.text('Kontak Penting Resmi'));
    expect(find.text('Kontak Penting Resmi'), findsOneWidget);

    await _scrollTo(tester, find.text('Sumber data resmi'));
    expect(find.text('Sumber data resmi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pencarian menyaring fasilitas berdasarkan nama dan OPD',
      (tester) async {
    await _pumpScreen(tester);

    await tester.enterText(find.byType(TextField), 'disdukcapil');
    await tester.pumpAndSettle();

    expect(find.text('Dinas Komunikasi dan Informatika'), findsNothing);

    await _scrollTo(tester, find.text('Fasilitas & Kantor'));
    expect(find.text('1 lokasi'), findsOneWidget);

    await _scrollTo(
      tester,
      find.text('Dinas Kependudukan dan Pencatatan Sipil'),
    );
    expect(
      find.text('Dinas Kependudukan dan Pencatatan Sipil'),
      findsOneWidget,
    );

    await _scrollTo(tester, find.byType(TextField), delta: -400);
    await tester.enterText(find.byType(TextField), 'tidak ada kantor');
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text('Fasilitas & Kantor'));
    expect(find.text('0 lokasi'), findsOneWidget);

    await _scrollTo(tester, find.text('Fasilitas tidak ditemukan'));
    expect(find.text('Fasilitas tidak ditemukan'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('filter kategori dan lembar detail fasilitas berfungsi',
      (tester) async {
    await _pumpScreen(tester);

    await _scrollTo(tester, find.text('Kesehatan'), delta: 200);
    await tester.tap(find.text('Kesehatan'));
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text('2 lokasi'), delta: -200);
    expect(find.text('2 lokasi'), findsOneWidget);

    await _scrollTo(tester, find.text('RSUD Kartini Karanganyar'));
    expect(find.text('RSUD Kartini Karanganyar'), findsOneWidget);
    expect(find.text('RSU Kartini'), findsNothing);
    expect(find.text('Dinas Komunikasi dan Informatika'), findsNothing);

    await tester.ensureVisible(find.text('Detail').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Detail').first);
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('Buka di Google Maps'), findsOneWidget);
    expect(find.text('Telepon'), findsWidgets);
    expect(find.textContaining('Jl. Yos Sudarso'), findsWidgets);

    await tester.tap(find.byTooltip('Tutup'));
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text('RSU Jati Husada Karanganyar'));
    expect(find.text('RSU Jati Husada Karanganyar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mengetuk pin peta membuka detail fasilitas', (tester) async {
    await _pumpScreen(tester);

    await tester.tap(find.byKey(const ValueKey('map-pin-disdukcapil')));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('Buka di Google Maps'), findsOneWidget);
    expect(
      find.textContaining('Komplek Perkantoran Cangakan'),
      findsWidgets,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('mode gelap dan teks diperbesar tidak menimbulkan overflow',
      (tester) async {
    await _pumpScreen(
      tester,
      theme: AppTheme.dark(),
      textScale: 1.35,
    );

    await tester.enterText(find.byType(TextField), 'bpbd');
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text('Layanan Publik Resmi'));
    expect(find.text('Layanan Publik Resmi'), findsOneWidget);

    await _scrollTo(tester, find.text('Sumber data resmi'));
    expect(find.text('Sumber data resmi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
