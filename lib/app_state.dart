import 'dart:async';

import 'package:flutter/material.dart';

import 'data/auth_service.dart';
import 'data/local_store.dart';
import 'models/models.dart';

/// Pengaturan global aplikasi (aksesibilitas, sesi, dan data pengguna).
class AppSettings {
  static final textScale = ValueNotifier<double>(1.0);
  static final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

  /// Akun yang sedang masuk (null bila belum login).
  static final currentAccount = ValueNotifier<UserAccount?>(null);

  /// Nama pengguna yang sedang masuk.
  static final userName = ValueNotifier<String>('');

  static bool _listenersAttached = false;

  /// Memuat pengaturan dan sesi yang tersimpan. Dipanggil sekali saat start.
  static Future<void> load() async {
    try {
      themeMode.value = await LocalStore.readThemeMode();
      textScale.value = await LocalStore.readTextScale();

      final username = await LocalStore.readSession();
      if (username != null && username.trim().isNotEmpty) {
        final account = await AuthService.findByUsername(username);
        if (account != null) {
          currentAccount.value = account;
          userName.value = account.fullName;
        } else {
          await LocalStore.clearSession();
        }
      }
    } catch (_) {
      // Abaikan kegagalan penyimpanan; aplikasi tetap bisa dipakai.
    }

    if (!_listenersAttached) {
      _listenersAttached = true;
      themeMode.addListener(() {
        _persist(LocalStore.saveThemeMode(themeMode.value));
      });
      textScale.addListener(() {
        _persist(LocalStore.saveTextScale(textScale.value));
      });
    }
  }

  static String get firstName {
    final name = userName.value.trim();
    if (name.isEmpty) return 'Warga';
    return name.split(RegExp(r'\s+')).first;
  }

  static void setSession(UserAccount account) {
    currentAccount.value = account;
    userName.value = account.fullName;
    _persist(LocalStore.saveSession(account.username));
  }

  static void signOut() {
    currentAccount.value = null;
    userName.value = '';
    _persist(LocalStore.clearSession());
  }

  /// Menjalankan penyimpanan tanpa menunggu, dan tidak memunculkan error
  /// bila platform penyimpanan tidak tersedia (misalnya saat pengujian).
  static void _persist(Future<void> future) {
    unawaited(() async {
      try {
        await future;
      } catch (_) {
        // Abaikan kegagalan penyimpanan (mis. platform tidak tersedia).
      }
    }());
  }
}
