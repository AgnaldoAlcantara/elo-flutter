import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app.dart';
import '../../data/providers.dart';
import '../../models/property.dart';
import '../properties/property_detail_page.dart';

class VisitsPage extends ConsumerStatefulWidget {
  const VisitsPage({super.key});

  @override
  ConsumerState<VisitsPage> createState() => VisitsPageState();
}

class VisitsPageState extends ConsumerState<VisitsPage> {
  Future<void> reload() async {
    ref.invalidate(visitsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final visitsAsync = ref.watch(visitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Visitas',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: reload,
        child: visitsAsync.when(
          loading: () => ListView(
            children: const [
              SizedBox(height: 160),
              Center(child: CircularProgressIndicator()),
            ],
          ),
          error: (error, stack) => ListView(
            children: [
              const SizedBox(height: 140),
              const Icon(Icons.error_outline, size: 42),
              const SizedBox(height: 12),
              const Center(
                child: Text('Não foi possível carregar as visitas.'),
              ),
              Center(
                child: TextButton(
                  onPressed: reload,
                  child: const Text('Tentar novamente'),
                ),
              ),
            ],
          ),
          data: (visits) => visits.isEmpty
              ? ListView(
                  children: const [
                    SizedBox(height: 160),
                    Icon(
                      Icons.fact_check_outlined,
                      size: 46,
                      color: Color(0xFF9BAAB0),
                    ),
                    SizedBox(height: 12),
                    Center(
                      child: Text(
                        'As visitas registradas aparecerão aqui.',
                        style: TextStyle(color: Color(0xFF71818A)),
                      ),
                    ),
                  ],
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  itemCount: visits.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final visit = visits[index];
                    final date = DateTime.tryParse(
                      visit['visited_at'] as String? ?? '',
                    )?.toLocal();
                    final dateLabel = date == null
                        ? ''
                        : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
                    final property = Property.fromMap({
                      'id': visit['property_id'],
                      'street': visit['street'],
                      'number': visit['number'],
                      'neighborhood': visit['neighborhood'],
                      'type': visit['property_type'],
                      'unit': visit['unit'],
                      'sync_status': 'pending',
                    });
                    return Card(
                      child: ListTile(
                        onTap: () => Navigator.of(context)
                            .push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    PropertyDetailPage(property: property),
                              ),
                            )
                            .then((_) => ref.invalidate(visitsProvider)),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFEAF5F7),
                          child: Icon(
                            visit['had_focus'] == 1
                                ? Icons.warning_amber_rounded
                                : Icons.check,
                            color: visit['had_focus'] == 1
                                ? Colors.deepOrange
                                : EloDengueApp.teal,
                          ),
                        ),
                        title: Text(
                          property.displayAddress,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '$dateLabel • ${visit['result']}\n${visit['sync_status'] == 'pending' ? 'Salva no aparelho — aguardando envio' : 'Sincronizada'}',
                          maxLines: 2,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
