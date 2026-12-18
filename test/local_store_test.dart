import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sakti_karanganyar/app_state.dart';
import 'package:sakti_karanganyar/data/auth_service.dart';
import 'package:sakti_karanganyar/data/local_store.dart';
import 'package:sakti_karanganyar/models/models.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('pengaturan tema dan ukuran teks tersimpan', () async {
    await LocalStore.saveThemeMode(ThemeMode.dark);
    await LocalStore.saveTextScale(1.25);

    expect(await LocalStore.readThemeMode(), ThemeMode.dark);
    expect(await LocalStore.readTextScale(), 1.25);
  });

  test('aduan tersimpan dan terpisah per akun', () async {
    final now = DateTime(2026, 8, 10, 9, 30);
    await LocalStore.addComplaint(
      Complaint(
        id: 'c1',
        username: 'budi_s',
        name: 'Budi Santoso',
        category: 'Infrastruktur',
        location: 'Jaten',
        message: 'Jalan berlubang di depan pasar.',
        createdAt: now,
      ),
    );
    await LocalStore.addComplaint(
      Complaint(
        id: 'c2',
        username: 'siti',
        name: 'Siti Aminah',
        category: 'Kesehatan',
        location: 'Karanganyar',
        message: 'Antrean puskesmas terlalu panjang.',
        createdAt: now,
      ),
    );

    final budi = await LocalStore.complaintsFor('BUDI_S');
    expect(budi, hasLength(1));
    expect(budi.first.message, 'Jalan berlubang di depan pasar.');
    expect(budi.first.status, 'Terkirim');

    final siti = await LocalStore.complaintsFor('siti');
    expect(siti, hasLength(1));
    expect(siti.first.category, 'Kesehatan');
  });

  test('pengingat agenda tersimpan per akun', () async {
    await LocalStore.setReminder('budi_s', 'musrenbang', true);
    await LocalStore.setReminder('budi_s', 'kunjungan', true);
    expect(
      await LocalStore.readReminders('budi_s'),
      {'musrenbang', 'kunjungan'},
    );
    expect(await LocalStore.readReminders('siti'), isEmpty);

    await LocalStore.setReminder('budi_s', 'musrenbang', false);
    expect(await LocalStore.readReminders('budi_s'), {'kunjungan'});
  });

  test('layanan tersimpan tersimpan per akun', () async {
    await LocalStore.setServiceSaved('budi_s', 'paklay', true);
    await LocalStore.setServiceSaved('budi_s', 'simpel', true);

    expect(await LocalStore.isServiceSaved('budi_s', 'paklay'), isTrue);
    expect(await LocalStore.isServiceSaved('siti', 'paklay'), isFalse);

    await LocalStore.setServiceSaved('budi_s', 'paklay', false);
    expect(await LocalStore.isServiceSaved('budi_s', 'paklay'), isFalse);
    expect(await LocalStore.readSavedServices('budi_s'), {'simpel'});
  });

  test('sesi dan pengaturan dipulihkan saat aplikasi dimuat ulang', () async {
    await AuthService.register(
      fullName: 'Budi Santoso',
      username: 'budi_s',
      email: 'budi@example.com',
      phone: '081234567890',
      address: 'Jl. Mawar No. 1, Karanganyar',
      birthDate: DateTime(1990, 5, 17),
      password: 'rahasia123',
    );
    await LocalStore.saveSession('budi_s');
    await LocalStore.saveThemeMode(ThemeMode.dark);
    await LocalStore.saveTextScale(1.15);

    AppSettings.currentAccount.value = null;
    AppSettings.userName.value = '';
    AppSettings.themeMode.value = ThemeMode.light;
    AppSettings.textScale.value = 1.0;

    await AppSettings.load();

    expect(AppSettings.currentAccount.value?.username, 'budi_s');
    expect(AppSettings.userName.value, 'Budi Santoso');
    expect(AppSettings.themeMode.value, ThemeMode.dark);
    expect(AppSettings.textScale.value, 1.15);
  });
}
