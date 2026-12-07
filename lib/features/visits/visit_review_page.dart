import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../app.dart';
import '../../models/property.dart';
import '../../models/visit.dart';

class VisitReviewPage extends ConsumerStatefulWidget {
  const VisitReviewPage({
    super.key,
    required this.property,
    required this.result,
    required this.hadFocus,
    required this.actionTaken,
    this.observations,
    this.photoPath,
  });
  final Property property;
  final String result;
  final bool? hadFocus;
  final String actionTaken;
  final String? observations;
  final String? photoPath;
  @override
  ConsumerState<VisitReviewPage> createState() => _VisitReviewPageState();
}

class _VisitReviewPageState extends ConsumerState<VisitReviewPage> {
  bool _saving = false;
  Future<void> _save() async {
    setState(() => _saving = true);
    await ref
        .read(databaseProvider)
        .saveVisit(
          Visit(
            propertyId: widget.property.id!,
            visitType: 'Rotina',
            result: widget.result,
            hadFocus: widget.hadFocus,
            actionTaken: widget.actionTaken,
            visitedAt: DateTime.now(),
            observations: widget.observations,
            photoPath: widget.photoPath,
          ),
        );
    ref.read(syncServiceProvider).onLocalChange();
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Revisar visita',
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
                  Text(
                    widget.property.displayAddress,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: EloDengueApp.navy,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${widget.property.type}${widget.property.unit?.isNotEmpty == true ? ' • ${widget.property.unit}' : ''}',
                    style: const TextStyle(color: Color(0xFF71818A)),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Visita',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  _SummaryLine(label: 'Check-in', value: _date(DateTime.now())),
                  _SummaryLine(
                    label: 'Resultado da visita',
                    value: widget.result,
                  ),
                  if (widget.hadFocus != null)
                    _SummaryLine(
                      label: 'Focos encontrados',
                      value: widget.hadFocus! ? 'Sim' : 'Não',
                    ),
                  if (widget.actionTaken.isNotEmpty)
                    _SummaryLine(
                      label: 'Medidas adotadas',
                      value: widget.actionTaken,
                    ),
                  if (widget.observations?.isNotEmpty == true)
                    _SummaryLine(
                      label: 'Observações',
                      value: widget.observations!,
                    ),
                  if (widget.photoPath != null) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'Foto',
                      style: TextStyle(
                        color: Color(0xFF60747D),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        File(widget.photoPath!),
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Ao salvar, o registro ficará armazenado neste aparelho até ser sincronizado com a API.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF71818A)),
          ),
        ],
      ),
      bottomSheet: SafeArea(
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(_saving ? 'Salvando...' : 'Salvar visita'),
            ),
          ),
        ),
      ),
    );
  }
}

String _date(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} • ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF60747D),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: EloDengueApp.navy,
          ),
        ),
        const Divider(height: 18),
      ],
    ),
  );
}
