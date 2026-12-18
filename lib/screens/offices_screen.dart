import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/catalog_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils.dart';
import '../widgets/common.dart';

/// Peta dan fasilitas Kabupaten Karanganyar.
///
/// Peta memakai gambar statis hasil gabungan tile Esri World Street Map.
/// Titik fasilitas diproyeksikan dengan rumus Web Mercator sehingga posisi
/// pin sesuai koordinat asli masing-masing kantor/instansi.
class OfficesScreen extends StatefulWidget {
  final List<Office> offices;

  const OfficesScreen({super.key, required this.offices});

  @override
  State<OfficesScreen> createState() => _OfficesScreenState();
}

class _OfficesScreenState extends State<OfficesScreen> {
  static const _mapAsset = 'assets/map/karanganyar_map.jpg';
  static const _mapWidth = 1280.0;
  static const _mapHeight = 960.0;
  static const _mapZoom = 15;
  static const _originTileX = 26480;
  static const _originTileY = 17076;
  static const _originOffsetY = 32.0;
  static const _pinSize = 30.0;

  final _search = TextEditingController();
  String _q = '';
  FacilityKind? _filter;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Office> get _filtered {
    final q = _q.trim().toLowerCase();
    return widget.offices.where((o) {
      if (_filter != null && o.kind != _filter) return false;
      if (q.isEmpty) return true;
      final haystack = [
        o.name,
        o.opd,
        o.address,
        o.phone ?? '',
        o.description ?? '',
        o.kind.label,
        ...o.services,
      ].join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  Offset _project(double latitude, double longitude) {
    final worldSize = 256.0 * math.pow(2, _mapZoom);
    final x = (longitude + 180) / 360 * worldSize - _originTileX * 256.0;
    final latRad = latitude * math.pi / 180;
    final y =
        (1 - math.log(math.tan(latRad) + 1 / math.cos(latRad)) / math.pi) /
                2 *
                worldSize -
            (_originTileY * 256.0 + _originOffsetY);
    return Offset(x.toDouble(), y.toDouble());
  }

  Future<void> _showOfficeSheet(Office office) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _OfficeSheet(office: office),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldColor = isDark ? cs.surface : Colors.white;
    final fieldText = isDark ? cs.onSurface : AppColors.ink;
    final fieldHint = isDark ? cs.onSurfaceVariant : AppColors.inkMuted;
    final items = _filtered;
    final markers = items
        .where((o) => o.showOnMap && o.latitude != null && o.longitude != null)
        .toList();

    return Scaffold(
      backgroundColor: isDark ? null : AppColors.bg,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          GradientHeader(
            showBack: true,
            title: 'Peta dan Fasilitas',
            subtitle:
                'Kantor OPD, fasilitas kesehatan, layanan darurat, dan layanan publik resmi Kabupaten Karanganyar.',
            child: Material(
              color: fieldColor,
              borderRadius: BorderRadius.circular(14),
              child: TextField(
                controller: _search,
                onChanged: (v) => setState(() => _q = v),
                textInputAction: TextInputAction.search,
                style: TextStyle(
                  fontSize: 13.5,
                  color: fieldText,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  filled: false,
                  hintText: 'Cari kantor, fasilitas, atau layanan',
                  hintStyle: TextStyle(
                    color: fieldHint,
                    fontSize: 12.5,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: fieldHint,
                    size: 20,
                  ),
                  prefixIconConstraints:
                      const BoxConstraints(minWidth: 42, minHeight: 42),
                  suffixIcon: _q.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _search.clear();
                            setState(() => _q = '');
                          },
                          tooltip: 'Hapus pencarian',
                          icon: Icon(
                            Icons.close_rounded,
                            color: fieldHint,
                            size: 18,
                          ),
                        ),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 42, minHeight: 42),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
                ),
              ),
            ),
          ),
          _buildMapCard(context, markers),
          _buildFilterRow(context),
          _SectionTitle(
            title: 'Fasilitas & Kantor',
            trailing: _CountPill(label: '${items.length} lokasi'),
          ),
          if (items.isEmpty)
            const EmptyState(
              icon: Icons.search_off_rounded,
              title: 'Fasilitas tidak ditemukan',
              subtitle: 'Coba kata kunci atau kategori lain.',
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Column(
                children: [
                  for (var i = 0; i < items.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _FacilityCard(
                      office: items[i],
                      onDetail: () => _showOfficeSheet(items[i]),
                      onMap: () => openMaps(context, items[i].mapsQuery),
                      onCall: items[i].phone == null
                          ? null
                          : () => openUrl(
                                context,
                                _phoneUri(items[i].phone!),
                              ),
                    ),
                  ],
                ],
              ),
            ),
          const _SectionTitle(
            title: 'Kontak Penting Resmi',
            trailing: _CountPill(label: 'Resmi'),
          ),
          _buildContacts(context),
          const _SectionTitle(
            title: 'Layanan Publik Resmi',
            trailing: _CountPill(label: 'Pemkab'),
          ),
          _buildPrograms(context),
          _buildSourceCard(context),
        ],
      ),
    );
  }

  Widget _buildMapCard(BuildContext context, List<Office> markers) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mapAsset = isDark ? 'assets/map/karanganyar_map_dark.jpg' : _mapAsset;
    final markerLabel = markers.isEmpty
        ? 'Tidak ada titik utama'
        : '${markers.length} titik utama';
    final badgeColor = isDark
        ? cs.surface.withValues(alpha: 0.94)
        : Colors.white.withValues(alpha: 0.94);
    final badgeTextColor = isDark ? cs.onSurface : AppColors.ink;
    final badgeIconColor =
        isDark ? AppColors.orangeBright : AppColors.orangeDeep;

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cs.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 6, 8),
            child: Row(
              children: [
                Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.map_outlined,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Peta Fasilitas Karanganyar',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$markerLabel • ketuk pin untuk detail',
                        style: TextStyle(
                          fontSize: 10.5,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => openMaps(
                    context,
                    'Kecamatan Karanganyar, Kabupaten Karanganyar',
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor:
                        isDark ? AppColors.orangeBright : AppColors.orangeDeep,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: const Size(0, 36),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Buka',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: _mapWidth / _mapHeight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scaleX = constraints.maxWidth / _mapWidth;
                final scaleY = constraints.maxHeight / _mapHeight;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      mapAsset,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) =>
                          const _MapPlaceholder(),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_city_rounded,
                              size: 13,
                              color: badgeIconColor,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Karanganyar',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: badgeTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    for (final office in markers)
                      _positionedPin(
                        office,
                        constraints,
                        scaleX,
                        scaleY,
                      ),
                    if (markers.isEmpty)
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Tidak ada titik utama untuk filter ini',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: badgeTextColor,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.touch_app_outlined,
                      size: 14,
                      color: cs.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Ketuk pin pada peta untuk melihat alamat, telepon, dan layanan.',
                        style: TextStyle(
                          fontSize: 10.5,
                          height: 1.35,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Peta: Esri, HERE, Garmin, © OpenStreetMap contributors',
                  style: TextStyle(
                    fontSize: 9.5,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _positionedPin(
    Office office,
    BoxConstraints constraints,
    double scaleX,
    double scaleY,
  ) {
    final point = _project(office.latitude!, office.longitude!);
    final left = (point.dx * scaleX - _pinSize / 2)
        .clamp(2.0, constraints.maxWidth - _pinSize - 2)
        .toDouble();
    final top = (point.dy * scaleY - _pinSize / 2)
        .clamp(2.0, constraints.maxHeight - _pinSize - 2)
        .toDouble();

    return Positioned(
      left: left,
      top: top,
      width: _pinSize,
      height: _pinSize,
      child: _MapPin(
        key: ValueKey('map-pin-${office.id}'),
        office: office,
        onTap: () => _showOfficeSheet(office),
      ),
    );
  }

  Widget _buildFilterRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            _filterChip(
              context,
              kind: null,
              label: 'Semua',
              icon: Icons.apps_rounded,
            ),
            for (final kind in FacilityKind.values) ...[
              const SizedBox(width: 8),
              _filterChip(
                context,
                kind: kind,
                label: kind.label,
                icon: kind.icon,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _filterChip(
    BuildContext context, {
    required FacilityKind? kind,
    required String label,
    required IconData icon,
  }) {
    final cs = Theme.of(context).colorScheme;
    final selected = _filter == kind;
    return ChoiceChip(
      label: Text(label),
      avatar: Icon(
        icon,
        size: 14,
        color: selected ? Colors.white : cs.onSurfaceVariant,
      ),
      selected: selected,
      onSelected: (_) => setState(() => _filter = kind),
      showCheckmark: false,
      selectedColor: AppColors.orange,
      backgroundColor: cs.surface,
      side: BorderSide(
        color: selected ? AppColors.orange : cs.outlineVariant,
      ),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        color: selected ? Colors.white : cs.onSurfaceVariant,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Widget _buildContacts(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: cs.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: cs.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (var i = 0; i < officialContacts.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  indent: 58,
                  color: cs.outlineVariant,
                ),
              _ContactTile(contact: officialContacts[i]),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPrograms(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final shown = officialPrograms.take(6).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: cs.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(color: cs.outlineVariant),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < shown.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      indent: 58,
                      color: cs.outlineVariant,
                    ),
                  _ProgramTile(program: shown[i]),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => openUrl(context, daftarLayananUrl),
            icon: const Icon(Icons.open_in_new_rounded, size: 18),
            label: const Text('Lihat daftar layanan lengkap'),
          ),
        ],
      ),
    );
  }

  Widget _buildSourceCard(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: cs.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AppColors.green,
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Sumber data resmi',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Alamat, nomor telepon, dan layanan mengacu pada situs resmi '
              'Pemerintah Kabupaten Karanganyar serta halaman Daftar Layanan '
              'Publik Perangkat Daerah.',
              style: TextStyle(
                fontSize: 10.5,
                height: 1.45,
                color: cs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 2,
              runSpacing: 0,
              children: [
                _SourceLink(
                  label: 'karanganyarkab.go.id',
                  onTap: () => openUrl(context, portalUrl),
                ),
                _SourceLink(
                  label: 'Daftar layanan publik',
                  onTap: () => openUrl(context, daftarLayananUrl),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final Office office;
  final VoidCallback onTap;

  const _MapPin({
    super.key,
    required this.office,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Lokasi ${office.name}',
      button: true,
      child: Tooltip(
        message: office.opd,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            decoration: BoxDecoration(
              color: office.kind.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              office.kind.icon,
              color: Colors.white,
              size: 15,
            ),
          ),
        ),
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.map_outlined, color: Colors.white, size: 32),
            SizedBox(height: 6),
            Text(
              'Peta belum tersedia',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FacilityCard extends StatelessWidget {
  final Office office;
  final VoidCallback onDetail;
  final VoidCallback onMap;
  final VoidCallback? onCall;

  const _FacilityCard({
    required this.office,
    required this.onDetail,
    required this.onMap,
    this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final kindColor = office.kind.color;
    return Material(
      color: cs.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: cs.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onDetail,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: kindColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      office.kind.icon,
                      color: kindColor,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          office.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${office.kind.label} • ${office.opd}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: kindColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _InfoLine(icon: Icons.place_outlined, text: office.address),
              if (office.phone != null) ...[
                const SizedBox(height: 4),
                _InfoLine(
                  icon: Icons.call_outlined,
                  text: office.phone!,
                ),
              ],
              if (office.description != null) ...[
                const SizedBox(height: 6),
                Text(
                  office.description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.4,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MiniAction(
                    icon: Icons.info_outline_rounded,
                    label: 'Detail',
                    onTap: onDetail,
                  ),
                  _MiniAction(
                    icon: Icons.map_outlined,
                    label: 'Peta',
                    onTap: onMap,
                  ),
                  if (onCall != null)
                    _MiniAction(
                      icon: Icons.call_outlined,
                      label: 'Telepon',
                      onTap: onCall!,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const _InfoLine({
    required this.icon,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final linkColor = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 14,
              color: onTap == null ? cs.onSurfaceVariant : linkColor,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.4,
                  color: onTap == null ? cs.onSurfaceVariant : linkColor,
                  decoration: onTap == null ? null : TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MiniAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return Material(
      color: AppColors.orange.withValues(alpha: isDark ? 0.18 : 0.10),
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final OfficialContact contact;

  const _ContactTile({required this.contact});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return InkWell(
      onTap: () => openUrl(context, _phoneUri(contact.phone)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: isDark ? 0.18 : 0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.call_rounded,
                size: 17,
                color: accent,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    contact.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      height: 1.35,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    contact.phone,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: cs.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgramTile extends StatelessWidget {
  final PublicProgram program;

  const _ProgramTile({required this.program});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.green.withValues(alpha: 0.18)
                  : AppColors.greenSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 17,
              color: AppColors.green,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  program.name,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  program.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.4,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OfficeSheet extends StatelessWidget {
  final Office office;

  const _OfficeSheet({required this.office});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final kindColor = office.kind.color;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.84,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 4,
                width: 38,
                decoration: BoxDecoration(
                  color: cs.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 46,
                  width: 46,
                  decoration: BoxDecoration(
                    color: kindColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    office.kind.icon,
                    color: kindColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        office.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${office.kind.label} • ${office.opd}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Tutup',
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _InfoLine(icon: Icons.place_outlined, text: office.address),
            if (office.phone != null) ...[
              const SizedBox(height: 8),
              _InfoLine(
                icon: Icons.call_outlined,
                text: office.phone!,
                onTap: () => openUrl(context, _phoneUri(office.phone!)),
              ),
            ],
            if (office.website != null) ...[
              const SizedBox(height: 8),
              _InfoLine(
                icon: Icons.language_rounded,
                text: office.website!,
                onTap: () => openUrl(context, office.website!),
              ),
            ],
            if (office.description != null) ...[
              const SizedBox(height: 14),
              Text(
                office.description!,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
            if (office.services.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Layanan',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              for (final service in office.services)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 15,
                        color: AppColors.green,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          service,
                          style: const TextStyle(
                            fontSize: 11.5,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => openMaps(context, office.mapsQuery),
                icon: const Icon(Icons.map_outlined, size: 18),
                label: const Text(
                  'Buka di Google Maps',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            if (office.phone != null) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => openUrl(context, _phoneUri(office.phone!)),
                  icon: const Icon(Icons.call_outlined, size: 18),
                  label: const Text(
                    'Telepon',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Text(
              'Sumber: situs resmi Pemkab Karanganyar.',
              style: TextStyle(
                fontSize: 10,
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const _SectionTitle({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 17,
                  ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _CountPill extends StatelessWidget {
  final String label;

  const _CountPill({required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: cs.onPrimaryContainer,
        ),
      ),
    );
  }
}

class _SourceLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SourceLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.open_in_new_rounded, size: 13),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: isDark ? AppColors.orangeBright : AppColors.orangeDeep,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Mengambil nomor pertama dari teks telepon resmi lalu mengubahnya menjadi
/// URI `tel:` (mis. "(0271) 495039 ext. 239" -> "tel:0271495039").
String _phoneUri(String phone) {
  final match = RegExp(r'[+()\d][\d\s\-().]{4,}').firstMatch(phone);
  final raw = match?.group(0) ?? phone;
  final cleaned = raw.replaceAll(RegExp(r'[^+\d]'), '');
  return 'tel:$cleaned';
}
