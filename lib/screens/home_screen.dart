import 'package:flutter/material.dart';

import '../app_state.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils.dart';
import '../widgets/common.dart';
import '../widgets/news_card.dart';
import '../widgets/portal_tile.dart';
import 'complaint_screen.dart';
import 'data_screen.dart';
import 'news_detail_screen.dart';
import 'offices_screen.dart';
import 'portal_screen.dart';
import 'search_delegate.dart';
import 'service_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<PublicService> services;
  final List<Office> offices;
  final ValueChanged<int> onNavigateTab;
  final void Function(ServiceCategory?) onCategory;

  const HomeScreen({
    super.key,
    required this.services,
    required this.offices,
    required this.onNavigateTab,
    required this.onCategory,
  });

  Future<void> _openSearch(BuildContext context, {String? initialQuery}) async {
    final delegate = ServiceSearchDelegate(services);
    if (initialQuery != null && initialQuery.trim().isNotEmpty) {
      delegate.query = initialQuery;
    }
    final result = await showSearch<Object?>(
      context: context,
      delegate: delegate,
    );
    if (!context.mounted || result == null) return;
    if (result is PublicService) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ServiceDetailScreen(service: result)),
      );
    } else if (result is NewsItem) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => NewsDetailScreen(item: result)),
      );
    }
  }

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  void _openSiKara(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  height: 4,
                  width: 38,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      gradient: AppColors.heroGradient,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(Icons.smart_toy_outlined,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Si KARA',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Asisten virtual warga Karanganyar',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Halo! Saya Si KARA. Ada yang bisa saya bantu hari ini? '
                  'Pilih salah satu layanan cepat di bawah ini.',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.45,
                    color: AppColors.inkSoft,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _SheetAction(
                icon: Icons.search_rounded,
                label: 'Cari layanan publik',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  _openSearch(context);
                },
              ),
              _SheetAction(
                icon: Icons.campaign_outlined,
                label: 'Sampaikan aduan atau aspirasi',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  _push(context, const ComplaintScreen());
                },
              ),
              _SheetAction(
                icon: Icons.public_rounded,
                label: 'Buka portal resmi Karanganyar',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  openUrl(context, portalUrl);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<_GridItem> _gridItems(BuildContext context) => [
        _GridItem(
          icon: Icons.grid_view_rounded,
          label: 'Layanan Publik',
          color: AppColors.orangeDeep,
          background: AppColors.orangeSoft,
          onTap: () => onCategory(null),
        ),
        _GridItem(
          icon: Icons.campaign_outlined,
          label: 'Aduan Warga',
          color: AppColors.red,
          background: AppColors.redSoft,
          onTap: () => _push(context, const ComplaintScreen()),
        ),
        _GridItem(
          icon: Icons.account_balance_outlined,
          label: 'Perangkat Daerah',
          color: AppColors.blue,
          background: AppColors.blueSoft,
          onTap: () => _push(context, OfficesScreen(offices: offices)),
        ),
        _GridItem(
          icon: Icons.article_outlined,
          label: 'Berita',
          color: AppColors.green,
          background: AppColors.greenSoft,
          onTap: () => onNavigateTab(3),
        ),
        _GridItem(
          icon: Icons.calendar_month_outlined,
          label: 'Agenda Daerah',
          color: AppColors.purple,
          background: const Color(0xFFF1EDFE),
          onTap: () => onNavigateTab(2),
        ),
        _GridItem(
          icon: Icons.folder_shared_outlined,
          label: 'PPID',
          color: AppColors.amber,
          background: const Color(0xFFFFF4DE),
          onTap: () => openUrl(context, ppidUrl),
        ),
        _GridItem(
          icon: Icons.bar_chart_rounded,
          label: 'Data & Statistik',
          color: const Color(0xFF0E9F9A),
          background: const Color(0xFFE4F7F6),
          onTap: () => _push(context, const DataScreen()),
        ),
        _GridItem(
          icon: Icons.person_outline_rounded,
          label: 'Profil Saya',
          color: AppColors.pink,
          background: AppColors.pinkSoft,
          onTap: () => onNavigateTab(4),
        ),
        _GridItem(
          icon: Icons.apps_rounded,
          label: 'Semua Layanan',
          color: AppColors.navy,
          background: const Color(0xFFF0F0F4),
          onTap: () => onCategory(null),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final popular = services.where((s) => s.popular).toList();

    return ColoredBox(
      color: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _HomeHeader(
            onSearch: () => _openSearch(context),
            onProfile: () => onNavigateTab(4),
            grid: _ServiceGrid(items: _gridItems(context)),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _PopularSearches(
              onSelected: (q) => _openSearch(context, initialQuery: q),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Expanded(
                  child: _PromoCard(
                    title: 'Si KARA',
                    subtitle: 'Asisten warga\nKaranganyar',
                    icon: Icons.smart_toy_outlined,
                    background: AppColors.cream,
                    accent: AppColors.orangeDeep,
                    onTap: () => _openSiKara(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PromoCard(
                    title: 'Cek Fakta',
                    subtitle: 'Verifikasi\ninformasi publik',
                    icon: Icons.fact_check_outlined,
                    background: AppColors.greenSoft,
                    accent: AppColors.green,
                    onTap: () => openUrl(context, portalUrl),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _AnniversaryBanner(
              onTap: () => openUrl(context, portalUrl),
            ),
          ),
          _HomeSectionHeader(
            title: 'Berita Terbaru',
            actionLabel: 'Lihat semua',
            onAction: () => onNavigateTab(3),
          ),
          SizedBox(
            height: 228,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: newsItems.length.clamp(0, 5),
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => NewsCard(
                item: newsItems[i],
                width: 236,
                compact: true,
                onTap: () => _push(
                  context,
                  NewsDetailScreen(item: newsItems[i]),
                ),
              ),
            ),
          ),
          _HomeSectionHeader(
            title: 'Agenda Pimpinan Daerah',
            actionLabel: 'Lihat semua',
            onAction: () => onNavigateTab(2),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                for (var i = 0; i < agendaItems.length.clamp(0, 3); i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  AgendaCard(item: agendaItems[i]),
                ],
              ],
            ),
          ),
          const _HomeSectionHeader(title: 'Suara Masyarakat'),
          _ComplaintCard(
            onTap: () => _push(context, const ComplaintScreen()),
          ),
          if (popular.isNotEmpty) ...[
            _HomeSectionHeader(
              title: 'Layanan Paling Dicari',
              actionLabel: 'Semua layanan',
              onAction: () => onCategory(null),
            ),
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: popular.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, i) => _PopularServiceCard(
                  service: popular[i],
                  onTap: () => _push(
                    context,
                    ServiceDetailScreen(service: popular[i]),
                  ),
                ),
              ),
            ),
          ],
          const _PortalSection(),
          const SizedBox(height: 26),
          Center(
            child: Column(
              children: [
                const RegencyMark(size: 24),
                const SizedBox(height: 8),
                const Text(
                  'Pemerintah Kabupaten Karanganyar',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Sesarengan Mbangun Karanganyar',
                  style: TextStyle(
                    fontSize: 9.5,
                    color: AppColors.inkMuted.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _GridItem {
  final IconData icon;
  final String label;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const _GridItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.background,
    required this.onTap,
  });
}

class _HomeHeader extends StatelessWidget {
  final VoidCallback onSearch;
  final VoidCallback onProfile;
  final Widget grid;

  const _HomeHeader({
    required this.onSearch,
    required this.onProfile,
    required this.grid,
  });

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    const overlap = 58.0;
    const gridHeight = 256.0;
    final headerHeight = topInset + 188.0;

    return SizedBox(
      height: headerHeight + gridHeight - overlap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          OrangeWaveHeader(
            height: headerHeight,
            child: Padding(
              padding: EdgeInsets.fromLTRB(18, topInset + 14, 18, 62),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: onProfile,
                        child: Container(
                          height: 44,
                          width: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.38),
                            ),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SELAMAT DATANG',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.78),
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.3,
                              ),
                            ),
                            const SizedBox(height: 3),
                            ValueListenableBuilder<String>(
                              valueListenable: AppSettings.userName,
                              builder: (_, name, __) {
                                final clean = name.trim();
                                final first = clean.isEmpty
                                    ? 'Warga'
                                    : clean.split(RegExp(r'\s+')).first;
                                return Text(
                                  'Halo, $first!',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        height: 34,
                        width: 34,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const RegencyMark(size: 22),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: onSearch,
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.search_rounded,
                              color: AppColors.inkMuted,
                              size: 19,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Cari layanan atau informasi',
                                style: TextStyle(
                                  color: AppColors.inkMuted,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              height: 18,
                              width: 1,
                              color: AppColors.line,
                            ),
                            const SizedBox(width: 9),
                            const Icon(
                              Icons.tune_rounded,
                              color: AppColors.orange,
                              size: 17,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: headerHeight - overlap,
            child: grid,
          ),
        ],
      ),
    );
  }
}

class _ServiceGrid extends StatelessWidget {
  final List<_GridItem> items;
  const _ServiceGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 256,
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 26,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 4,
          mainAxisExtent: 68,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: item.onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: item.background,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(item.icon, color: item.color, size: 18),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    item.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      height: 1.15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PopularSearches extends StatelessWidget {
  final ValueChanged<String> onSelected;
  const _PopularSearches({required this.onSelected});

  static const _terms = ['KTP', 'Izin Usaha', 'Aduan', 'Pajak', 'Kesehatan'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              size: 15,
              color: AppColors.orange,
            ),
            const SizedBox(width: 5),
            Text(
              'Pencarian Populer',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: AppColors.ink.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            for (final term in _terms)
              Material(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => onSelected(term),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Text(
                      term,
                      style: const TextStyle(
                        fontSize: 9.8,
                        fontWeight: FontWeight.w600,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color background;
  final Color accent;
  final VoidCallback onTap;

  const _PromoCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.background,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 108,
          padding: const EdgeInsets.fromLTRB(13, 12, 13, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accent.withValues(alpha: 0.14)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(icon, color: accent, size: 17),
                  ),
                  const Spacer(),
                  Icon(Icons.arrow_outward_rounded, color: accent, size: 14),
                ],
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 9.3,
                  height: 1.25,
                  color: AppColors.inkSoft,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnniversaryBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _AnniversaryBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: 96,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF05A14), Color(0xFFFF8A3D)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -26,
                top: -34,
                child: Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                right: 52,
                bottom: -30,
                child: Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      height: 58,
                      width: 58,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.28),
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '109',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              height: 1,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'TAHUN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 6.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 13),
                    const Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hari Jadi ke-109',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Kabupaten Karanganyar',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Sesarengan Mbangun Karanganyar',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _HomeSectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.25,
              ),
            ),
          ),
          if (actionLabel != null)
            GestureDetector(
              onTap: onAction,
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  Text(
                    actionLabel!,
                    style: const TextStyle(
                      color: AppColors.orange,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 1),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.orange,
                    size: 16,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ComplaintCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ComplaintCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.orange.withValues(alpha: 0.12)),
        ),
        child: Row(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.forum_outlined,
                color: AppColors.orangeDeep,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Punya keluhan atau aspirasi?',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Sampaikan lewat SAPAMAS GESIT',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 34),
                padding: const EdgeInsets.symmetric(horizontal: 13),
                textStyle: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Tulis'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularServiceCard extends StatelessWidget {
  final PublicService service;
  final VoidCallback onTap;
  const _PopularServiceCard({required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 188,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: AppColors.orangeSoft,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        service.category.icon,
                        size: 16,
                        color: AppColors.orangeDeep,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        service.opd,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Text(
                  service.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  service.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SheetAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            children: [
              Container(
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  color: AppColors.orangeSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.orangeDeep, size: 17),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.inkMuted,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PortalSection extends StatefulWidget {
  const _PortalSection();

  @override
  State<_PortalSection> createState() => _PortalSectionState();
}

class _PortalSectionState extends State<_PortalSection> {
  PortalCategory _category = PortalCategory.opd;

  @override
  Widget build(BuildContext context) {
    final items =
        portalItems.where((p) => p.category == _category).take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HomeSectionHeader(
          title: 'Daftar Portal Karanganyar',
          actionLabel: 'Lihat semua',
          onAction: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PortalScreen()),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              for (final c in PortalCategory.values)
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: _PortalChip(
                    label: c.label,
                    selected: _category == c,
                    onTap: () => setState(() => _category = c),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(height: 8),
                PortalTile(
                  item: items[i],
                  onTap: () => openUrl(context, items[i].url),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _PortalChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PortalChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.orange : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.orange : AppColors.cardBorder,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.inkSoft,
            ),
          ),
        ),
      ),
    );
  }
}
