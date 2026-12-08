import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app.dart';
import '../../data/providers.dart';
import '../../models/property.dart';
import 'property_condition_page.dart';

class PropertyDetailPage extends ConsumerStatefulWidget {
  const PropertyDetailPage({super.key, required this.property});
  final Property property;
  @override
  ConsumerState<PropertyDetailPage> createState() => _PropertyDetailPageState();
}

class _PropertyDetailPageState extends ConsumerState<PropertyDetailPage> {
  Future<void> _newVisit() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PropertyConditionPage(property: widget.property),
      ),
    );
    if (saved == true) {
      ref.invalidate(visitHistoryProvider(widget.property.id!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(visitHistoryProvider(widget.property.id!));
    final history = historyAsync.valueOrNull ?? const <Map<String, Object?>>[];
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalhes do imóvel',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFFE4F6F3),
                        child: Icon(
                          Icons.home_outlined,
                          color: EloDengueApp.teal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.property.displayAddress,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: EloDengueApp.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _InfoRow(
                    label: 'Bairro',
                    value: widget.property.neighborhood,
                  ),
                  _InfoRow(label: 'Tipo', value: widget.property.type),
                  if (widget.property.unit?.isNotEmpty == true)
                    _InfoRow(label: 'Unidade', value: widget.property.unit!),
                  if (widget.property.complement?.isNotEmpty == true)
                    _InfoRow(
                      label: 'Complemento',
                      value: widget.property.complement!,
                    ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 16,
                        color: Color(0xFFB87908),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Salvo neste aparelho',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF927243),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Histórico de visitas',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: EloDengueApp.navy,
                ),
              ),
              Text(
                '${history.length} registro(s)',
                style: const TextStyle(fontSize: 12, color: Color(0xFF71818A)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (historyAsync.isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            )
          else if (historyAsync.hasError)
            const Text('Não foi possível carregar o histórico.')
          else if (history.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text(
                    'Ainda não há visitas registradas para este imóvel.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF71818A)),
                  ),
                ),
              ),
            )
          else
            ...history.map((visit) => _VisitTile(visit: visit)),
        ],
      ),
      bottomSheet: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _newVisit,
              icon: const Icon(Icons.playlist_add_check),
              label: const Text('Registrar visita'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        SizedBox(
          width: 112,
          child: Text(label, style: const TextStyle(color: Color(0xFF71818A))),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}

class _VisitTile extends StatelessWidget {
  const _VisitTile({required this.visit});
  final Map<String, Object?> visit;
  @override
  Widget build(BuildContext context) {
    final date = DateTime.tryParse(visit['visited_at'] as String? ?? '')
        ?.toLocal();
    final dateText = date == null
        ? ''
        : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} • ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: visit['had_focus'] == 1
              ? const Color(0xFFFFEBE8)
              : const Color(0xFFE4F6F3),
          child: Icon(
            visit['had_focus'] == 1 ? Icons.warning_amber_rounded : Icons.check,
            color: visit['had_focus'] == 1
                ? Colors.deepOrange
                : EloDengueApp.teal,
          ),
        ),
        title: Text(
          '${visit['visit_type']} • ${visit['result']}',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('$dateText\n${visit['action_taken']}', maxLines: 3),
        isThreeLine: true,
      ),
    );
  }
}
