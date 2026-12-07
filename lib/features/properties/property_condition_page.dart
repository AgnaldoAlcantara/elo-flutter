import 'package:flutter/material.dart';

import '../../app.dart';
import '../../models/property.dart';
import '../visits/visit_form_page.dart';
import '../visits/visit_review_page.dart';

class PropertyConditionPage extends StatefulWidget {
  const PropertyConditionPage({super.key, required this.property});
  final Property property;
  @override
  State<PropertyConditionPage> createState() => _PropertyConditionPageState();
}

class _PropertyConditionPageState extends State<PropertyConditionPage> {
  String _condition = 'Imóvel aberto';
  final _options = const [
    ('Imóvel aberto', Icons.door_front_door_outlined),
    ('Imóvel fechado', Icons.door_back_door_outlined),
    ('Acesso não autorizado', Icons.block_outlined),
  ];
  Future<void> _continue() async {
    if (_condition == 'Imóvel aberto') {
      final saved = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) =>
              VisitFormPage(property: widget.property, result: _condition),
        ),
      );
      if (saved == true && mounted) Navigator.of(context).pop(true);
    } else {
      final saved = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => VisitReviewPage(
            property: widget.property,
            result: _condition,
            hadFocus: null,
            actionTaken: 'Programar retorno',
          ),
        ),
      );
      if (saved == true && mounted) Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Como está o imóvel?',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    body: Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            children: [
              _AddressCard(property: widget.property),
              const SizedBox(height: 24),
              ..._options.map((entry) {
                final selected = _condition == entry.$1;
                return Card(
                  color: selected ? const Color(0xFFE7F7F3) : Colors.white,
                  child: ListTile(
                    minVerticalPadding: 20,
                    onTap: () => setState(() => _condition = entry.$1),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFEAF5F7),
                      child: Icon(entry.$2, color: EloDengueApp.navy),
                    ),
                    title: Text(
                      entry.$1,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    trailing: Icon(
                      selected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: selected
                          ? EloDengueApp.teal
                          : const Color(0xFF9BAAB0),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _continue,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Continuar'),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.property});
  final Property property;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE4F6F3),
        child: Icon(Icons.home_outlined, color: EloDengueApp.teal),
      ),
      title: Text(
        property.displayAddress,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text('${property.type} • ${property.neighborhood}'),
    ),
  );
}
