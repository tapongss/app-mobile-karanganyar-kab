import 'package:flutter/material.dart';

import '../app_state.dart';
import '../data/catalog_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils.dart';
import '../widgets/news_card.dart';
import 'complaint_screen.dart';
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
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: cs.surface,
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
                    color: cs.outlineVariant,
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Si KARA',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Asisten virtual warga Karanganyar',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: cs.onSurfaceVariant,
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
                  color: isDark ? cs.surfaceContainerHighest : AppColors.cream,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'Halo! Saya Si KARA. Ada yang bisa saya bantu hari ini? '
                  'Pilih salah satu layanan cepat di bawah ini.',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.45,
                    color: cs.onSurfaceVariant,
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

  void _openEmergency(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const numbers = <(String, String, String)>[
      ('112', 'Nomor darurat nasional', '112'),
      ('110', 'Kepolisian', '110'),
      ('113', 'Pemadam kebakaran', '113'),
      ('118', 'Ambulans / gawat darurat', '118'),
      ('119', 'Layanan gawat darurat kesehatan (Kemenkes)', '119'),
      ('115', 'Badan SAR Nasional (Basarnas)', '115'),
    ];
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: cs.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.85;
        return SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      const SizedBox(height: 16),
                      const Text(
                        'Layanan Darurat',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Ketuk nomor untuk langsung menghubungi.',
                        style: TextStyle(
                          fontSize: 10.5,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                    itemCount: numbers.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      thickness: 1,
                      color: cs.outlineVariant,
                    ),
                    itemBuilder: (context, index) {
                      final n = numbers[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          height: 38,
                          width: 38,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.green.withValues(alpha: 0.18)
                                : AppColors.greenSoft,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: const Icon(
                            Icons.call_rounded,
                            color: AppColors.green,
                            size: 18,
                          ),
                        ),
                        title: Text(
                          n.$1,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: Text(
                          n.$2,
                          style: TextStyle(
                            fontSize: 10,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        trailing: Icon(
                          Icons.chevron_right_rounded,
                          color: cs.onSurfaceVariant,
                          size: 18,
                        ),
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          openUrl(context, 'tel:${n.$3}');
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<_GridItem> _gridItems(BuildContext context) => [
        _GridItem(
          icon: Icons.groups_rounded,
          label: 'Kependudukan',
          color: const Color(0xFF2F6BFF),
          onTap: () => onCategory(ServiceCategory.kependudukan),
        ),
        _GridItem(
          icon: Icons.description_outlined,
          label: 'Perizinan',
          color: const Color(0xFFE8A23C),
          onTap: () => onCategory(ServiceCategory.perizinan),
        ),
        _GridItem(
          icon: Icons.monitor_heart_outlined,
          label: 'Kesehatan',
          color: const Color(0xFFF2547D),
          onTap: () => onCategory(ServiceCategory.kesehatan),
        ),
        _GridItem(
          icon: Icons.receipt_long_outlined,
          label: 'Pajak',
          color: const Color(0xFF5B5B66),
          onTap: () => onCategory(ServiceCategory.pajak),
        ),
        _GridItem(
          icon: Icons.chat_bubble_outline_rounded,
          label: 'Pengaduan',
          color: const Color(0xFFE040A0),
          onTap: () => _push(context, const ComplaintScreen()),
        ),
        _GridItem(
          icon: Icons.call_outlined,
          label: 'Layanan Darurat',
          color: const Color(0xFF35B24A),
          onTap: () => _openEmergency(context),
        ),
        _GridItem(
          icon: Icons.newspaper_outlined,
          label: 'Berita Daerah',
          color: const Color(0xFF7A8A2E),
          onTap: () => onNavigateTab(3),
        ),
        _GridItem(
          icon: Icons.diversity_3_rounded,
          label: 'Pemberdayaan Saya',
          color: AppColors.orange,
          onTap: () => _push(context, const PortalScreen()),
        ),
        _GridItem(
          icon: Icons.map_outlined,
          label: 'Peta dan Fasilitas',
          color: AppColors.pink,
          onTap: () => _push(context, OfficesScreen(offices: offices)),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final linkColor = isDark ? AppColors.orangeBright : AppColors.orange;
    return ColoredBox(
      color: isDark ? theme.scaffoldBackgroundColor : Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _HomeHeader(
            onSearch: () => _openSearch(context),
            onProfile: () => onNavigateTab(4),
            grid: _ServiceGrid(items: _gridItems(context)),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _PopularSearches(
              onSelected: (q) => _openSearch(context, initialQuery: q),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _SiKaraCard(onTap: () => _openSiKara(context)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _FactCheckCard(
                    onTap: () => openUrl(context, ppidUrl),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _AnniversaryBanner(
              onTap: () => openUrl(context, portalUrl),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 22, 18, 10),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Berita Terbaru',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.25,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => onNavigateTab(3),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Text(
                        'Lihat semua',
                        style: TextStyle(
                          color: linkColor,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 1),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: linkColor,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                for (var i = 0; i < newsItems.length.clamp(0, 2); i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  _FeatureNewsCard(
                    item: newsItems[i],
                    onTap: () => _push(
                      context,
                      NewsDetailScreen(item: newsItems[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }
}

class _GridItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _GridItem({
    required this.icon,
    required this.label,
    required this.color,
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
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final searchColor = isDark ? cs.surface : Colors.white;
    final searchHintColor = isDark ? cs.onSurfaceVariant : AppColors.inkMuted;
    final topInset = MediaQuery.paddingOf(context).top;
    const cardTop = 148.0;
    const cardHeight = 248.0;
    final headerHeight = topInset + 196.0;

    return SizedBox(
      height: topInset + cardTop + cardHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: headerHeight,
            width: double.infinity,
            clipBehavior: Clip.hardEdge,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF97316), Color(0xFFFF9448)],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -54,
                  top: -70,
                  child: Container(
                    height: 210,
                    width: 210,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  left: -70,
                  bottom: -90,
                  child: Container(
                    height: 190,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(18, topInset + 20, 18, 0),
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
                                color: Colors.white.withValues(alpha: 0.24),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.4),
                                ),
                              ),
                              child: const Icon(
                                Icons.person_rounded,
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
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
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.3,
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'Ada yang bisa kami bantu?',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Material(
                        color: searchColor,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: onSearch,
                          child: Container(
                            height: 46,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.search_rounded,
                                  color: searchHintColor,
                                  size: 20,
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Text(
                                    'Cari layanan, informasi, atau fasilitas',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: searchHintColor,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            top: topInset + cardTop,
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
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 248,
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
      decoration: BoxDecoration(
        color: isDark ? cs.surface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: cs.outlineVariant) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
          mainAxisExtent: 74,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          final iconColor =
              isDark ? Color.lerp(item.color, Colors.white, 0.4)! : item.color;
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: item.onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: iconColor, size: 29),
                const SizedBox(height: 7),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    item.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9.8,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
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

  static const _terms = <(String, String)>[
    ('Persyaratan KTP', 'KTP'),
    ('Bayar BPHTB', 'BPHTB'),
    ('Izin Usaha', 'Izin Usaha'),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              size: 16,
              color: AppColors.orange,
            ),
            const SizedBox(width: 5),
            Text(
              'Pencarian Populer',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: cs.onSurface.withValues(alpha: 0.92),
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
                color: isDark ? cs.surface : Colors.white,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => onSelected(term.$2),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            isDark ? cs.outlineVariant : AppColors.cardBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 13,
                          color:
                              isDark ? cs.onSurfaceVariant : AppColors.inkMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          term.$1,
                          style: TextStyle(
                            fontSize: 9.8,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? cs.onSurfaceVariant
                                : AppColors.inkSoft,
                          ),
                        ),
                      ],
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

class _SiKaraCard extends StatelessWidget {
  final VoidCallback onTap;
  const _SiKaraCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 124,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [Color(0xFF33211A), Color(0xFF211815)]
                  : const [Color(0xFFFFF6EF), Color(0xFFFFDCC0)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.orange.withValues(alpha: isDark ? 0.38 : 0.22),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: 2,
                bottom: 6,
                child: Icon(
                  Icons.smart_toy_rounded,
                  size: 64,
                  color: (isDark ? AppColors.orangeBright : AppColors.orange)
                      .withValues(alpha: 0.88),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 11, 6, 11),
                child: SizedBox(
                  width: 96,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chat dengan\nSi KARA',
                        maxLines: 2,
                        style: TextStyle(
                          fontSize: 11.5,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Teman warga menjawab pertanyaan publik di Karanganyar.',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 8,
                          height: 1.3,
                          color:
                              isDark ? cs.onSurfaceVariant : AppColors.inkSoft,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: accent),
                        ),
                        child: Text(
                          'Chat Now',
                          style: TextStyle(
                            fontSize: 7.5,
                            fontWeight: FontWeight.w700,
                            color: accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FactCheckCard extends StatelessWidget {
  final VoidCallback onTap;
  const _FactCheckCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return Material(
      color: isDark ? cs.surface : AppColors.cream,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 124,
          padding: const EdgeInsets.fromLTRB(12, 13, 12, 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.orange.withValues(alpha: isDark ? 0.28 : 0.18),
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.verified_user_rounded,
                color: AppColors.green,
                size: 36,
              ),
              const SizedBox(height: 8),
              Text(
                'Cek Fakta Daerah',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Publikasi informasi yang benar untuk warga.',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 8,
                  height: 1.3,
                  color: isDark ? cs.onSurfaceVariant : AppColors.inkSoft,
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
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 98,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF05A14), Color(0xFFFF8A3D)],
            ),
            borderRadius: BorderRadius.circular(16),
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
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Container(
                      height: 58,
                      width: 58,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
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
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Selamat Hari Jadi ke-109',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Kabupaten Karanganyar',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Sesarengan Mbangun Karanganyar',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(width: 3),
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

class _FeatureNewsCard extends StatelessWidget {
  final NewsItem item;
  final VoidCallback onTap;

  const _FeatureNewsCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final linkColor = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return Material(
      color: cs.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  NewsThumb(
                    item: item,
                    height: 164,
                    showCategory: false,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.orange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(13, 10, 13, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.date,
                      style: TextStyle(
                        fontSize: 9.5,
                        color:
                            isDark ? cs.onSurfaceVariant : AppColors.inkMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          'Baca Selengkapnya',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: linkColor,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 13,
                          color: linkColor,
                        ),
                      ],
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
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return Material(
      color: cs.surface,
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
                  color: isDark
                      ? AppColors.orange.withValues(alpha: 0.18)
                      : AppColors.orangeSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accent, size: 17),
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
              Icon(
                Icons.chevron_right_rounded,
                color: cs.onSurfaceVariant,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
