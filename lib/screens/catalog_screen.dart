import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/service_tile.dart';

class CatalogScreen extends StatefulWidget {
  final List<PublicService> services;
  final ValueNotifier<ServiceCategory?> filter;

  const CatalogScreen(
      {super.key, required this.services, required this.filter});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _search = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ServiceCategory?>(
      valueListenable: widget.filter,
      builder: (context, cat, _) {
        final theme = Theme.of(context);
        final cs = theme.colorScheme;
        final isDark = theme.brightness == Brightness.dark;
        final q = _q.trim().toLowerCase();
        final items = widget.services.where((s) {
          if (cat != null && s.category != cat) return false;
          if (q.isEmpty) return true;
          return [s.name, s.subtitle, s.opd, ...s.keywords]
              .join(' ')
              .toLowerCase()
              .contains(q);
        }).toList();

        return ColoredBox(
          color: isDark ? theme.scaffoldBackgroundColor : Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _CatalogHeader(
                controller: _search,
                hasQuery: _q.isNotEmpty,
                onChanged: (v) => setState(() => _q = v),
                onClear: () {
                  _search.clear();
                  setState(() => _q = '');
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 34,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    _CategoryChip(
                      label: 'Semua',
                      icon: Icons.apps_rounded,
                      selected: cat == null,
                      onTap: () => widget.filter.value = null,
                    ),
                    for (final c in ServiceCategory.values)
                      _CategoryChip(
                        label: c.label,
                        icon: c.icon,
                        selected: cat == c,
                        onTap: () => widget.filter.value = c,
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        cat == null ? 'Semua Layanan' : cat.label,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.25,
                        ),
                      ),
                    ),
                    Text(
                      '${items.length} layanan',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        color:
                            isDark ? cs.onSurfaceVariant : AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 30),
                  child: EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'Layanan tidak ditemukan',
                    subtitle: 'Coba kata kunci atau kategori lain.',
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 2, 18, 28),
                  child: Column(
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(height: 9),
                        ServiceTile(service: items[i]),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _CatalogHeader extends StatelessWidget {
  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _CatalogHeader({
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldColor = isDark ? cs.surface : Colors.white;
    final hintColor = isDark ? cs.onSurfaceVariant : AppColors.inkMuted;
    final topInset = MediaQuery.paddingOf(context).top;
    final headerHeight = topInset + 178.0;

    return SizedBox(
      height: headerHeight + 26,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          OrangeHeader(
            height: headerHeight,
            child: Padding(
              padding: EdgeInsets.fromLTRB(18, topInset + 18, 18, 56),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LAYANAN DIGITAL',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Layanan Publik',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Temukan layanan digital perangkat daerah Kabupaten Karanganyar.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 10.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: headerHeight - 24,
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: fieldColor,
                borderRadius: BorderRadius.circular(12),
                border: isDark ? Border.all(color: cs.outlineVariant) : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                style: TextStyle(
                  color: cs.onSurface,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  hintText: 'Cari layanan, mis. KTP, izin, aduan',
                  hintStyle: TextStyle(
                    color: hintColor,
                    fontSize: 11.5,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: hintColor,
                    size: 19,
                  ),
                  prefixIconConstraints:
                      const BoxConstraints(minWidth: 40, minHeight: 40),
                  suffixIcon: hasQuery
                      ? IconButton(
                          onPressed: onClear,
                          splashRadius: 18,
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            Icons.close_rounded,
                            color: hintColor,
                            size: 17,
                          ),
                        )
                      : null,
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 40, minHeight: 40),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final unselectedBg = isDark ? cs.surface : Colors.white;
    final unselectedFg = isDark ? cs.onSurfaceVariant : AppColors.inkSoft;
    final unselectedBorder = isDark ? cs.outlineVariant : AppColors.cardBorder;
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: Material(
        color: selected ? AppColors.orange : unselectedBg,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? AppColors.orange : unselectedBorder,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 13,
                  color: selected ? Colors.white : unselectedFg,
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : unselectedFg,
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
