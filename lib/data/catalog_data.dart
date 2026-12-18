import 'package:flutter/material.dart';

import '../models/models.dart';

// URL resmi (sumber: hasil wawancara Diskominfo).
const saktiUrl = 'https://sakti.karanganyarkab.go.id/';
const portalUrl = 'https://www.karanganyarkab.go.id/';
const daftarLayananUrl =
    'https://www.karanganyarkab.go.id/daftar-layanan-publik-perangkat-daerah-kabupaten-karanganyar/';
const ppidUrl = 'https://ppid.karanganyarkab.go.id/';

// TODO: ganti url layanan bertanda saktiUrl dengan URL resmi masing-masing
// aplikasi setelah dikonfirmasi ke Diskominfo.
// TODO: lengkapi `requirements` dan `steps` dari OPD terkait (data owner).
const services = <PublicService>[
  PublicService(
    id: 'paklay',
    name: 'Paklay Komplit',
    subtitle: 'Layanan administrasi kependudukan',
    opd: 'Disdukcapil',
    category: ServiceCategory.kependudukan,
    description:
        'Paklay Komplit Disdukcapil Karanganyar: layanan kependudukan dan pencatatan sipil secara daring.',
    url: 'https://paklay-komplit.disdukcapil.karanganyarkab.go.id/',
    keywords: [
      'ktp',
      'kk',
      'kartu keluarga',
      'akta',
      'kelahiran',
      'pindah',
      'kia'
    ],
    popular: true,
  ),
  PublicService(
    id: 'simpel',
    name: 'SIMPEL',
    subtitle: 'Sistem Informasi Pelayanan Elektronik',
    opd: 'DPMPTSP',
    category: ServiceCategory.perizinan,
    description:
        'Layanan perizinan elektronik Kabupaten Karanganyar melalui Dinas Penanaman Modal dan Pelayanan Terpadu Satu Pintu.',
    url: 'https://simpel.karanganyarkab.go.id/',
    keywords: ['izin', 'usaha', 'imb', 'pbg', 'nib', 'umkm'],
    popular: true,
  ),
  PublicService(
    id: 'sapamas',
    name: 'SAPAMAS GESIT',
    subtitle: 'Aduan publik & aspirasi masyarakat',
    opd: 'Pemkab Karanganyar',
    category: ServiceCategory.pengaduan,
    description:
        'Sistem Aduan Publik dan Aspirasi Masyarakat Karanganyar. Sampaikan keluhan atau aspirasi Anda kepada pemerintah daerah.',
    url: saktiUrl,
    keywords: ['aduan', 'lapor', 'keluhan', 'aspirasi', 'jalan rusak'],
    popular: true,
  ),
  PublicService(
    id: 'pajak',
    name: 'Pajak & Retribusi Daerah',
    subtitle: 'Informasi layanan perpajakan daerah',
    opd: 'BKD',
    category: ServiceCategory.pajak,
    description:
        'Informasi layanan pajak dan retribusi daerah. Lihat daftar layanan publik resmi untuk kanal yang tersedia.',
    url: daftarLayananUrl,
    keywords: ['pajak', 'pbb', 'retribusi', 'bphtb', 'bkd'],
    popular: true,
  ),
  PublicService(
    id: 'kesehatan',
    name: 'Layanan Kesehatan',
    subtitle: 'Informasi layanan Dinas Kesehatan',
    opd: 'Dinkes',
    category: ServiceCategory.kesehatan,
    description:
        'Informasi layanan kesehatan masyarakat. Lihat daftar layanan publik resmi untuk kanal yang tersedia.',
    url: daftarLayananUrl,
    keywords: ['puskesmas', 'rumah sakit', 'bpjs', 'imunisasi', 'sehat'],
  ),
  PublicService(
    id: 'lareimud',
    name: 'LAREIMUD',
    subtitle: 'Layanan Reklame Informatif dan Mudah',
    opd: 'Pemkab Karanganyar',
    category: ServiceCategory.perizinan,
    description: 'Aplikasi layanan reklame informatif dan mudah.',
    url: saktiUrl,
    keywords: ['reklame', 'iklan', 'baliho'],
  ),
  PublicService(
    id: 'sambernyawa',
    name: 'Sambernyawa',
    subtitle: 'Computer Security Incident Response Team',
    opd: 'Diskominfo',
    category: ServiceCategory.pengaduan,
    description:
        'Pelaporan kerentanan dan celah keamanan platform *.karanganyarkab.go.id.',
    url: saktiUrl,
    keywords: ['keamanan', 'siber', 'csirt', 'hack', 'celah'],
  ),
  PublicService(
    id: 'apik',
    name: 'APIK',
    subtitle: 'Aplikasi Permohonan Informasi Karanganyar',
    opd: 'Diskominfo',
    category: ServiceCategory.pemerintahan,
    description:
        'Ajukan permohonan informasi publik kepada Pemkab Karanganyar.',
    url: saktiUrl,
    keywords: ['informasi publik', 'ppid', 'permohonan'],
  ),
  PublicService(
    id: 'mantap',
    name: 'MANTAP',
    subtitle: 'Monitoring Aplikasi Terpadu Pemerintahan',
    opd: 'Diskominfo',
    category: ServiceCategory.pemerintahan,
    description: 'Monitoring aplikasi terpadu pemerintahan Karanganyar.',
    url: saktiUrl,
    keywords: ['monitoring', 'aplikasi'],
  ),
  PublicService(
    id: 'tamu',
    name: 'Tamu',
    subtitle: 'Kunjungan Kerja Pemerintah Kabupaten',
    opd: 'Pemkab Karanganyar',
    category: ServiceCategory.pemerintahan,
    description:
        'Pendaftaran kunjungan kerja ke Pemerintah Kabupaten Karanganyar.',
    url: saktiUrl,
    keywords: ['kunjungan', 'studi banding', 'tamu'],
  ),
  PublicService(
    id: 'pengenkolakpete',
    name: 'Pengen Kolak Pete',
    subtitle: 'Kolaborasi dan inovasi layanan',
    opd: 'Pemkab Karanganyar',
    category: ServiceCategory.pemerintahan,
    description: 'Layanan bantuan untuk memfasilitasi kolaborasi dan inovasi.',
    url: saktiUrl,
    keywords: ['inovasi', 'kolaborasi', 'bantuan'],
  ),
];

// Data alamat, nomor telepon, dan koordinat mengacu pada situs resmi
// Pemerintah Kabupaten Karanganyar (www.karanganyarkab.go.id), halaman
// Organisasi Perangkat Daerah, Profil Kabupaten, dan Daftar Layanan Publik.
const offices = <Office>[
  Office(
    id: 'setda',
    name: 'Pemerintah Kabupaten Karanganyar (Sekretariat Daerah)',
    opd: 'Setda',
    address: 'Jl. Lawu No. 385B, Karanganyar, Jawa Tengah 57712',
    phone: '(0271) 495039',
    website: 'https://setda.karanganyarkab.go.id/',
    mapsQuery: 'Sekretariat Daerah Kabupaten Karanganyar',
    latitude: -7.5965373,
    longitude: 110.9396824,
    kind: FacilityKind.pemerintahan,
    description:
        'Kantor Pemerintah Kabupaten Karanganyar. Faksimili (0271) 495590.',
    services: ['Kantor Bupati & Sekretariat Daerah'],
    showOnMap: true,
  ),
  Office(
    id: 'diskominfo',
    name: 'Dinas Komunikasi dan Informatika',
    opd: 'Diskominfo',
    address: 'Jl. Lawu No. 385B, Badran Asri, Cangakan, Karanganyar 57715',
    phone: '(0271) 495039 ext. 239',
    website: 'https://diskominfo.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Komunikasi dan Informatika Kabupaten Karanganyar',
    latitude: -7.5959285,
    longitude: 110.940048,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'disdukcapil',
    name: 'Dinas Kependudukan dan Pencatatan Sipil',
    opd: 'Disdukcapil',
    address:
        'Komplek Perkantoran Cangakan, Jl. Kapten Mulyadi, Manggung, Cangakan, Karanganyar 57712',
    phone: '(0271) 495035',
    website: 'https://disdukcapil.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Kependudukan dan Pencatatan Sipil Kabupaten Karanganyar',
    latitude: -7.5940636,
    longitude: 110.9304557,
    kind: FacilityKind.pemerintahan,
    showOnMap: true,
  ),
  Office(
    id: 'dpmptsp',
    name: 'Dinas Penanaman Modal dan Pelayanan Terpadu Satu Pintu',
    opd: 'DPMPTSP',
    address: 'Jl. Lawu No. 40, Karanganyar, Jawa Tengah 57711',
    phone: '(0271) 495269',
    website: 'https://dpmptsp.karanganyarkab.go.id/',
    mapsQuery:
        'Dinas Penanaman Modal dan Pelayanan Terpadu Satu Pintu Kabupaten Karanganyar',
    latitude: -7.5983164,
    longitude: 110.9517114,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dinkes',
    name: 'Dinas Kesehatan',
    opd: 'Dinkes',
    address: 'Jl. Lawu No. 168, Tegalgede, Karanganyar, Jawa Tengah 57714',
    phone: '(0271) 495059',
    website: 'https://dinkes.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Kesehatan Kabupaten Karanganyar',
    latitude: -7.599239,
    longitude: 110.9589238,
    kind: FacilityKind.pemerintahan,
    showOnMap: true,
  ),
  Office(
    id: 'bkd',
    name: 'Badan Keuangan Daerah',
    opd: 'BKD',
    address: 'Jl. KH. Wachid Hasyim No. 2, Dompon, Karanganyar 57713',
    phone: '(0271) 495066',
    website: 'https://bkd.karanganyarkab.go.id/',
    mapsQuery: 'BKD Karanganyar',
    latitude: -7.5971146,
    longitude: 110.9469312,
    kind: FacilityKind.pemerintahan,
    showOnMap: true,
  ),
  Office(
    id: 'satpolpp',
    name: 'Satuan Polisi Pamong Praja',
    opd: 'Satpol PP',
    address:
        'Komplek Perkantoran, Jl. Sriwijaya No. 1, Badran Asri, Cangakan, Karanganyar 57712',
    phone: '(0271) 494231',
    website: 'https://satpolpp.karanganyarkab.go.id/',
    mapsQuery: 'Satpol PP Kabupaten Karanganyar',
    latitude: -7.594579,
    longitude: 110.9414415,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'bkpsdm',
    name: 'Badan Kepegawaian dan Pengembangan Sumber Daya Manusia',
    opd: 'BKPSDM',
    address:
        'Komplek Perkantoran, Jl. Majapahit, Badran Asri, Cangakan, Karanganyar 57716',
    phone: '(0271) 495194',
    website: 'https://bkpsdm.karanganyarkab.go.id/',
    mapsQuery: 'BKPSDM Kabupaten Karanganyar',
    latitude: -7.5957962,
    longitude: 110.9406342,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'bapperida',
    name: 'Badan Perencanaan Pembangunan, Riset, dan Inovasi Daerah',
    opd: 'Bapperida',
    address: 'Komplek Perkantoran, Badran Asri, Cangakan, Karanganyar 57713',
    phone: '(0271) 495179',
    website: 'https://bapperida.karanganyarkab.go.id/',
    mapsQuery: 'Bapperida Kabupaten Karanganyar',
    latitude: -7.5949947,
    longitude: 110.940682,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'disdikbud',
    name: 'Dinas Pendidikan dan Kebudayaan',
    opd: 'Disdikbud',
    address:
        'Jl. Lawu Badranasri No. 425, Cangakan Timur, Cangakan, Karanganyar 57716',
    phone: '(0271) 495041',
    website: 'https://disdikbud.karanganyarkab.go.id/',
    mapsQuery: 'Disdikbud Karanganyar',
    latitude: -7.5942612,
    longitude: 110.9428105,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dpupr',
    name: 'Dinas Pekerjaan Umum dan Perumahan Rakyat',
    opd: 'DPUPR',
    address: 'Komplek Perkantoran Cangakan, Karanganyar, Jawa Tengah 57712',
    phone: '(0271) 495007',
    website: 'https://dpupr.karanganyarkab.go.id/',
    mapsQuery:
        'Dinas Pekerjaan Umum dan Perumahan Rakyat Kabupaten Karanganyar',
    latitude: -7.59489,
    longitude: 110.9426677,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'disdagperinaker',
    name: 'Dinas Perdagangan, Perindustrian, dan Tenaga Kerja',
    opd: 'Disdagperinaker',
    address: 'Komplek Perkantoran, Badran Asri, Cangakan, Karanganyar 57716',
    phone: '(0271) 495024, 495193, 495048',
    website: 'https://disdagperinaker.karanganyarkab.go.id/',
    mapsQuery:
        'Dinas Perdagangan Perindustrian dan Tenaga Kerja Kabupaten Karanganyar',
    latitude: -7.5952974,
    longitude: 110.9423051,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dp3appkb',
    name:
        'Dinas Pemberdayaan Perempuan, Perlindungan Anak, Pengendalian Penduduk dan KB',
    opd: 'DP3APPKB',
    address: 'Jl. Lawu No. 167, Tegalgede, Karanganyar, Jawa Tengah 57714',
    phone: '(0271) 495063',
    website: 'https://dp3appkb.karanganyarkab.go.id/',
    mapsQuery: 'DP3APPKB Karanganyar',
    latitude: -7.5994725,
    longitude: 110.9593429,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dlh',
    name: 'Dinas Lingkungan Hidup',
    opd: 'DLH',
    address:
        'Jl. Lawu No. 204, Tegalasri, Bejen, Karanganyar, Jawa Tengah 57716',
    phone: '(0271) 495149',
    website: 'https://dlh.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Lingkungan Hidup Kabupaten Karanganyar',
    latitude: -7.5992213,
    longitude: 110.9608211,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dispertanpp',
    name: 'Dinas Pertanian, Pangan, dan Perikanan',
    opd: 'Dispertan PP',
    address:
        'Komplek Perkantoran, Jl. Majapahit No. 1, Badran Asri, Cangakan, Karanganyar 57712',
    phone: '(0271) 495142, 494801',
    website: 'https://dispertanpp.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Pertanian Pangan dan Perikanan Karanganyar',
    latitude: -7.5962927,
    longitude: 110.9404101,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dispermades',
    name: 'Dinas Pemberdayaan Masyarakat dan Desa',
    opd: 'Dispermades',
    address: 'Komplek Perkantoran, Badran Asri, Cangakan, Karanganyar 57712',
    phone: '(0271) 495591',
    website: 'https://dispermades.karanganyarkab.go.id/',
    mapsQuery: 'Dispermades Kabupaten Karanganyar',
    latitude: -7.5960495,
    longitude: 110.9427892,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'disparpora',
    name: 'Dinas Pariwisata, Pemuda, dan Olahraga',
    opd: 'Disparpora',
    address: 'Komplek Perkantoran, Badran Asri, Cangakan, Karanganyar 57716',
    phone: '(0271) 495439',
    website: 'https://disparpora.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Pariwisata Pemuda dan Olahraga Kabupaten Karanganyar',
    latitude: -7.5944952,
    longitude: 110.9418641,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dishub',
    name: 'Dinas Perhubungan',
    opd: 'Dishub',
    address:
        'Jl. Nyi Ageng Karang No. 1, Dompon, Karanganyar, Jawa Tengah 57711',
    phone: '(0271) 495141',
    website: 'https://dishub.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Perhubungan Kabupaten Karanganyar',
    latitude: -7.597796,
    longitude: 110.949886,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dinsos',
    name: 'Dinas Sosial',
    opd: 'Dinsos',
    address:
        'Komplek Perkantoran Cangakan, Manggung, Cangakan, Karanganyar 57716',
    phone: '(0271) 495031',
    website: 'https://dinsos.karanganyarkab.go.id/',
    mapsQuery: 'Dinas Sosial Kabupaten Karanganyar',
    latitude: -7.5928371,
    longitude: 110.9286825,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'diskarpus',
    name: 'Dinas Kearsipan dan Perpustakaan',
    opd: 'Diskarpus',
    address:
        'Komplek Perkantoran Cangakan, Jl. Lawu No. 83, Badran Asri, Cangakan, Karanganyar 57712',
    phone: '(0271) 495632',
    website: 'https://disarpus.karanganyarkab.go.id/',
    mapsQuery: 'Perpustakaan Umum Daerah Kabupaten Karanganyar',
    latitude: -7.5945799,
    longitude: 110.9422012,
    kind: FacilityKind.pemerintahan,
    description:
        'Layanan kearsipan daerah dan perpustakaan, termasuk E-PUSDA Karanganyar.',
  ),
  Office(
    id: 'diskuktrans',
    name:
        'Dinas Koperasi, Usaha Kecil, Transmigrasi, Energi dan Sumber Daya Mineral',
    opd: 'Diskuktrans ESDM',
    address: 'Karanganyar, Jawa Tengah 57711',
    website: 'https://diskuktransesdm.karanganyarkab.go.id/',
    mapsQuery:
        'Dinas Koperasi Usaha Kecil Transmigrasi Energi dan Sumber Daya Mineral Kabupaten Karanganyar',
    latitude: -7.5980422,
    longitude: 110.9518168,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'kesbangpol',
    name: 'Badan Kesatuan Bangsa dan Politik',
    opd: 'Kesbangpol',
    address: 'Komplek Perkantoran, Badran Asri, Cangakan, Karanganyar 57716',
    phone: '(0271) 495038',
    website: 'https://kesbangpol.karanganyarkab.go.id/',
    mapsQuery: 'Kesbangpol Kabupaten Karanganyar',
    latitude: -7.5950813,
    longitude: 110.9409774,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'inspektorat',
    name: 'Inspektorat Daerah',
    opd: 'Inspektorat',
    address: 'Jl. KH. Samanhudi, Badran Asri, Cangakan, Karanganyar 57712',
    phone: '(0271) 495176',
    website: 'https://inspektorat.karanganyarkab.go.id/',
    mapsQuery: 'Inspektorat Daerah Kabupaten Karanganyar',
    latitude: -7.595083,
    longitude: 110.941532,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'dprd',
    name: 'Dewan Perwakilan Rakyat Daerah (DPRD)',
    opd: 'DPRD',
    address:
        'Jl. Lawu No. 85, Tegalasri, Bejen, Karanganyar, Jawa Tengah 57714',
    phone: '(0271) 495722',
    mapsQuery: 'DPRD Kabupaten Karanganyar',
    latitude: -7.5983799,
    longitude: 110.9587297,
    kind: FacilityKind.pemerintahan,
  ),
  Office(
    id: 'bpbd',
    name: 'Badan Penanggulangan Bencana Daerah (BPBD)',
    opd: 'BPBD',
    address:
        'Jl. Mayjen Yudomo SHD, Bibis, Jungke, Karanganyar, Jawa Tengah 57713',
    phone: '(0271) 495997',
    website: 'https://bpbd.karanganyarkab.go.id/',
    mapsQuery: 'BPBD Kabupaten Karanganyar',
    latitude: -7.6050694,
    longitude: 110.9486804,
    kind: FacilityKind.darurat,
    description: 'Hotline TRC BPBD: 0811-2637-243.',
    services: ['Penanggulangan bencana', 'Hotline TRC 0811-2637-243'],
    showOnMap: true,
  ),
  Office(
    id: 'rsud',
    name: 'RSUD Kartini Karanganyar',
    opd: 'RSUD',
    address:
        'Jl. Yos Sudarso, Jengglong, Bejen, Karanganyar, Jawa Tengah 57716',
    phone: '0812-2777-9709',
    mapsQuery: 'RSUD Kartini Karanganyar',
    latitude: -7.5911681,
    longitude: 110.9500342,
    kind: FacilityKind.kesehatan,
    description:
        'Rumah sakit umum daerah Kabupaten Karanganyar. Layanan darurat RSUD: 0812-2777-9709.',
    showOnMap: true,
  ),
  Office(
    id: 'rs-jati-husada',
    name: 'RSU Jati Husada Karanganyar',
    opd: 'RS Jati Husada',
    address:
        'Jl. Raya Solo–Tawangmangu Km. 10, Jaten, Karanganyar, Jawa Tengah 57731',
    phone: '(0271) 821910, 821911',
    mapsQuery: 'RS Jati Husada Karanganyar',
    latitude: -7.584145,
    longitude: 110.9128538,
    kind: FacilityKind.kesehatan,
  ),
  Office(
    id: 'mpp',
    name: 'Mal Pelayanan Publik (MPP) Karanganyar',
    opd: 'MPP',
    address:
        'Jl. Mayjen Yudomo SHD (Lingkar Selatan), Lalung, Karanganyar, Jawa Tengah 57716',
    mapsQuery: 'Mal Pelayanan Publik Kabupaten Karanganyar',
    latitude: -7.6131147,
    longitude: 110.9481105,
    kind: FacilityKind.layananPublik,
    description:
        'Pelayanan publik seluruh Kabupaten Karanganyar melalui satu pintu.',
    services: ['Pelayanan publik satu pintu'],
    showOnMap: true,
  ),
  Office(
    id: 'damkar',
    name: 'Dinas Pemadam Kebakaran (Damkar)',
    opd: 'Damkar',
    address:
        'Komplek Perkantoran, Jl. Sriwijaya No. 1, Mandungan, Cangakan, Karanganyar 57713',
    phone: '(0271) 495113, (0271) 494231',
    mapsQuery: 'Damkar Karanganyar',
    latitude: -7.5946866,
    longitude: 110.9416506,
    kind: FacilityKind.darurat,
    description:
        'Layanan penyelamatan kebakaran, penyelamatan hewan, dan lain-lain. WhatsApp 0899-3800-113.',
    services: ['Pemadaman kebakaran', 'Penyelamatan hewan'],
  ),
  Office(
    id: 'polres',
    name: 'Polres Karanganyar',
    opd: 'Polres',
    address: 'Jl. Lawu No. 3, Bibis, Jungke, Karanganyar, Jawa Tengah 57713',
    phone: '08511 7266 110',
    mapsQuery: 'Polres Karanganyar',
    latitude: -7.5957017,
    longitude: 110.9460373,
    kind: FacilityKind.darurat,
    description: 'Kepolisian Resor Karanganyar. Hotline: 08511 7266 110.',
  ),
  Office(
    id: 'alun-alun',
    name: 'Alun-alun Karanganyar',
    opd: 'Ruang Publik',
    address: 'Badran Asri, Alun-alun, Karanganyar, Jawa Tengah 57722',
    mapsQuery: 'Alun-alun Karanganyar',
    latitude: -7.5948238,
    longitude: 110.9399283,
    kind: FacilityKind.layananPublik,
    description:
        'Ruang publik dan pusat kegiatan masyarakat Kabupaten Karanganyar.',
  ),
];

/// Kontak penting yang tercantum di situs resmi Pemkab Karanganyar.
const officialContacts = <OfficialContact>[
  OfficialContact(
    name: 'SAPAMAS (Aduan Masyarakat)',
    phone: '0811-262-9999',
    description: 'Kanal aduan layanan publik Pemkab Karanganyar via WhatsApp',
  ),
  OfficialContact(
    name: 'RSUD Karanganyar',
    phone: '0812-2777-9709',
    description: 'Layanan darurat rumah sakit daerah',
  ),
  OfficialContact(
    name: 'RS Jati Husada',
    phone: '(0271) 821910, 821911',
    description: 'Rumah sakit di Jaten, Karanganyar',
  ),
  OfficialContact(
    name: 'Hotline TRC BPBD',
    phone: '0811-2637-243',
    description: 'Penanggulangan bencana daerah',
  ),
  OfficialContact(
    name: 'Pemadam Kebakaran',
    phone: '0899-3800-113',
    description: 'Layanan Damkar (0271) 495113, (0271) 494231',
  ),
  OfficialContact(
    name: 'Posko PMI',
    phone: '0813-2572-9080',
    description: 'Palang Merah Indonesia Kabupaten Karanganyar',
  ),
  OfficialContact(
    name: 'Polres Karanganyar',
    phone: '08511 7266 110',
    description: 'Kepolisian Resor Karanganyar',
  ),
  OfficialContact(
    name: 'PDAM Karanganyar',
    phone: '0895-2842-7027',
    description: 'Layanan air bersih daerah',
  ),
  OfficialContact(
    name: 'PLN',
    phone: '0858-6834-1043',
    description: 'Layanan kelistrikan / aplikasi PLN Mobile',
  ),
  OfficialContact(
    name: 'Baznas Karanganyar',
    phone: '0812-9145-258',
    description: 'Badan Amil Zakat Nasional Kabupaten Karanganyar',
  ),
  OfficialContact(
    name: 'BPN Karanganyar',
    phone: '0811-1068-0000',
    description: 'Kantor Pertanahan Kabupaten Karanganyar',
  ),
];

/// Fasilitas dan layanan publik yang tercantum di halaman resmi
/// "Daftar Layanan Publik Perangkat Daerah Kabupaten Karanganyar".
const officialPrograms = <PublicProgram>[
  PublicProgram(
    name: 'Mall Pelayanan Publik (MPP)',
    description:
        'Pelayanan publik seluruh Kabupaten Karanganyar melalui satu pintu.',
  ),
  PublicProgram(
    name: 'Layanan Pemadam Kebakaran (Damkar)',
    description:
        'Penyelamatan kebakaran, penyelamatan hewan, dan lain-lain. Telepon (0271) 495113, (0271) 494231, WhatsApp 0899-3800-113.',
  ),
  PublicProgram(
    name: 'Layanan Sedot Tinja',
    description: 'Layanan sedot tinja untuk masyarakat umum.',
  ),
  PublicProgram(
    name: 'Layanan Pengangkutan Sampah',
    description:
        'Pengangkutan dan pengelolaan sampah oleh Dinas Lingkungan Hidup.',
  ),
  PublicProgram(
    name: 'Pusat Pelayanan Terpadu Pemberdayaan Perempuan dan Anak',
    description:
        'Pendampingan hukum, konseling, layanan medis, pemulihan psikologis, dan konseling keluarga.',
  ),
  PublicProgram(
    name: 'SIPANDU',
    description: 'Sistem pengaduan lingkungan hidup.',
  ),
  PublicProgram(
    name: 'PAKLAY (Paket Layanan Komplit)',
    description:
        'Layanan online administrasi kependudukan: KK, KTP, surat kematian, KIA, dan lainnya.',
  ),
  PublicProgram(
    name: 'JEBOL DOMPET',
    description:
        'Layanan jemput bola perekaman e-KTP bagi disabilitas, ODGJ, lansia, dan kelompok rentan.',
  ),
  PublicProgram(
    name: 'TEMANKOS',
    description: 'Layanan permohonan bantuan peralatan disabilitas.',
  ),
  PublicProgram(
    name: 'E-PUSDA Karanganyar',
    description: 'Layanan online Perpustakaan Daerah.',
  ),
  PublicProgram(
    name: 'SIBANTER',
    description: 'Uji KIR online Dinas Perhubungan.',
  ),
  PublicProgram(
    name: 'GISHUB',
    description:
        'Sistem Informasi Geografis Dinas Perhubungan Kabupaten Karanganyar.',
  ),
  PublicProgram(
    name: 'SiPP PAKDE',
    description: 'Portal pelayanan pajak daerah Kabupaten Karanganyar.',
  ),
  PublicProgram(
    name: 'Layanan Reward PTN',
    description:
        'Beasiswa bagi mahasiswa Karanganyar yang masuk PTN sesuai kriteria.',
  ),
  PublicProgram(
    name: 'Persetujuan Usaha Pariwisata',
    description: 'Layanan persetujuan usaha pariwisata Disparpora.',
  ),
  PublicProgram(
    name: 'Ijin Peminjaman Sarana Olahraga',
    description:
        'Peminjaman fasilitas dan gedung pemerintah Dinas Pariwisata, Pemuda, dan Olahraga.',
  ),
  PublicProgram(
    name: 'Rekomendasi Penelitian/Survey Mahasiswa',
    description: 'Rekomendasi penelitian dan survei mahasiswa dari Bapperida.',
  ),
];

const newsItems = <NewsItem>[
  NewsItem(
    id: 'jambore-2026',
    category: 'Karanganyar',
    title:
        'Lepas Kontingen Jambore Nasional 2026, Ketua Kwarcab Karanganyar Tekankan Kedisiplinan',
    excerpt:
        'Sebanyak 32 anggota Pramuka perwakilan Kabupaten Karanganyar dilepas untuk mengikuti Jambore Nasional 2026.',
    date: '6 Agustus 2026',
    body:
        'Pemerintah Kabupaten Karanganyar melepas kontingen Gerakan Pramuka Kwartir Cabang Karanganyar untuk mengikuti Jambore Nasional 2026.',
    paragraphs: [
      'Kegiatan pelepasan berlangsung di halaman Pendopo Kabupaten Karanganyar dan dihadiri oleh jajaran Forkopimda, pengurus Kwarcab, serta orang tua peserta.',
      'Ketua Kwarcab Karanganyar menekankan pentingnya kedisiplinan, kemandirian, dan semangat kebersamaan selama mengikuti kegiatan di tingkat nasional.',
      'Kontingen Karanganyar terdiri atas 32 anggota penggalang dan penegak yang telah melalui seleksi di tingkat kecamatan.',
    ],
    accent: Color(0xFFFF7733),
  ),
  NewsItem(
    id: 'pasar-murah',
    category: 'Ekonomi',
    title: 'Kendalikan Inflasi, Pemkab Karanganyar Gelar Operasi Pasar Murah',
    excerpt:
        'Operasi pasar menyediakan beras, minyak, dan gula dengan harga di bawah pasar di 17 kecamatan.',
    date: '4 Agustus 2026',
    body:
        'Dalam rangka menjaga daya beli masyarakat, Pemkab Karanganyar menggelar operasi pasar murah secara bergilir.',
    paragraphs: [
      'Operasi pasar menyediakan komoditas pokok seperti beras, minyak goreng, gula pasir, dan telur dengan harga terjangkau.',
      'Kegiatan menyasar 17 kecamatan dengan prioritas wilayah yang memiliki angka inflasi tertinggi.',
      'Masyarakat diimbau membeli sesuai kebutuhan dan tidak melakukan penimbunan.',
    ],
    accent: Color(0xFF2FA36B),
  ),
  NewsItem(
    id: 'layak-anak',
    category: 'Prestasi',
    title: 'Karanganyar Raih Penghargaan Kabupaten Layak Anak Tahun 2026',
    excerpt:
        'Penghargaan diberikan atas komitmen pemenuhan hak anak dan penguatan layanan ramah anak.',
    date: '1 Agustus 2026',
    body:
        'Kabupaten Karanganyar kembali menerima penghargaan Kabupaten Layak Anak tingkat nasional.',
    paragraphs: [
      'Penilaian mencakup pemenuhan hak sipil, kesehatan, pendidikan, dan perlindungan khusus anak.',
      'Pemkab Karanganyar terus mendorong penguatan puskesmas ramah anak dan ruang bermain di ruang publik.',
      'Penghargaan menjadi motivasi untuk meningkatkan kualitas layanan bagi anak dan keluarga.',
    ],
    accent: Color(0xFF7A5AF8),
  ),
  NewsItem(
    id: 'sakti-digital',
    category: 'Pemerintahan',
    title: 'Perkuat Layanan Digital, SAKTI Karanganyar Terus Dikembangkan',
    excerpt:
        'Satu akun untuk semua layanan OPD, SAKTI hadir untuk mempermudah akses masyarakat.',
    date: '28 Juli 2026',
    body:
        'Diskominfo Karanganyar terus mengembangkan portal SAKTI sebagai gerbang layanan digital terpadu.',
    paragraphs: [
      'SAKTI memungkinkan masyarakat mengakses berbagai layanan perangkat daerah dengan satu akun.',
      'Pengembangan diarahkan pada integrasi data, kemudahan antarmuka, dan keamanan informasi.',
      'Masyarakat dapat memberikan masukan melalui kanal aduan resmi yang tersedia.',
    ],
    accent: Color(0xFF3D7BF7),
  ),
];

final agendaItems = <AgendaItem>[
  AgendaItem(
    id: 'rakorpim',
    title: 'Rapat Koordinasi Pimpinan Daerah',
    place: 'Pendopo Kabupaten Karanganyar',
    time: '08.00 WIB',
    date: DateTime(2026, 8, 10),
    description:
        'Rapat koordinasi pimpinan daerah membahas evaluasi program dan percepatan realisasi anggaran.',
  ),
  AgendaItem(
    id: 'musrenbang',
    title: 'Musrenbang Tingkat Kecamatan',
    place: 'Aula Kecamatan Jaten',
    time: '09.00 WIB',
    date: DateTime(2026, 8, 12),
    description:
        'Musyawarah perencanaan pembangunan untuk menjaring usulan prioritas masyarakat.',
  ),
  AgendaItem(
    id: 'kunjungan',
    title: 'Kunjungan Kerja Gubernur Jawa Tengah',
    place: 'Kantor Bupati Karanganyar',
    time: '10.30 WIB',
    date: DateTime(2026, 8, 18),
    description:
        'Kunjungan kerja dalam rangka monitoring pembangunan dan layanan publik.',
  ),
  AgendaItem(
    id: 'halal-bihalal',
    title: 'Silaturahmi Forkopimda & OPD',
    place: 'Pendopo Kabupaten Karanganyar',
    time: '13.00 WIB',
    date: DateTime(2026, 9, 2),
    description:
        'Silaturahmi bersama jajaran forkopimda, perangkat daerah, dan tokoh masyarakat.',
  ),
];

const portalItems = <PortalItem>[
  PortalItem(
    name: 'Dinas Komunikasi dan Informatika',
    description: 'Informasi publik & layanan keterbukaan informasi',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Dinas Kependudukan dan Pencatatan Sipil',
    description: 'Administrasi kependudukan & pencatatan sipil',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Dinas Penanaman Modal dan PTSP',
    description: 'Perizinan dan pelayanan terpadu satu pintu',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Dinas Kesehatan',
    description: 'Informasi layanan kesehatan masyarakat',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Dinas Pendidikan dan Kebudayaan',
    description: 'Layanan pendidikan dasar dan kebudayaan',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Dinas Sosial',
    description: 'Bantuan sosial dan pemberdayaan masyarakat',
    category: PortalCategory.opd,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kecamatan Jaten',
    description: 'Layanan administrasi tingkat kecamatan',
    category: PortalCategory.kecamatan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kecamatan Karanganyar',
    description: 'Layanan administrasi tingkat kecamatan',
    category: PortalCategory.kecamatan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kecamatan Tawangmangu',
    description: 'Layanan administrasi tingkat kecamatan',
    category: PortalCategory.kecamatan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kecamatan Colomadu',
    description: 'Layanan administrasi tingkat kecamatan',
    category: PortalCategory.kecamatan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kelurahan Karanganyar',
    description: 'Layanan administrasi tingkat kelurahan',
    category: PortalCategory.kelurahan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kelurahan Bejen',
    description: 'Layanan administrasi tingkat kelurahan',
    category: PortalCategory.kelurahan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Kelurahan Lalung',
    description: 'Layanan administrasi tingkat kelurahan',
    category: PortalCategory.kelurahan,
    url: portalUrl,
  ),
  PortalItem(
    name: 'Portal Resmi Pemkab Karanganyar',
    description: 'Berita, profil, dan informasi pemerintahan',
    category: PortalCategory.portal,
    url: portalUrl,
  ),
  PortalItem(
    name: 'SAKTI Karanganyar',
    description: 'Satu akun untuk semua layanan digital OPD',
    category: PortalCategory.portal,
    url: saktiUrl,
  ),
  PortalItem(
    name: 'PPID Karanganyar',
    description: 'Keterbukaan informasi publik',
    category: PortalCategory.portal,
    url: portalUrl,
  ),
];
