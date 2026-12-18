import 'package:flutter/material.dart';

import '../app_state.dart';
import '../data/catalog_data.dart';
import '../data/local_store.dart';
import '../models/models.dart';
import '../widgets/common.dart';
import '../widgets/service_tile.dart';

class SavedServicesScreen extends StatefulWidget {
  const SavedServicesScreen({super.key});

  @override
  State<SavedServicesScreen> createState() => _SavedServicesScreenState();
}

class _SavedServicesScreenState extends State<SavedServicesScreen> {
  List<PublicService>? _items;

  @override
  void initState() {
    super.initState();
    _load();
    LocalStore.revision.addListener(_onRevision);
  }

  @override
  void dispose() {
    LocalStore.revision.removeListener(_onRevision);
    super.dispose();
  }

  void _onRevision() => _load();

  Future<void> _load() async {
    final username = AppSettings.currentAccount.value?.username ?? '';
    final ids = await LocalStore.readSavedServices(username);
    final items =
        services.where((service) => ids.contains(service.id)).toList();
    if (!mounted) return;
    setState(() => _items = items);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Layanan Tersimpan'),
      ),
      body: _items == null
          ? const Center(child: CircularProgressIndicator())
          : _items!.isEmpty
              ? const EmptyState(
                  icon: Icons.bookmark_border_rounded,
                  title: 'Belum ada layanan tersimpan',
                  subtitle:
                      'Buka detail layanan, lalu tekan ikon simpan di kanan atas.',
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  children: [
                    for (var i = 0; i < _items!.length; i++) ...[
                      if (i > 0) const SizedBox(height: 9),
                      ServiceTile(service: _items![i]),
                    ],
                  ],
                ),
    );
  }
}
