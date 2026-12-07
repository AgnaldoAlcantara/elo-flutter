import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../app.dart';
import '../../models/property.dart';

class PropertyFormPage extends ConsumerStatefulWidget {
  const PropertyFormPage({
    super.key,
    this.street = '',
    this.number = '',
    this.neighborhood = '',
  });
  final String street;
  final String number;
  final String neighborhood;
  @override
  ConsumerState<PropertyFormPage> createState() => _PropertyFormPageState();
}

class _PropertyFormPageState extends ConsumerState<PropertyFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _street = TextEditingController();
  final _number = TextEditingController();
  final _neighborhood = TextEditingController();
  final _unit = TextEditingController();
  final _complement = TextEditingController();
  String _type = 'Casa';
  bool _saving = false;
  @override
  void initState() {
    super.initState();
    _street.text = widget.street;
    _number.text = widget.number;
    _neighborhood.text = widget.neighborhood;
  }

  @override
  void dispose() {
    _street.dispose();
    _number.dispose();
    _neighborhood.dispose();
    _unit.dispose();
    _complement.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Campo obrigatório.' : null;
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final street = _street.text.trim();
    final number = _number.text.trim();
    final neighborhood = _neighborhood.text.trim();
    final unit = _unit.text.trim();
    final db = ref.read(databaseProvider);
    final addressAlreadyExists = await db.addressExists(
      street: street,
      number: number,
      neighborhood: neighborhood,
    );
    if (!mounted) return;
    if (addressAlreadyExists && unit.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Este número já está cadastrado. Selecione o imóvel existente ou informe a unidade, como fundos ou 2º andar.',
          ),
        ),
      );
      return;
    }
    final unitAlreadyExists = await db.addressUnitExists(
      street: street,
      number: number,
      neighborhood: neighborhood,
      unit: unit.isEmpty ? null : unit,
    );
    if (!mounted) return;
    if (unitAlreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Este imóvel já existe. Selecione-o na lista para registrar a visita.',
          ),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    await ref
        .read(databaseProvider)
        .saveProperty(
          Property(
            id: null,
            street: street,
            number: number,
            neighborhood: neighborhood,
            type: _type,
            unit: unit.isEmpty ? null : unit,
            complement: _complement.text.trim().isEmpty
                ? null
                : _complement.text.trim(),
          ),
        );
    ref.read(syncServiceProvider).onLocalChange();
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Cadastrar imóvel',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    body: Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: EloDengueApp.teal.withValues(alpha: .1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.home_work_outlined,
                  color: EloDengueApp.teal,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Identificação do imóvel',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: EloDengueApp.navy,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Confira o endereço identificado e informe os dados do imóvel.',
                      style: TextStyle(
                        color: Color(0xFF71818A),
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          _fieldLabel('Rua ou avenida'),
          TextFormField(
            controller: _street,
            validator: _required,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(hintText: 'Ex.: Rua das Flores'),
          ),
          const SizedBox(height: 16),
          _fieldLabel('Bairro'),
          TextFormField(
            controller: _neighborhood,
            validator: _required,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(hintText: 'Nome do bairro'),
          ),
          const SizedBox(height: 16),
          _fieldLabel('Número'),
          TextFormField(
            controller: _number,
            validator: _required,
            decoration: const InputDecoration(hintText: 'Ex.: 120 ou s/n'),
          ),
          const SizedBox(height: 16),
          _fieldLabel('Tipo de imóvel'),
          DropdownButtonFormField<String>(
            initialValue: _type,
            items: const [
              'Casa',
              'Apartamento',
              'Comércio',
              'Terreno',
              'Outro',
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (value) => setState(() => _type = value ?? 'Casa'),
          ),
          const SizedBox(height: 16),
          _fieldLabel('Unidade ou identificação (opcional)'),
          TextFormField(
            controller: _unit,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'Ex.: casa dos fundos, 2º andar',
            ),
          ),
          const SizedBox(height: 16),
          _fieldLabel('Complemento (opcional)'),
          TextFormField(
            controller: _complement,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'Bloco, referência ou detalhe',
            ),
          ),
          const SizedBox(height: 26),
          FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
            label: const Text('Salvar no aparelho'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'O registro fica salvo offline e poderá ser enviado quando a conexão com a API estiver pronta.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF71818A)),
          ),
        ],
      ),
    ),
  );
}

Widget _fieldLabel(String label) => Padding(
  padding: const EdgeInsets.only(bottom: 8),
  child: Text(
    label,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      color: EloDengueApp.navy,
    ),
  ),
);
