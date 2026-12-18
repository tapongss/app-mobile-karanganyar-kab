import 'package:flutter/material.dart';

import '../data/service_repository.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'agenda_screen.dart';
import 'catalog_screen.dart';
import 'home_screen.dart';
import 'news_screen.dart';
import 'profile_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final ServiceRepository _repo = LocalServiceRepository();
  final _filter = ValueNotifier<ServiceCategory?>(null);
  int _index = 0;
  List<PublicService>? _services;
  List<Office>? _offices;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final s = await _repo.getServices();
      final o = await _repo.getOffices();
      if (mounted) {
        setState(() {
          _services = s;
          _offices = o;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  void _select(int i) => setState(() => _index = i);

  void _goCatalog(ServiceCategory? c) {
    _filter.value = c;
    _select(1);
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('Gagal memuat data layanan.'),
            const SizedBox(height: 12),
            FilledButton(onPressed: _load, child: const Text('Coba lagi')),
          ]),
        ),
      );
    }
    if (_services == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final pages = [
      HomeScreen(
        services: _services!,
        offices: _offices ?? const [],
        onNavigateTab: _select,
        onCategory: _goCatalog,
      ),
      CatalogScreen(services: _services!, filter: _filter),
      const AgendaScreen(),
      const NewsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: _BottomBar(index: _index, onSelect: _select),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;

  const _BottomBar({required this.index, required this.onSelect});

  static const _items = <(IconData, IconData, String)>[
    (Icons.home_outlined, Icons.home_rounded, 'Beranda'),
    (Icons.grid_view_outlined, Icons.grid_view_rounded, 'Layanan'),
    (Icons.calendar_today_outlined, Icons.calendar_today_rounded, 'Agenda'),
    (Icons.article_outlined, Icons.article_rounded, 'Berita'),
    (Icons.person_outline_rounded, Icons.person_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? cs.surface : Colors.white,
        border: Border(top: BorderSide(color: cs.outlineVariant)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 18,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: _items[i].$1,
                    selectedIcon: _items[i].$2,
                    label: _items[i].$3,
                    selected: index == i,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = theme.brightness == Brightness.dark
        ? AppColors.orangeBright
        : AppColors.orange;
    final unselectedColor = theme.brightness == Brightness.dark
        ? theme.colorScheme.onSurfaceVariant
        : AppColors.inkMuted;
    final color = selected ? selectedColor : unselectedColor;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            selected ? selectedIcon : icon,
            size: 21,
            color: color,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              height: 1.1,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
