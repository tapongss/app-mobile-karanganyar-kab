import 'package:flutter_test/flutter_test.dart';

import 'package:sakti_karanganyar/main.dart';

void main() {
  testWidgets('menampilkan halaman splash lalu login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const KaranganyarApp());
    await tester.pump(const Duration(milliseconds: 900));

    expect(find.text('KARANGANYAR KAB'), findsOneWidget);
    expect(find.text('Mulai'), findsOneWidget);
    expect(
      find.text('Portal Resmi Pemerintah Kabupaten Karanganyar'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(
      find.text('Selamat Datang,\nwarga Karanganyar!'),
      findsOneWidget,
    );
    expect(find.text('Masuk'), findsWidgets);
  });
}
