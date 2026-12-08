import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../app.dart';
import '../../data/providers.dart';
import '../../models/property.dart';
import '../../services/location_service.dart';
import 'property_condition_page.dart';
import 'property_form_page.dart';

class PropertySelectPage extends ConsumerStatefulWidget {
  const PropertySelectPage({
    super.key,
    this.initialStreet = '',
    this.initialStreetId = '',
    this.initialNeighborhood = '',
  });


  final String initialStreet;
  final String initialStreetId;
  final String initialNeighborhood;
  @override
  ConsumerState<PropertySelectPage> createState() => _PropertySelectPageState();
}

class _PropertySelectPageState extends ConsumerState<PropertySelectPage> {
  final _street = TextEditingController();
  final _number = TextEditingController();
  Property? _selected;
  double? _currentLat;
  double? _currentLon;
  @override
  void initState() {
    super.initState();
    _street.text = widget.initialStreet;
    _loadNearbyContext();
  }

  Future<void> _loadNearbyContext() async {
    try {
      final position = await LocationService.currentPosition();
      if (!mounted) return;
      setState(() {
        _currentLat = position.latitude;
        _currentLon = position.longitude;
      });
    } catch (_) {
      // Sem GPS, mantém a ordenação alfabética/numeral já existente.
    }
  }

  double? _distanceTo(Property property) {
    if (_currentLat == null ||
        _currentLon == null ||
        property.latitude == null ||
        property.longitude == null) { return null; }
    return Geolocator.distanceBetween(
      _currentLat!,
      _currentLon!,
      property.latitude!,
      property.longitude!,
    );
  }

  @override
  void dispose() {
    _street.dispose();
    _number.dispose();
    super.dispose();
  }

  List<String> _streets(List<Property> all) =>
      all.map((p) => p.street).toSet().toList()..sort();
  List<Property> _matches(List<Property> all) {
    final street = _street.text.trim().toLowerCase();
    final number = _number.text.trim().toLowerCase();
    if (street.isEmpty) return const [];

    final onStreet = all.where(
      (property) => property.street.trim().toLowerCase() == street,
    );

    // Sem número digitado, mostra todos os imóveis da rua. Com número,
    // prioriza a correspondência exata e depois os números que começam
    // com o texto pesquisado (ex.: 12, 120, 125).
    final matches = number.isEmpty
        ? onStreet.toList()
        : onStreet
            .where((property) =>
                property.number.trim().toLowerCase().startsWith(number))
            .toList();

    matches.sort((a, b) {
      // Sem número digitado, a proximidade GPS tem prioridade absoluta.
      // Imóveis sem coordenadas ficam depois dos que têm posição conhecida.
      if (number.isEmpty && _currentLat != null && _currentLon != null) {
        final da = _distanceTo(a);
        final db = _distanceTo(b);
        if (da != null || db != null) {
          if (da == null) return 1;
          if (db == null) return -1;
          final byDistance = da.compareTo(db);
          if (byDistance != 0) return byDistance;
        }
      }
      final aNumber = a.number.trim().toLowerCase();
      final bNumber = b.number.trim().toLowerCase();
      final aExact = aNumber == number;
      final bExact = bNumber == number;
      if (aExact != bExact) return aExact ? -1 : 1;
      final byNumber = aNumber.compareTo(bNumber);
      if (byNumber != 0) return byNumber;
      return (a.unit ?? '').toLowerCase().compareTo(
            (b.unit ?? '').toLowerCase(),
          );
    });
    return matches;
  }

  Future<void> _register() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PropertyFormPage(
          street: widget.initialStreet,
          streetId: widget.initialStreetId,
          number: _number.text.trim(),
          neighborhood: widget.initialNeighborhood,
        ),
      ),
    );
    if (saved == true) {
      ref.invalidate(propertiesProvider);
      final all = await ref.read(propertiesProvider.future);
      final candidates = _matches(all);
      if (candidates.length == 1 && mounted) {
        setState(() => _selected = candidates.first);
      }
    }
  }

  Future<void> _continue() async {
    if (_selected == null) return;
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PropertyConditionPage(property: _selected!),
      ),
    );
    if (saved == true && mounted) {
      // Permanece na mesma rua para facilitar o registro da próxima visita.
      // A consulta é atualizada para incluir imóveis recém-sincronizados.
      ref.invalidate(propertiesProvider);
      await ref.read(propertiesProvider.future);
      if (!mounted) return;
      setState(() {
        _number.clear();
        _selected = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final propertiesAsync = ref.watch(propertiesProvider);
    final all = propertiesAsync.valueOrNull ?? const <Property>[];
    final streets = _streets(all);
    final matches = _matches(all);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Selecionar imóvel',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              children: [
                const Text(
                  'Busque o endereço',
                  style: TextStyle(
                    color: EloDengueApp.navy,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Confira a rua identificada, informe o número e selecione ou cadastre o imóvel.',
                  style: TextStyle(color: Color(0xFF71818A), height: 1.4),
                ),
                if (widget.initialNeighborhood.trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7F7F3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_city,
                          color: EloDengueApp.teal,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Bairro identificado pelo GPS: ${widget.initialNeighborhood}',
                            style: const TextStyle(
                              color: EloDengueApp.navy,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                TextField(
                  controller: _street,
                  readOnly: true,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Rua selecionada no catálogo',
                  ),
                ),
                if (_street.text.trim().isNotEmpty &&
                    !streets.any(
                      (street) =>
                          street.toLowerCase() ==
                          _street.text.trim().toLowerCase(),
                    ))
                  ...streets
                      .where(
                        (street) => street.toLowerCase().contains(
                          _street.text.trim().toLowerCase(),
                        ),
                      )
                      .take(5)
                      .map(
                        (street) => ListTile(
                          dense: true,
                          leading: const Icon(
                            Icons.signpost_outlined,
                            color: EloDengueApp.teal,
                          ),
                          title: Text(street),
                          onTap: () => setState(() {
                            _street.text = street;
                            _selected = null;
                          }),
                        ),
                      ),
                const SizedBox(height: 16),
                TextField(
                  controller: _number,
                  onChanged: (_) => setState(() => _selected = null),
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.numbers),
                    hintText: 'Número do imóvel',
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _number.text.trim().isEmpty
                      ? 'Imóveis cadastrados'
                      : 'Imóveis neste número',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: EloDengueApp.navy,
                  ),
                ),
                const SizedBox(height: 10),
                if (propertiesAsync.isLoading)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (propertiesAsync.hasError)
                  const Text('Não foi possível carregar os imóveis.')
                else if (matches.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        _street.text.trim().isEmpty
                            ? 'Informe a rua para visualizar os imóveis cadastrados.'
                            : _number.text.trim().isEmpty
                                ? 'Nenhum imóvel cadastrado nesta rua.'
                                : 'Nenhum imóvel encontrado com esse número. Você pode cadastrar um novo imóvel.',
                        style: const TextStyle(color: Color(0xFF71818A)),
                      ),
                    ),
                  )
                else
                  ...matches.map((property) {
                    final selected = _selected?.id == property.id;
                    return Card(
                      color: selected ? const Color(0xFFE7F7F3) : Colors.white,
                      child: ListTile(
                        onTap: () => setState(() => _selected = property),
                        leading: Icon(
                          Icons.home_work_outlined,
                          color: selected
                              ? EloDengueApp.teal
                              : EloDengueApp.navy,
                        ),
                        title: Text(
                          'Nº ${property.number} • ${property.type}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '${property.unit?.isNotEmpty == true ? property.unit : 'Unidade não especificada'}\n${property.neighborhood}',
                          maxLines: 2,
                        ),
                        trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_distanceTo(property) != null)
                            Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Text(
                                    _formatDistance(_distanceTo(property)!.round()),
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: EloDengueApp.navy,
                                ),
                              ),
                            ),
                            Icon(
                                selected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                                color: selected
                                ? EloDengueApp.teal
                                : const Color(0xFF9BAAB0),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                if (_street.text.trim().isNotEmpty &&
                    _number.text.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _register,
                    icon: const Icon(Icons.add),
                    label: Text(
                      matches.isEmpty
                          ? 'Cadastrar imóvel neste número'
                          : 'Cadastrar outra unidade neste número',
                    ),
                  ),
                ],
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _selected == null ? null : _continue,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Selecionar imóvel'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDistance(int meters) {
  if (meters < 1000) return '$meters m';
  return '${(meters / 1000).toStringAsFixed(1).replaceAll('.', ',')} km';
}
