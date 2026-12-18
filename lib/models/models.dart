import 'package:flutter/material.dart';

enum ServiceCategory {
  kependudukan,
  perizinan,
  kesehatan,
  pajak,
  pengaduan,
  pemerintahan,
}

extension ServiceCategoryX on ServiceCategory {
  String get label => switch (this) {
        ServiceCategory.kependudukan => 'Kependudukan',
        ServiceCategory.perizinan => 'Perizinan',
        ServiceCategory.kesehatan => 'Kesehatan',
        ServiceCategory.pajak => 'Pajak & Retribusi',
        ServiceCategory.pengaduan => 'Pengaduan',
        ServiceCategory.pemerintahan => 'Pemerintahan',
      };

  IconData get icon => switch (this) {
        ServiceCategory.kependudukan => Icons.badge_outlined,
        ServiceCategory.perizinan => Icons.assignment_turned_in_outlined,
        ServiceCategory.kesehatan => Icons.local_hospital_outlined,
        ServiceCategory.pajak => Icons.receipt_long_outlined,
        ServiceCategory.pengaduan => Icons.campaign_outlined,
        ServiceCategory.pemerintahan => Icons.account_balance_outlined,
      };
}

class PublicService {
  final String id;
  final String name;
  final String subtitle;
  final String opd;
  final ServiceCategory category;
  final String description;
  final String url;
  final List<String> keywords;
  final List<String> requirements;
  final List<String> steps;
  final bool popular;

  const PublicService({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.opd,
    required this.category,
    required this.description,
    required this.url,
    this.keywords = const [],
    this.requirements = const [],
    this.steps = const [],
    this.popular = false,
  });
}

enum FacilityKind {
  pemerintahan,
  kesehatan,
  darurat,
  layananPublik,
}

extension FacilityKindX on FacilityKind {
  String get label => switch (this) {
        FacilityKind.pemerintahan => 'Kantor OPD',
        FacilityKind.kesehatan => 'Kesehatan',
        FacilityKind.darurat => 'Darurat',
        FacilityKind.layananPublik => 'Layanan Publik',
      };

  IconData get icon => switch (this) {
        FacilityKind.pemerintahan => Icons.account_balance_rounded,
        FacilityKind.kesehatan => Icons.local_hospital_rounded,
        FacilityKind.darurat => Icons.emergency_rounded,
        FacilityKind.layananPublik => Icons.support_agent_rounded,
      };

  Color get color => switch (this) {
        FacilityKind.pemerintahan => const Color(0xFFFF7A2F),
        FacilityKind.kesehatan => const Color(0xFFE2558F),
        FacilityKind.darurat => const Color(0xFFF04438),
        FacilityKind.layananPublik => const Color(0xFF3D7BF7),
      };
}

class Office {
  final String id;
  final String name;
  final String opd;
  final String address;

  /// Nomor telepon resmi (bisa berisi lebih dari satu nomor).
  final String? phone;

  /// Situs resmi OPD/instansi.
  final String? website;

  /// Kata kunci untuk membuka Google Maps.
  final String mapsQuery;

  /// Koordinat asli lokasi kantor/fasilitas (jika tersedia).
  final double? latitude;
  final double? longitude;

  final FacilityKind kind;
  final String? description;

  /// Layanan/fasilitas utama yang tersedia.
  final List<String> services;

  /// Tampilkan pin lokasi di peta (untuk titik-titik utama agar tidak menumpuk).
  final bool showOnMap;

  const Office({
    required this.id,
    required this.name,
    required this.opd,
    required this.address,
    this.phone,
    this.website,
    required this.mapsQuery,
    this.latitude,
    this.longitude,
    this.kind = FacilityKind.pemerintahan,
    this.description,
    this.services = const [],
    this.showOnMap = false,
  });
}

/// Kontak penting resmi yang tercantum di situs Pemkab Karanganyar.
class OfficialContact {
  final String name;
  final String phone;
  final String description;

  const OfficialContact({
    required this.name,
    required this.phone,
    required this.description,
  });
}

/// Layanan/fasilitas publik yang tercantum di situs resmi Pemkab Karanganyar.
class PublicProgram {
  final String name;
  final String description;

  const PublicProgram({required this.name, required this.description});
}

class NewsItem {
  final String id;
  final String category;
  final String title;
  final String excerpt;
  final String date;
  final String body;
  final List<String> paragraphs;
  final Color accent;

  const NewsItem({
    required this.id,
    required this.category,
    required this.title,
    required this.excerpt,
    required this.date,
    required this.body,
    this.paragraphs = const [],
    this.accent = const Color(0xFFFF7733),
  });
}

class AgendaItem {
  final String id;
  final String title;
  final String place;
  final String time;
  final DateTime date;
  final String description;

  const AgendaItem({
    required this.id,
    required this.title,
    required this.place,
    required this.time,
    required this.date,
    required this.description,
  });
}

enum PortalCategory {
  opd,
  kecamatan,
  kelurahan,
  portal,
}

extension PortalCategoryX on PortalCategory {
  String get label => switch (this) {
        PortalCategory.opd => 'OPD',
        PortalCategory.kecamatan => 'Kecamatan',
        PortalCategory.kelurahan => 'Kelurahan',
        PortalCategory.portal => 'Portal',
      };
}

class PortalItem {
  final String name;
  final String description;
  final PortalCategory category;
  final String url;

  const PortalItem({
    required this.name,
    required this.description,
    required this.category,
    required this.url,
  });
}

class Complaint {
  final String id;
  final String username;
  final String name;
  final String category;
  final String location;
  final String message;
  final DateTime createdAt;
  final String status;

  const Complaint({
    required this.id,
    required this.username,
    required this.name,
    required this.category,
    required this.location,
    required this.message,
    required this.createdAt,
    this.status = 'Terkirim',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'name': name,
        'category': category,
        'location': location,
        'message': message,
        'createdAt': createdAt.toIso8601String(),
        'status': status,
      };

  factory Complaint.fromJson(Map<String, dynamic> json) => Complaint(
        id: json['id'] as String? ?? '',
        username: json['username'] as String? ?? '',
        name: json['name'] as String? ?? '',
        category: json['category'] as String? ?? 'Lainnya',
        location: json['location'] as String? ?? '',
        message: json['message'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
        status: json['status'] as String? ?? 'Terkirim',
      );
}

class UserAccount {
  final String fullName;
  final String username;
  final String email;
  final String phone;
  final String address;
  final DateTime birthDate;
  final String password;

  const UserAccount({
    required this.fullName,
    required this.username,
    required this.email,
    required this.phone,
    required this.address,
    required this.birthDate,
    required this.password,
  });

  String get firstName {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isEmpty ? fullName : parts.first;
  }

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'username': username,
        'email': email,
        'phone': phone,
        'address': address,
        'birthDate': birthDate.toIso8601String(),
        'password': password,
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) => UserAccount(
        fullName: json['fullName'] as String? ?? '',
        username: json['username'] as String? ?? '',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        address: json['address'] as String? ?? '',
        birthDate: DateTime.tryParse(json['birthDate'] as String? ?? '') ??
            DateTime(2000, 1, 1),
        password: json['password'] as String? ?? '',
      );
}
