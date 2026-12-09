import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sakti_karanganyar/app_state.dart';
import 'package:sakti_karanganyar/screens/home_shell.dart';

void main() {
  testWidgets('beranda dan layanan tampil tanpa overflow di layar ponsel',
      (WidgetTester tester) async {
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
}
