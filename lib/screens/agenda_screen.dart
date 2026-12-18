import 'package:flutter/material.dart';

import '../app_state.dart';
import '../data/catalog_data.dart';
import '../data/local_store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/news_card.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  static const _months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  Set<String> _reminders = <String>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final username = AppSettings.currentAccount.value?.username ?? '';
    final ids = await LocalStore.readReminders(username);
    if (!mounted) return;
    setState(() => _reminders = ids);
  }

  Future<void> _toggleReminder(AgendaItem item) async {
    final username = AppSettings.currentAccount.value?.username ?? '';
    final enabled = !_reminders.contains(item.id);
    await LocalStore.setReminder(username, item.id, enabled);
    if (!mounted) return;
    setState(() {
      if (enabled) {
        _reminders.add(item.id);
      } else {
        _reminders.remove(item.id);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          enabled
              ? 'Agenda ditambahkan ke pengingat.'
              : 'Pengingat agenda dibatalkan.',
        ),
      ),
    );
  }

  void _showDetail(AgendaItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _AgendaSheet(
        item: item,
        months: _months,
        reminded: _reminders.contains(item.id),
        onToggle: () => _toggleReminder(item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = <String, List<AgendaItem>>{};
    for (final a in agendaItems) {
      final key = '${_months[a.date.month - 1]} ${a.date.year}';
      groups.putIfAbsent(key, () => []).add(a);
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const GradientHeader(
          title: 'Agenda Daerah',
          subtitle:
              'Jadwal kegiatan pimpinan dan perangkat daerah Kabupaten Karanganyar.',
        ),
        for (final entry in groups.entries) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
            child: Row(
              children: [
                Container(
                  height: 8,
                  width: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  entry.key,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Divider(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                for (var i = 0; i < entry.value.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  AgendaCard(
                    item: entry.value[i],
                    reminded: _reminders.contains(entry.value[i].id),
                    onTap: () => _showDetail(entry.value[i]),
                  ),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: 32),
      ],
    );
  }
}

class _AgendaSheet extends StatelessWidget {
  final AgendaItem item;
  final List<String> months;
  final bool reminded;
  final Future<void> Function() onToggle;

  const _AgendaSheet({
    required this.item,
    required this.months,
    required this.reminded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.orangeBright : AppColors.orangeDeep;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 4,
                width: 42,
                decoration: BoxDecoration(
                  color: cs.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.orange.withValues(alpha: 0.18)
                    : AppColors.orangeSoft,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                '${item.date.day} ${months[item.date.month - 1]} ${item.date.year}',
                style: TextStyle(
                  color: accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 21,
                height: 1.3,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 16),
            _row(cs, Icons.schedule_rounded, item.time),
            const SizedBox(height: 10),
            _row(cs, Icons.place_outlined, item.place),
            const SizedBox(height: 18),
            Text(
              item.description,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.6,
                color: cs.onSurfaceVariant,
              ),
            ),
            if (reminded) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(Icons.notifications_active_rounded,
                      size: 15, color: AppColors.green),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Agenda ini sudah ada di pengingat Anda.',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () async {
                Navigator.of(context).pop();
                await onToggle();
              },
              icon: Icon(
                reminded
                    ? Icons.notifications_off_outlined
                    : Icons.notifications_active_outlined,
                size: 19,
              ),
              label: Text(reminded ? 'Batalkan pengingat' : 'Ingatkan saya'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(ColorScheme cs, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.orange),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
