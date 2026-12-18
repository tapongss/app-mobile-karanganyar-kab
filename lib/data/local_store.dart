import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Penyimpanan lokal untuk data pengguna (prototipe).
///
/// Semua data disimpan sebagai JSON/daftar teks di SharedPreferences agar
/// tetap ada setelah aplikasi ditutup. Pada implementasi produksi, data ini
/// sebaiknya dipindahkan ke API/backend resmi.
class LocalStore {
  static const _themeKey = 'karanganyar_theme_mode_v1';
  static const _textScaleKey = 'karanganyar_text_scale_v1';
  static const _sessionKey = 'karanganyar_session_username_v1';
  static const _complaintsKey = 'karanganyar_complaints_v1';

  /// Dinaikkan setiap kali data pengguna berubah agar tampilan bisa menyegarkan
  /// angka statistik dan daftar tanpa perlu membuka ulang aplikasi.
  static final revision = ValueNotifier<int>(0);

  static Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  static void _bump() => revision.value++;

  static String _userKey(String base, String username) {
    final key = username.trim().toLowerCase();
    return key.isEmpty ? '$base:guest' : '$base:$key';
  }

  // ---------------------------------------------------------------------------
  // Pengaturan tampilan
  // ---------------------------------------------------------------------------

  static Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await _prefs();
    await prefs.setString(_themeKey, mode.name);
  }

  static Future<ThemeMode> readThemeMode() async {
    final prefs = await _prefs();
    final raw = prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => ThemeMode.light,
    );
  }

  static Future<void> saveTextScale(double value) async {
    final prefs = await _prefs();
    await prefs.setDouble(_textScaleKey, value);
  }

  static Future<double> readTextScale() async {
    final prefs = await _prefs();
    final value = prefs.getDouble(_textScaleKey);
    if (value == null) return 1.0;
    return value.clamp(0.85, 1.5).toDouble();
  }

  // ---------------------------------------------------------------------------
  // Sesi pengguna
  // ---------------------------------------------------------------------------

  static Future<void> saveSession(String username) async {
    final prefs = await _prefs();
    await prefs.setString(_sessionKey, username);
  }

  static Future<String?> readSession() async {
    final prefs = await _prefs();
    return prefs.getString(_sessionKey);
  }

  static Future<void> clearSession() async {
    final prefs = await _prefs();
    await prefs.remove(_sessionKey);
  }

  // ---------------------------------------------------------------------------
  // Aduan masyarakat
  // ---------------------------------------------------------------------------

  static Future<List<Complaint>> readComplaints() async {
    final prefs = await _prefs();
    final raw = prefs.getStringList(_complaintsKey) ?? <String>[];
    final items = <Complaint>[];
    for (final item in raw) {
      try {
        final json = jsonDecode(item) as Map<String, dynamic>;
        items.add(Complaint.fromJson(json));
      } catch (_) {
        // Lewati data rusak agar daftar lain tetap bisa dibaca.
      }
    }
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  static Future<List<Complaint>> complaintsFor(String username) async {
    final key = username.trim().toLowerCase();
    final all = await readComplaints();
    if (key.isEmpty) return all;
    return all
        .where((complaint) => complaint.username.toLowerCase() == key)
        .toList();
  }

  static Future<void> addComplaint(Complaint complaint) async {
    final prefs = await _prefs();
    final raw = prefs.getStringList(_complaintsKey) ?? <String>[];
    raw.add(jsonEncode(complaint.toJson()));
    await prefs.setStringList(_complaintsKey, raw);
    _bump();
  }

  // ---------------------------------------------------------------------------
  // Pengingat agenda (per akun)
  // ---------------------------------------------------------------------------

  static Future<Set<String>> readReminders(String username) async {
    final prefs = await _prefs();
    return (prefs.getStringList(
                _userKey('karanganyar_reminders_v1', username)) ??
            <String>[])
        .toSet();
  }

  static Future<void> setReminder(
    String username,
    String agendaId,
    bool enabled,
  ) async {
    final prefs = await _prefs();
    final key = _userKey('karanganyar_reminders_v1', username);
    final ids = (prefs.getStringList(key) ?? <String>[]).toSet();
    if (enabled) {
      ids.add(agendaId);
    } else {
      ids.remove(agendaId);
    }
    await prefs.setStringList(key, ids.toList());
    _bump();
  }

  // ---------------------------------------------------------------------------
  // Layanan tersimpan (per akun)
  // ---------------------------------------------------------------------------

  static Future<Set<String>> readSavedServices(String username) async {
    final prefs = await _prefs();
    return (prefs.getStringList(
                _userKey('karanganyar_saved_services_v1', username)) ??
            <String>[])
        .toSet();
  }

  static Future<bool> isServiceSaved(String username, String serviceId) async {
    final ids = await readSavedServices(username);
    return ids.contains(serviceId);
  }

  static Future<void> setServiceSaved(
    String username,
    String serviceId,
    bool saved,
  ) async {
    final prefs = await _prefs();
    final key = _userKey('karanganyar_saved_services_v1', username);
    final ids = (prefs.getStringList(key) ?? <String>[]).toSet();
    if (saved) {
      ids.add(serviceId);
    } else {
      ids.remove(serviceId);
    }
    await prefs.setStringList(key, ids.toList());
    _bump();
  }
}
