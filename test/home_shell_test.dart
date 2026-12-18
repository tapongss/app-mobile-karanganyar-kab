import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sakti_karanganyar/app_state.dart';
import 'package:sakti_karanganyar/screens/home_shell.dart';
import 'package:sakti_karanganyar/theme/app_theme.dart';

void main() {
  testWidgets('beranda dan layanan tampil tanpa overflow di layar ponsel',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    AppSettings.signOut();
    await tester.pumpWidget(const MaterialApp(home: HomeShell()));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Warga!'), findsOneWidget);
    expect(find.text('Pencarian Populer'), findsOneWidget);
    expect(find.text('Chat dengan\nSi KARA'), findsOneWidget);
    expect(find.text('Cek Fakta Daerah'), findsOneWidget);
    expect(find.text('Kependudukan'), findsOneWidget);
    expect(find.text('Layanan Darurat'), findsOneWidget);

    await tester.tap(find.text('Layanan'));
    await tester.pumpAndSettle();

    expect(find.text('Semua Layanan'), findsWidgets);
    expect(find.text('Semua'), findsOneWidget);
  });

  testWidgets('sheet layanan darurat bisa digulir dan memuat nomor lengkap',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    AppSettings.signOut();
    await tester.pumpWidget(const MaterialApp(home: HomeShell()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Layanan Darurat').first);
    await tester.pumpAndSettle();

    expect(find.text('112'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('115'),
      120,
      scrollable: find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('119'), findsOneWidget);
    expect(find.text('115'), findsOneWidget);
    expect(find.text('Badan SAR Nasional (Basarnas)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'mode gelap mewarnai beranda dan peta fasilitas memakai peta gelap',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    AppSettings.signOut();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.dark,
        home: const HomeShell(),
      ),
    );
    await tester.pumpAndSettle();

    final darkTheme = AppTheme.dark();
    final homeBackground = tester.widget<ColoredBox>(
      find
          .ancestor(
            of: find.text('Pencarian Populer'),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
    expect(homeBackground.color, darkTheme.scaffoldBackgroundColor);
    expect(
        find.text('Cari layanan, informasi, atau fasilitas'), findsOneWidget);

    await tester.tap(find.text('Peta dan Fasilitas'));
    await tester.pumpAndSettle();

    expect(find.text('Peta Fasilitas Karanganyar'), findsOneWidget);
    final mapImage = tester.widget<Image>(find.byType(Image).first);
    expect(
      (mapImage.image as AssetImage).assetName,
      'assets/map/karanganyar_map_dark.jpg',
    );
    expect(tester.takeException(), isNull);
  });
}
