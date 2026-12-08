import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/providers.dart';
import '../../app.dart';
import '../../data/local_database.dart';
import '../../models/catalog_street.dart';
import '../../services/location_service.dart';
import 'property_select_page.dart';

const _ink = Color(0xFF0F3441);
const _brand = Color(0xFF0F4C5C);
const _bg = Color(0xFFF4FAFA);
const _muted = Color(0xFF5E7782);
const _border = Color(0xFFDCE8E8);

enum _Phase { loading, ready, noPosition, noCatalog }

class LocatePropertyPage extends ConsumerStatefulWidget {
  const LocatePropertyPage({super.key});

  @override
  ConsumerState<LocatePropertyPage> createState() => _LocatePropertyPageState();
}

class _LocatePropertyPageState extends ConsumerState<LocatePropertyPage> {
  LocalDatabase get _db => ref.read(databaseProvider);
  final _searchCtrl = TextEditingController();
  Timer? _debounce;
  StreamSubscription<Position>? _positionSubscription;
  int _positionRefreshToken = 0;

  _Phase _phase = _Phase.loading;
  double? _lat;
  double? _lon;
  List<CatalogStreet> _nearby = const [];
  List<CatalogStreet>? _results; 
  CatalogStreet? _selected;
  String? _currentNeighborhood;
  bool _selectionUsesGps = true;
  int _searchToken = 0;

  @override
  void initState() {
    super.initState();
    _locate();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _positionSubscription?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _locate({bool syncCatalog = false}) async {
    setState(() => _phase = _Phase.loading);

    if (syncCatalog) {
      await ref.read(catalogSyncServiceProvider).sync(force: true);
    }
    final info = await _db.catalogInfo();
    if (!mounted) return;
    if (info.isEmpty) {
      setState(() => _phase = _Phase.noCatalog);
      return;
    }

    double? lat;
    double? lon;
    double? heading;
    try {
      final pos = await LocationService.currentPosition();
      lat = pos.latitude;
      lon = pos.longitude;
      heading = pos.heading >= 0 ? pos.heading : null;
    } catch (_) {
      final last = await LocationService.lastKnownPosition();
      lat = last?.latitude;
      lon = last?.longitude;
    }
    if (!mounted) return;
    if (lat == null || lon == null) {
      setState(() => _phase = _Phase.noPosition);
      return;
    }

    final streets = await _db.streetsAtPosition(lat, lon, heading: heading);
    final neighborhood = await _db.neighborhoodAtPosition(lat, lon);
    if (!mounted) return;
    setState(() {
      _lat = lat;
      _lon = lon;
      _nearby = streets;
      _currentNeighborhood = neighborhood?.nome;
      _selectionUsesGps = true;
      final currentStreet = streets.where((s) => s.papel == 'atual').toList();
      _selected = currentStreet.isNotEmpty
          ? currentStreet.first
          : (streets.isEmpty ? null : streets.first);
      _phase = _Phase.ready;
    });
    _startGpsTracking();
    if (_searchCtrl.text.trim().length >= 2) _runSearch(_searchCtrl.text);
  }

  void _startGpsTracking() {
    _positionSubscription?.cancel();
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen(
      _onGpsPosition,
      onError: (_) {
      },
    );
  }

  Future<void> _onGpsPosition(Position position) async {
    if (!mounted) return;
    final lat = position.latitude;
    final lon = position.longitude;
    setState(() {
      _lat = lat;
      _lon = lon;
    });

    final token = ++_positionRefreshToken;
    try {
      final streets = await _db.streetsAtPosition(
        lat,
        lon,
        heading: position.heading >= 0 ? position.heading : null,
      );
      final neighborhood = await _db.neighborhoodAtPosition(lat, lon);
      if (!mounted || token != _positionRefreshToken) return;
      setState(() {
        _nearby = streets;
        _currentNeighborhood = neighborhood?.nome;
      });
      if (_searchCtrl.text.trim().length >= 2) {
        _runSearch(_searchCtrl.text);
      }
    } catch (_) {
      // Mantém as ruas já carregadas se uma atualização pontual falhar.
    }
  }

  void _onSearchChanged(String text) {
    _debounce?.cancel();
    if (text.trim().length < 2) {
      _searchToken++;
      setState(() => _results = null);
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: 250),
      () => _runSearch(text),
    );
  }

  Future<void> _runSearch(String text) async {
    final token = ++_searchToken;
    final found = await _db.searchStreets(text, lat: _lat, lon: _lon);
    if (!mounted || token != _searchToken) return;
    setState(() => _results = found);
  }

  Future<void> _continue() async {
    final street = _selected;
    if (street == null) return;
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PropertySelectPage(
          initialStreet: street.nome,
          initialStreetId: street.id,
          initialNeighborhood: _selectionUsesGps
              ? (_currentNeighborhood ?? street.bairro)
              : street.bairro,
        ),
      ),
    );
    if (saved == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Positioned(
            top: -150,
            right: -120,
            child: Container(
              width: 400,
              height: 400,
              decoration: const BoxDecoration(
                color: Color(0xFFCBEEE8),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _header(),
                Expanded(child: _body()),
                _continueButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(12, 14, 20, 12),
    child: Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.chevron_left, size: 34, color: _brand),
        ),
        const SizedBox(width: 4),
        const Text(
          'Localizar imóvel',
          style: TextStyle(
            color: _ink,
            fontSize: 29,
            fontWeight: FontWeight.w800,
            letterSpacing: -.5,
          ),
        ),
      ],
    ),
  );

  Widget _body() {
    switch (_phase) {
      case _Phase.loading:
        return const Center(child: CircularProgressIndicator());
      case _Phase.noCatalog:
        return _Message(
          icon: Icons.cloud_download_outlined,
          title: 'Catálogo de ruas não baixado',
          text:
              'Conecte o aparelho à internet uma vez para baixar o catálogo. '
              'Depois disso a busca funciona sem internet.',
          button: 'Baixar agora',
          onPressed: () => _locate(syncCatalog: true),
        );
      case _Phase.noPosition:
        return _Message(
          icon: Icons.location_searching,
          title: 'Não consegui obter sua posição',
          text:
              'Vá para um local aberto e tente de novo. Você também pode '
              'buscar a rua pelo nome.',
          button: 'Tentar de novo',
          onPressed: _locate,
        );
      case _Phase.ready:
        return _readyBody();
    }
  }

  Widget _readyBody() {
    final searching = _results != null;
    final list = searching ? _results! : _nearby;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
      children: [
        _searchField(),
        const SizedBox(height: 16),
        if (_lat != null && _lon != null)
          _LiveStreetMap(latitude: _lat!, longitude: _lon!),
        if (_currentNeighborhood?.isNotEmpty == true && !searching) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFE4F5F1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFB8DED6)),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_city, color: _brand),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Bairro identificado: $_currentNeighborhood',
                    style: const TextStyle(
                      color: _ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                searching ? 'Resultados da busca' : 'Rua atual e cruzamentos',
                style: const TextStyle(
                  color: Color(0xFF3D6975),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (!searching)
              IconButton(
                tooltip: 'Atualizar localização',
                onPressed: _locate,
                icon: const Icon(Icons.my_location, color: _brand, size: 22),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              searching ? 'Nenhuma rua encontrada com esse nome.' : 'Não foi possível identificar uma rua próxima pelas geometrias baixadas. Busque pelo nome.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted, height: 1.4),
            ),
          )
        else
          for (var i = 0; i < list.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _StreetCard(
                street: list[i],
                isCurrent: !searching && list[i].papel == 'atual',
                showNeighborhood: searching,
                selected: _selected?.id == list[i].id,
                onTap: () => setState(() {
                  _selected = list[i];
                  _selectionUsesGps = !searching;
                }),
              ),
            ),
      ],
    );
  }

  Widget _searchField() => TextField(
    controller: _searchCtrl,
    onChanged: _onSearchChanged,
    textCapitalization: TextCapitalization.words,
    style: const TextStyle(color: _ink, fontSize: 18),
    decoration: InputDecoration(
      hintText: 'Digite a rua',
      hintStyle: const TextStyle(color: _muted, fontSize: 18),
      prefixIcon: const Icon(Icons.search, color: _brand, size: 28),
      suffixIcon: _searchCtrl.text.isEmpty
          ? null
          : IconButton(
              icon: const Icon(Icons.close, color: _muted),
              onPressed: () {
                _searchCtrl.clear();
                _onSearchChanged('');
              },
            ),
      contentPadding: const EdgeInsets.symmetric(vertical: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF9DB6BC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF9DB6BC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: _brand, width: 1.6),
      ),
    ),
  );

  Widget _continueButton() => Padding(
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
    child: SizedBox(
      width: double.infinity,
      height: 62,
      child: FilledButton(
        onPressed: _selected == null ? null : _continue,
        style: FilledButton.styleFrom(
          backgroundColor: _brand,
          disabledBackgroundColor: _brand.withValues(alpha: .35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: const Text(
          'Continuar',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    ),
  );
}

class _StreetCard extends StatelessWidget {
  const _StreetCard({
    required this.street,
    required this.isCurrent,
    required this.showNeighborhood,
    required this.selected,
    required this.onTap,
  });

  final CatalogStreet street;
  final bool isCurrent;
  final bool showNeighborhood;
  final bool selected;
  final VoidCallback onTap;

  String get _chipText {
    if (isCurrent || street.papel == 'atual') return 'Rua atual';
    if (street.papel == 'cruzamento_anterior') return 'Cruzamento anterior';
    if (street.papel == 'cruzamento_local') {
      return 'Cruzamento próximo à localização';
    }
    if (street.papel == 'proximo_cruzamento') return 'Próximo cruzamento';
    final d = street.distanceM;
    final dist = d == null ? '' : _formatDistance(d);
    if (showNeighborhood) {
      return [
        if (street.bairro.isNotEmpty) street.bairro,
        if (dist.isNotEmpty) dist,
      ].join(' · ');
    }
    return dist.isEmpty ? 'Rua próxima' : 'Rua próxima · $dist';
  }

  @override
  Widget build(BuildContext context) {
    final text = _chipText;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: selected ? _brand : _border,
          width: selected ? 2.2 : 1.4,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 16, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      street.nome,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (text.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? const Color(0xFFDDF3A0)
                              : const Color(0xFFC8F0E8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          text,
                          style: TextStyle(
                            color: isCurrent
                                ? const Color(0xFF2F4A00)
                                : const Color(0xFF0B5B55),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: selected ? _brand : Colors.transparent,
                  shape: BoxShape.circle,
                  border: selected
                      ? null
                      : Border.all(color: const Color(0xFFA5BCC2), width: 2.4),
                ),
                child: selected
                    ? const Icon(Icons.check, color: Colors.white, size: 30)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _formatDistance(int m) {
  if (m < 1000) return '${((m / 10).round() * 10).clamp(10, 990)} m';
  return '${(m / 1000).toStringAsFixed(1).replaceAll('.', ',')} km';
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    required this.text,
    required this.button,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String text;
  final String button;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 32),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: const BoxDecoration(
            color: Color(0xFFCFEFE9),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 40, color: EloDengueApp.navy),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _ink,
            fontSize: 21,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _muted, fontSize: 15, height: 1.45),
        ),
        const SizedBox(height: 20),
        OutlinedButton(onPressed: onPressed, child: Text(button)),
      ],
    ),
  );
}

class _LiveStreetMap extends StatefulWidget {
  const _LiveStreetMap({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;

  @override
  State<_LiveStreetMap> createState() => _LiveStreetMapState();
}

class _LiveStreetMapState extends State<_LiveStreetMap> {
  final MapController _mapController = MapController();
  bool _mapReady = false;

  @override
  void didUpdateWidget(covariant _LiveStreetMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_mapReady &&
        (oldWidget.latitude != widget.latitude ||
            oldWidget.longitude != widget.longitude)) {
      _mapController.move(
        LatLng(widget.latitude, widget.longitude),
        _mapController.camera.zoom,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: AspectRatio(
        aspectRatio: 684 / 226,
        child: ColorFiltered(
          colorFilter: const ColorFilter.mode(
            Color(0x12C8F0E8),
            BlendMode.softLight,
          ),
          child: FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(widget.latitude, widget.longitude),
              initialZoom: 18.5,
              minZoom: 14,
              maxZoom: 20,
              onMapReady: () {
                _mapReady = true;
                _mapController.move(
                  LatLng(widget.latitude, widget.longitude),
                  17,
                );
              },
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.example.flutter_application_elo_dengue',
                maxZoom: 19,
                keepBuffer: 3,
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(widget.latitude, widget.longitude),
                    width: 54,
                    height: 54,
                    child: const _GpsMapMarker(),
                  ),
                ],
              ),
              ExpandableAttributionLayer(
                alignment: Alignment.bottomRight,
                initialExpansionDuration: Duration.zero,
                expandedBuilder: (context) => const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    '© OpenStreetMap contributors\n© CARTO',
                    textAlign: TextAlign.right,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GpsMapMarker extends StatelessWidget {
  const _GpsMapMarker();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 50,
        height: 50,
        decoration: const BoxDecoration(
          color: Color(0x669FD8D0),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 21,
                height: 21,
                decoration: const BoxDecoration(
                  color: _brand,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
