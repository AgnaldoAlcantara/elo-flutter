import 'dart:math' as math;
import 'dart:convert';
import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../models/catalog_street.dart';
import '../models/property.dart';
import '../models/visit.dart';
import 'collections.dart';
import 'text_normalize.dart';

class LocalDatabase {
  LocalDatabase._();
  static final instance = LocalDatabase._();
  Future<Isar>? _opening;

  Future<Isar> get database => _opening ??= _open();

  Future<Isar> _open() async {
    final dir = await getApplicationDocumentsDirectory();
    return Isar.open(
      [
        PropertyDocSchema,
        VisitDocSchema,
        StreetDocSchema,
        NeighborhoodDocSchema,
        CatalogMetaDocSchema,
      ],
      directory: dir.path,
      name: 'elodengue',
    );
  }

  Property _toProperty(PropertyDoc d) => Property(
    id: d.id,
    street: d.street,
    streetId: d.streetId,
    number: d.number,
    neighborhood: d.neighborhood,
    type: d.type,
    unit: d.unit,
    complement: d.complement,
    notes: d.notes,
    latitude: d.hasLocation ? d.latitude : null,
    longitude: d.hasLocation ? d.longitude : null,
    syncStatus: d.syncStatus,
  );

  Map<String, Object?> _visitMap(VisitDoc v, PropertyDoc? p) => {
    'id': v.id,
    'property_id': v.propertyId,
    'visit_type': v.visitType,
    'result': v.result,
    'had_focus': v.hadFocus == null ? null : (v.hadFocus! ? 1 : 0),
    'action_taken': v.actionTaken,
    'visited_at': v.visitedAt.toLocal().toIso8601String(),
    'observations': v.observations,
    'photo_path': v.photoPath,
    'sync_status': v.syncStatus,
    'server_id': v.serverId,
    'street': p?.street,
    'number': p?.number,
    'neighborhood': p?.neighborhood,
    'unit': p?.unit,
    'property_type': p?.type,
    'property_server_id': p?.serverId,
    'property_sync_status': p?.syncStatus,
  };

  Future<int> saveProperty(Property property) async {
    final db = await database;
    final doc = PropertyDoc()
      ..street = property.street
      ..streetId = property.streetId
      ..number = property.number
      ..neighborhood = property.neighborhood
      ..type = property.type
      ..unit = property.unit
      ..complement = property.complement
      ..notes = property.notes
      ..latitude = property.latitude ?? 0
      ..longitude = property.longitude ?? 0
      ..hasLocation = property.latitude != null && property.longitude != null;
    return db.writeTxn(() => db.properties.put(doc));
  }

  Future<bool> addressUnitExists({
    required String street,
    required String number,
    required String neighborhood,
    required String? unit,
  }) async {
    final db = await database;
    final base = db.properties
        .filter()
        .streetEqualTo(street.trim(), caseSensitive: false)
        .and()
        .numberEqualTo(number.trim(), caseSensitive: false)
        .and()
        .neighborhoodEqualTo(neighborhood.trim(), caseSensitive: false)
        .and();
    final u = unit?.trim();
    final found = (u == null || u.isEmpty)
        ? await base.unitIsNull().findFirst()
        : await base.unitEqualTo(u, caseSensitive: false).findFirst();
    return found != null;
  }

  Future<bool> addressExists({
    required String street,
    required String number,
    required String neighborhood,
  }) async {
    final db = await database;
    final found = await db.properties
        .filter()
        .streetEqualTo(street.trim(), caseSensitive: false)
        .and()
        .numberEqualTo(number.trim(), caseSensitive: false)
        .and()
        .neighborhoodEqualTo(neighborhood.trim(), caseSensitive: false)
        .findFirst();
    return found != null;
  }

  Future<List<Property>> getProperties({String query = ''}) async {
    final db = await database;
    final q = query.trim();
    final docs = q.isEmpty
        ? await db.properties.where().findAll()
        : await db.properties
              .filter()
              .streetContains(q, caseSensitive: false)
              .or()
              .numberContains(q, caseSensitive: false)
              .or()
              .neighborhoodContains(q, caseSensitive: false)
              .findAll();
    docs.sort((a, b) {
      var c = a.street.toLowerCase().compareTo(b.street.toLowerCase());
      if (c != 0) return c;
      c = a.number.toLowerCase().compareTo(b.number.toLowerCase());
      if (c != 0) return c;
      return (a.unit ?? '').toLowerCase().compareTo(
        (b.unit ?? '').toLowerCase(),
      );
    });
    return docs.map(_toProperty).toList();
  }

  Future<Property?> getProperty(int id) async {
    final doc = await (await database).properties.get(id);
    return doc == null ? null : _toProperty(doc);
  }

  Future<int> saveVisit(Visit visit) async {
    final db = await database;
    final doc = VisitDoc()
      ..propertyId = visit.propertyId
      ..visitType = visit.visitType
      ..result = visit.result
      ..hadFocus = visit.hadFocus
      ..actionTaken = visit.actionTaken
      ..visitedAt = visit.visitedAt
      ..observations = visit.observations
      ..photoPath = visit.photoPath;
    return db.writeTxn(() => db.visits.put(doc));
  }

  Future<List<Map<String, Object?>>> getVisitHistory(int propertyId) async {
    final db = await database;
    final visits = await db.visits
        .filter()
        .propertyIdEqualTo(propertyId)
        .sortByVisitedAtDesc()
        .findAll();
    return visits.map((v) => _visitMap(v, null)).toList();
  }

  Future<int> countProperties() async => (await database).properties.count();

  Future<int> countVisitsToday() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day + 1);
    return (await database).visits
        .filter()
        .visitedAtBetween(start, end, includeUpper: false)
        .count();
  }

  Future<int> countVisitsThisMonth() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 1);
    return (await database).visits
        .filter()
        .visitedAtBetween(start, end, includeUpper: false)
        .count();
  }

  Future<List<Map<String, Object?>>> getAllVisits() async {
    final db = await database;
    final visits = await db.visits.where().sortByVisitedAtDesc().findAll();
    return _withProperties(db, visits);
  }

  Future<List<Map<String, Object?>>> _withProperties(
    Isar db,
    List<VisitDoc> visits,
  ) async {
    final ids = visits.map((v) => v.propertyId).toSet().toList();
    final found = await db.properties.getAll(ids);
    final byId = {
      for (final property in found.whereType<PropertyDoc>()) property.id: property,
    };
    return [
      for (final v in visits)
        if (byId[v.propertyId] != null) _visitMap(v, byId[v.propertyId]),
    ];
  }

  Future<int> countPending() => _countByStatus('pending');
  Future<int> countRejected() => _countByStatus('rejected');

  Future<int> _countByStatus(String status) async {
    final db = await database;
    final props = await db.properties
        .filter()
        .syncStatusEqualTo(status)
        .count();
    final visits = await db.visits.filter().syncStatusEqualTo(status).count();
    return props + visits;
  }

  Future<void> _migrateLegacyPropertyData(Isar db) async {
    final docs = await db.properties.where().findAll();
    if (docs.isEmpty) return;

    // Migra as coordenadas que versões anteriores guardavam no arquivo JSON.
    final dir = await getApplicationDocumentsDirectory();
    final legacyFile = File(
      '${dir.path}${Platform.pathSeparator}property_locations.json',
    );
    Map<String, dynamic> legacyLocations = {};
    if (await legacyFile.exists()) {
      try {
        final decoded = jsonDecode(await legacyFile.readAsString());
        if (decoded is Map) {
          legacyLocations = Map<String, dynamic>.from(decoded);
        }
      } catch (_) {
        // Um arquivo antigo inválido não deve impedir a sincronização.
      }
    }

    // O catálogo usa codigo_catalogo como ID externo. Para imóveis antigos,
    // só associaremos a rua quando nome + bairro apontarem para uma única
    // entrada; nomes homônimos não serão resolvidos por aproximação.
    final catalogStreets = await db.catalogStreets.where().findAll();
    final changed = <PropertyDoc>[];
    for (final property in docs) {
      var dirty = false;

      final legacy = legacyLocations[property.id.toString()];
      if (!property.hasLocation && legacy is Map) {
        final lat = (legacy['lat'] as num?)?.toDouble();
        final lon = (legacy['lon'] as num?)?.toDouble();
        if (lat != null && lon != null) {
          property.latitude = lat;
          property.longitude = lon;
          property.hasLocation = true;
          dirty = true;
        }
      }

      if (property.streetId.isEmpty && catalogStreets.isNotEmpty) {
        final matches = catalogStreets.where((street) =>
            normalizeText(street.nome) == normalizeText(property.street) &&
            normalizeText(street.bairro) ==
                normalizeText(property.neighborhood)).toList();
        final ids = matches.map((street) => street.streetId).toSet();
        if (ids.length == 1) {
          property.streetId = ids.single;
          dirty = true;
        }
      }

      if (dirty) changed.add(property);
    }

    if (changed.isNotEmpty) {
      await db.writeTxn(() => db.properties.putAll(changed));
    }
  }

  Future<List<Property>> getPendingProperties() async {
    final db = await database;
    await _migrateLegacyPropertyData(db);
    final docs = await db.properties
        .filter()
        .syncStatusEqualTo('pending')
        .findAll();
    docs.sort((a, b) => a.id.compareTo(b.id));
    return docs.map(_toProperty).toList();
  }

  Future<List<Map<String, Object?>>> getPendingVisits() async {
    final db = await database;
    final visits = await db.visits
        .filter()
        .syncStatusEqualTo('pending')
        .sortByVisitedAt()
        .findAll();
    return _withProperties(db, visits);
  }

  Future<void> markPropertySynced(
    int id,
    String serverId, {
    double? latitude,
    double? longitude,
  }) async {
    final db = await database;
    await db.writeTxn(() async {
      final doc = await db.properties.get(id);
      if (doc == null) return;
      doc.syncStatus = 'synced';
      doc.serverId = serverId;
      if (latitude != null && longitude != null) {
        doc.latitude = latitude;
        doc.longitude = longitude;
        doc.hasLocation = true;
      }
      await db.properties.put(doc);
    });
  }
  Future<void> markPropertyRejected(int id) =>
      _markProperty(id, 'rejected', null);
  Future<void> markVisitSynced(int id, String serverId) =>
      _markVisit(id, 'synced', serverId);
  Future<void> markVisitRejected(int id) => _markVisit(id, 'rejected', null);

  Future<void> _markProperty(int id, String status, String? serverId) async {
    final db = await database;
    await db.writeTxn(() async {
      final doc = await db.properties.get(id);
      if (doc == null) return;
      doc.syncStatus = status;
      if (serverId != null) doc.serverId = serverId;
      await db.properties.put(doc);
    });
  }

  Future<void> _markVisit(int id, String status, String? serverId) async {
    final db = await database;
    await db.writeTxn(() async {
      final doc = await db.visits.get(id);
      if (doc == null) return;
      doc.syncStatus = status;
      if (serverId != null) doc.serverId = serverId;
      await db.visits.put(doc);
    });
  }

  Future<CatalogInfo> catalogInfo() async {
    final m = await (await database).catalogMeta.get(0);
    return CatalogInfo(
      versao: m?.versao ?? '',
      ruas: m?.ruas ?? 0,
      bairros: m?.bairros ?? 0,
      syncedAt: m?.syncedAt,
    );
  }

  Future<void> touchCatalogChecked() async {
    final db = await database;
    await db.writeTxn(() async {
      final m = await db.catalogMeta.get(0);
      if (m == null) return;
      m.checkedAt = DateTime.now();
      await db.catalogMeta.put(m);
    });
  }

  String? _geometryJson(Object? raw) {
    if (raw == null) return null;
    if (raw is String) {
      if (raw.trim().isEmpty) return null;
      jsonDecode(raw); 
      return raw;
    }
    if (raw is List) return jsonEncode(raw);
    throw FormatException('Formato de geometria de rua inválido');
  }

  Future<void> replaceCatalog({
    required String versao,
    required List<Map<String, dynamic>> ruas,
    required List<Map<String, dynamic>> bairros,
    Object? geometriasBairros,
  }) async {
    final db = await database;
    final streetDocs = [
      for (final r in ruas)
        StreetDoc()
          ..streetId = r['id'] as String
          ..nome = r['nome'] as String
          ..bairro = (r['bairro'] as String?) ?? ''
          ..municipio = (r['municipio'] as String?) ?? ''
          ..lat = (r['lat'] as num).toDouble()
          ..lon = (r['lon'] as num).toDouble()
          ..geometriaJson = _geometryJson(r['linhas'] ?? r['geometria'])
          ..fonte = (r['fonte'] as String?) ?? 'catalogo'
          ..busca = normalizeText(r['nome'] as String)
          ..bairroBusca = normalizeText((r['bairro'] as String?) ?? ''),
    ];
    final hoodDocs = [
      for (final b in bairros)
        NeighborhoodDoc()
          ..nome = b['nome'] as String
          ..municipio = (b['municipio'] as String?) ?? ''
          ..qtdRuas = (b['qtd_ruas'] as num?)?.toInt() ?? 0,
    ];
    final geometryFile = await _neighborhoodGeometryFile(versao);
    final geometryJson = jsonEncode(geometriasBairros ?? const {});
    await geometryFile.writeAsString(geometryJson, flush: true);

    await db.writeTxn(() async {
      await db.catalogStreets.clear();
      await db.catalogNeighborhoods.clear();
      await db.catalogStreets.putAll(streetDocs);
      await db.catalogNeighborhoods.putAll(hoodDocs);
      final now = DateTime.now();
      await db.catalogMeta.put(
        CatalogMetaDoc()
          ..versao = versao
          ..ruas = streetDocs.length
          ..bairros = hoodDocs.length
          ..syncedAt = now
          ..checkedAt = now,
      );
    });
  }

  Future<File> _neighborhoodGeometryFile(String versao) async {
    final dir = await getApplicationDocumentsDirectory();
    final key = base64Url.encode(utf8.encode(versao)).replaceAll('=', '');
    return File('${dir.path}${Platform.pathSeparator}bairros_$key.json');
  }

  Future<CatalogNeighborhood?> neighborhoodAtPosition(
    double lat,
    double lon,
  ) async {
    final info = await catalogInfo();
    if (info.isEmpty) return null;

    final file = await _neighborhoodGeometryFile(info.versao);
    if (!await file.exists()) return null;

    final decoded = jsonDecode(await file.readAsString());
    final entries = <Map<String, dynamic>>[];

    if (decoded is Map) {
      for (final value in decoded.values) {
        if (value is Map) entries.add(Map<String, dynamic>.from(value));
      }
    } else if (decoded is List) {
      for (final value in decoded) {
        if (value is Map) entries.add(Map<String, dynamic>.from(value));
      }
    }

    final neighborhoods = await getNeighborhoods();
    for (final entry in entries) {
      final rawGeometry = entry['geometry'] ?? entry['geometria'];
      if (rawGeometry == null) continue;

      final geometry = rawGeometry is String
          ? jsonDecode(rawGeometry)
          : rawGeometry;
      if (geometry is! Map) continue;

      final type = geometry['type']?.toString();
      final coordinates = geometry['coordinates'];
      if (coordinates is! List) continue;

      final polygons = <List<dynamic>>[];
      if (type == 'Polygon') {
        polygons.add(coordinates);
      } else if (type == 'MultiPolygon') {
        for (final polygon in coordinates) {
          if (polygon is List) polygons.add(polygon);
        }
      }

      var contains = false;
      for (final polygon in polygons) {
        if (polygon.isEmpty || polygon.first is! List) continue;
        final rings = polygon.cast<dynamic>();
        final outer = _pointInRing(lon, lat, rings.first as List);
        if (!outer) continue;

        var insideHole = false;
        for (final hole in rings.skip(1)) {
          if (hole is List && _pointInRing(lon, lat, hole)) {
            insideHole = true;
            break;
          }
        }
        if (!insideHole) {
          contains = true;
          break;
        }
      }

      if (!contains) continue;

      final name = (entry['nome'] ?? entry['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      final normalized = normalizeText(name);
      for (final neighborhood in neighborhoods) {
        if (normalizeText(neighborhood.nome) == normalized) {
          return neighborhood;
        }
      }
      return CatalogNeighborhood(nome: name, municipio: '', qtdRuas: 0);
    }
    return null;
  }

  bool _pointInRing(double lon, double lat, List ring) {
    if (ring.length < 3) return false;
    var inside = false;
    for (var i = 0, j = ring.length - 1; i < ring.length; j = i++) {
      final a = ring[i];
      final b = ring[j];
      if (a is! List || b is! List || a.length < 2 || b.length < 2) {
        continue;
      }
      final ax = (a[0] as num).toDouble();
      final ay = (a[1] as num).toDouble();
      final bx = (b[0] as num).toDouble();
      final by = (b[1] as num).toDouble();

      final cross = (lon - ax) * (by - ay) - (lat - ay) * (bx - ax);
      if (cross.abs() < 1e-10 &&
          lon >= math.min(ax, bx) - 1e-10 &&
          lon <= math.max(ax, bx) + 1e-10 &&
          lat >= math.min(ay, by) - 1e-10 &&
          lat <= math.max(ay, by) + 1e-10) {
        return true;
      }

      final intersects =
          ((ay > lat) != (by > lat)) &&
          (lon < (bx - ax) * (lat - ay) / (by - ay) + ax);
      if (intersects) inside = !inside;
    }
    return inside;
  }

  Future<List<CatalogNeighborhood>> getNeighborhoods() async {
    final docs = await (await database).catalogNeighborhoods.where().findAll();
    docs.sort((a, b) => normalizeText(a.nome).compareTo(normalizeText(b.nome)));
    return [
      for (final d in docs)
        CatalogNeighborhood(
          nome: d.nome,
          municipio: d.municipio,
          qtdRuas: d.qtdRuas,
        ),
    ];
  }

  Future<List<CatalogStreet>> searchStreets(
    String query, {
    String? neighborhood,
    double? lat,
    double? lon,
    int limit = 8,
  }) async {
    final nq = normalizeText(query);
    if (nq.length < 2) return const [];
    final db = await database;
    final q = db.catalogStreets.filter().buscaContains(nq);
    final hood = neighborhood == null ? '' : normalizeText(neighborhood);
    final docs = hood.isEmpty
        ? await q.findAll()
        : await q.and().bairroBuscaEqualTo(hood).findAll();

    final hasPos = lat != null && lon != null;
    final ranked = <_Ranked>[];
    for (final d in docs) {
      final pos = d.busca.indexOf(nq);
      final wordStart = pos == 0 || d.busca.contains(' $nq');
      ranked.add(
        _Ranked(
          d,
          pos == 0 ? 0 : (wordStart ? 1 : 2),
          hasPos ? distanceMeters(lat, lon, d.lat, d.lon) : 0,
        ),
      );
    }
    ranked.sort((a, b) {
      var c = a.tier.compareTo(b.tier);
      if (c != 0) return c;
      c = a.dist.compareTo(b.dist);
      if (c != 0) return c;
      return a.doc.busca.compareTo(b.doc.busca);
    });
    final seen = <String>{};
    final out = <CatalogStreet>[];
    for (final r in ranked) {
      if (!seen.add('${r.doc.busca}|${r.doc.bairroBusca}')) continue;
      out.add(
        CatalogStreet(
          id: r.doc.streetId,
          nome: r.doc.nome,
          bairro: r.doc.bairro,
          municipio: r.doc.municipio,
          lat: r.doc.lat,
          lon: r.doc.lon,
          fromCommunity: r.doc.fonte == 'comunidade',
          distanceM: hasPos ? r.dist.round() : null,
        ),
      );
      if (out.length >= limit) break;
    }
    return out;
  }

  Future<List<CatalogStreet>> streetsAtPosition(
    double lat,
    double lon, {
    double? heading,
    double maxDistanceM = 60,
  }) async {
    final db = await database;
    final dLat = 0.035;
    final dLon = 0.045;
    final docs = await db.catalogStreets
        .filter()
        .latBetween(lat - dLat, lat + dLat)
        .and()
        .lonBetween(lon - dLon, lon + dLon)
        .findAll();

    final candidates = <_GeometryCandidate>[];
    for (final doc in docs) {
      final lines = _decodeLines(doc.geometriaJson);
      if (lines.isEmpty) continue;
      _GeometryCandidate? best;
      for (final line in lines) {
        if (line.length < 2) continue;
        final measure = _measureLine(line, lat, lon);
        if (measure != null &&
            (best == null || measure.distanceM < best.distanceM)) {
          best = _GeometryCandidate(doc, line, measure);
        }
      }
      if (best != null) candidates.add(best);
    }
    candidates.sort((a, b) => a.distanceM.compareTo(b.distanceM));
    if (candidates.isEmpty) return const [];

    final current = candidates.first;
    if (current.distanceM > maxDistanceM) return const [];

    final nodeStreets = <String, Map<String, StreetDoc>>{};
    for (final doc in docs) {
      final key = normalizeText(doc.nome);
      if (key == normalizeText(current.doc.nome)) continue;
      for (final line in _decodeLines(doc.geometriaJson)) {
        for (final point in line) {
          final node = _nodeKey(point);
          final atNode = nodeStreets[node] ??= {};
          final existing = atNode[key];
          if (existing == null ||
              (existing.bairro != current.doc.bairro &&
                  doc.bairro == current.doc.bairro)) {
            atNode[key] = doc;
          }
        }
      }
    }

    final line = _chainStreetLines(docs, current.doc, current.line);
    final lineMeasure = _measureLine(line, lat, lon) ?? current.measure;
    final cumulative = <double>[0];
    for (var i = 0; i < line.length - 1; i++) {
      cumulative.add(cumulative.last + _distanceLonLat(line[i], line[i + 1]));
    }
    final measure = lineMeasure;
    final intersections = <_Intersection>[];
    for (var i = 0; i < line.length; i++) {
      final others = nodeStreets[_nodeKey(line[i])];
      if (others == null || others.isEmpty) continue;
      for (final other in others.values) {
        intersections.add(_Intersection(cumulative[i], other, line[i]));
      }
    }

    const localIntersectionRadiusM = 60.0;
    final localIntersections = <String, _Intersection>{};
    final currentName = normalizeText(current.doc.nome);
    for (final doc in docs) {
      if (normalizeText(doc.nome) != currentName) continue;
      for (final currentLine in _decodeLines(doc.geometriaJson)) {
        for (final point in currentLine) {
          final others = nodeStreets[_nodeKey(point)];
          if (others == null || others.isEmpty) continue;
          final distance = _distanceMeters(lat, lon, point[1], point[0]);
          if (distance > localIntersectionRadiusM) continue;
          for (final other in others.values) {
            final candidate = _Intersection(0, other, point);
            final existing = localIntersections[other.streetId];
            final candidateDistance = _distanceMeters(
              lat,
              lon,
              point[1],
              point[0],
            );
            final existingDistance = existing == null
                ? double.infinity
                : _distanceMeters(
                    lat,
                    lon,
                    existing.point[1],
                    existing.point[0],
                  );
            if (candidateDistance < existingDistance) {
              localIntersections[other.streetId] = candidate;
            }
          }
        }
      }
    }

    var previous = intersections
        .where((x) => x.alongM < measure.alongM - 8)
        .toList();
    var next = intersections
        .where((x) => x.alongM > measure.alongM + 8)
        .toList();
    previous.sort((a, b) => b.alongM.compareTo(a.alongM));
    next.sort((a, b) => a.alongM.compareTo(b.alongM));

    if (heading != null && measure.segmentIndex < line.length - 1) {
      final bearing = _bearing(
        line[measure.segmentIndex],
        line[measure.segmentIndex + 1],
      );
      final delta = ((heading - bearing + 540) % 360) - 180;
      if (delta.abs() > 90) {
        final swap = previous;
        previous = next;
        next = swap;
      }
    }

    CatalogStreet toStreet(
      StreetDoc d, {
      String papel = 'proxima',
      int? distance,
    }) => CatalogStreet(
      id: d.streetId,
      nome: d.nome,
      bairro: d.bairro,
      municipio: d.municipio,
      lat: d.lat,
      lon: d.lon,
      fromCommunity: d.fonte == 'comunidade',
      distanceM: distance,
      papel: papel,
    );

    final result = <CatalogStreet>[];
    final addedIds = <String>{};
    void addStreet(CatalogStreet street) {
      if (addedIds.add(street.id)) result.add(street);
    }

    if (previous.isNotEmpty) {
      final p = previous.first;
      addStreet(
        toStreet(
          p.street,
          papel: 'cruzamento_anterior',
          distance: _distanceMeters(lat, lon, p.point[1], p.point[0]).round(),
        ),
      );
    }
    addStreet(
      toStreet(
        current.doc,
        papel: 'atual',
        distance: current.distanceM.round(),
      ),
    );

    final localSorted = localIntersections.values.toList()
      ..sort(
        (a, b) => _distanceMeters(
          lat,
          lon,
          a.point[1],
          a.point[0],
        ).compareTo(_distanceMeters(lat, lon, b.point[1], b.point[0])),
      );
    for (final intersection in localSorted) {
      addStreet(
        toStreet(
          intersection.street,
          papel: 'cruzamento_local',
          distance: _distanceMeters(
            lat,
            lon,
            intersection.point[1],
            intersection.point[0],
          ).round(),
        ),
      );
    }

    if (next.isNotEmpty) {
      final n = next.first;
      addStreet(
        toStreet(
          n.street,
          papel: 'proximo_cruzamento',
          distance: _distanceMeters(lat, lon, n.point[1], n.point[0]).round(),
        ),
      );
    }
    return result;
  }

  List<List<List<double>>> _decodeLines(String? json) {
    if (json == null || json.isEmpty) return const [];
    try {
      final raw = jsonDecode(json) as List;
      return [
        for (final line in raw)
          [
            for (final point in (line as List))
              if (point is List && point.length >= 2)
                [(point[0] as num).toDouble(), (point[1] as num).toDouble()],
          ],
      ];
    } catch (_) {
      return const [];
    }
  }

  List<List<double>> _chainStreetLines(
    List<StreetDoc> docs,
    StreetDoc current,
    List<List<double>> nearestLine,
  ) {
    final name = normalizeText(current.nome);
    final available = <String, List<List<double>>>{};
    for (final doc in docs) {
      if (normalizeText(doc.nome) != name) continue;
      for (final candidate in _decodeLines(doc.geometriaJson)) {
        if (candidate.length < 2) continue;
        final key = '${_nodeKey(candidate.first)}>${_nodeKey(candidate.last)}';
        available[key] = candidate;
      }
    }
    final chain = List<List<double>>.from(nearestLine);
    final used = <String>{
      '${_nodeKey(nearestLine.first)}>${_nodeKey(nearestLine.last)}',
    };
    var changed = true;
    while (changed && used.length < 12) {
      changed = false;
      for (final entry in available.entries) {
        if (used.contains(entry.key)) continue;
        final candidate = entry.value;
        if (_nodeKey(candidate.first) == _nodeKey(chain.last)) {
          chain.addAll(candidate.skip(1));
        } else if (_nodeKey(candidate.last) == _nodeKey(chain.last)) {
          chain.addAll(candidate.reversed.skip(1));
        } else if (_nodeKey(candidate.last) == _nodeKey(chain.first)) {
          chain.insertAll(0, candidate.take(candidate.length - 1));
        } else if (_nodeKey(candidate.first) == _nodeKey(chain.first)) {
          chain.insertAll(0, candidate.reversed.take(candidate.length - 1));
        } else {
          continue;
        }
        used.add(entry.key);
        changed = true;
        break;
      }
    }
    return chain;
  }

  _LineMeasure? _measureLine(List<List<double>> line, double lat, double lon) {
    _LineMeasure? best;
    var along = 0.0;
    for (var i = 0; i < line.length - 1; i++) {
      final a = line[i], b = line[i + 1];
      final length = _distanceLonLat(a, b);
      final projection = _project(lat, lon, a, b);
      final candidate = _LineMeasure(
        projection.distanceM,
        along + length * projection.t,
        i,
      );
      if (best == null || candidate.distanceM < best.distanceM) {
        best = candidate;
      }
      along += length;
    }
    return best;
  }

  _Projection _project(double lat, double lon, List<double> a, List<double> b) {
    final cosLat = math.cos(lat * math.pi / 180);
    final px = (lon - a[0]) * cosLat * 111320;
    final py = (lat - a[1]) * 110574;
    final dx = (b[0] - a[0]) * cosLat * 111320;
    final dy = (b[1] - a[1]) * 110574;
    final den = dx * dx + dy * dy;
    final t = (den == 0 ? 0.0 : ((px * dx + py * dy) / den).clamp(0.0, 1.0))
        .toDouble();
    return _Projection(
      math.sqrt(math.pow(px - t * dx, 2) + math.pow(py - t * dy, 2)),
      t,
    );
  }

  double _distanceLonLat(List<double> a, List<double> b) =>
      _distanceMeters(a[1], a[0], b[1], b[0]);

  double _distanceMeters(double lat1, double lon1, double lat2, double lon2) {
    final dx =
        (lon2 - lon1) * math.cos((lat1 + lat2) / 2 * math.pi / 180) * 111320;
    final dy = (lat2 - lat1) * 110574;
    return math.sqrt(dx * dx + dy * dy);
  }

  double _bearing(List<double> a, List<double> b) {
    final dx = (b[0] - a[0]) * math.cos((a[1] + b[1]) / 2 * math.pi / 180);
    final dy = b[1] - a[1];
    return (math.atan2(dx, dy) * 180 / math.pi + 360) % 360;
  }

  String _nodeKey(List<double> point) =>
      '${point[0].toStringAsFixed(7)},${point[1].toStringAsFixed(7)}';

  Future<List<CatalogStreet>> nearbyStreets(
    double lat,
    double lon, {
    int limit = 6,
    List<double> radii = const [300, 600, 1200, 2500],
  }) async {
    final db = await database;
    var result = <CatalogStreet>[];
    for (final radius in radii) {
      final dLat = radius / 110574;
      final dLon = radius / (111320 * math.cos(lat * math.pi / 180));
      final docs = await db.catalogStreets
          .filter()
          .latBetween(lat - dLat, lat + dLat)
          .and()
          .lonBetween(lon - dLon, lon + dLon)
          .findAll();
      final ranked = <_Ranked>[];
      for (final d in docs) {
        final dist = distanceMeters(lat, lon, d.lat, d.lon);
        if (dist <= radius) ranked.add(_Ranked(d, 0, dist));
      }
      ranked.sort((a, b) => a.dist.compareTo(b.dist));
      final seen = <String>{};
      result = [];
      for (final r in ranked) {
        if (!seen.add(r.doc.busca)) continue;
        result.add(
          CatalogStreet(
            id: r.doc.streetId,
            nome: r.doc.nome,
            bairro: r.doc.bairro,
            municipio: r.doc.municipio,
            lat: r.doc.lat,
            lon: r.doc.lon,
            fromCommunity: r.doc.fonte == 'comunidade',
            distanceM: r.dist.round(),
          ),
        );
        if (result.length >= limit) break;
      }
      if (result.length >= limit) break;
    }
    return result;
  }

  Future<List<CatalogStreet>> streetsOfNeighborhood(String neighborhood) async {
    final docs = await (await database).catalogStreets
        .filter()
        .bairroBuscaEqualTo(normalizeText(neighborhood))
        .findAll();
    docs.sort((a, b) => a.busca.compareTo(b.busca));
    return [
      for (final d in docs)
        CatalogStreet(
          id: d.streetId,
          nome: d.nome,
          bairro: d.bairro,
          municipio: d.municipio,
          lat: d.lat,
          lon: d.lon,
          fromCommunity: d.fonte == 'comunidade',
        ),
    ];
  }
}

class _Ranked {
  _Ranked(this.doc, this.tier, this.dist);
  final StreetDoc doc;
  final int tier;
  final double dist;
}

class _GeometryCandidate {
  _GeometryCandidate(this.doc, this.line, this.measure);
  final StreetDoc doc;
  final List<List<double>> line;
  final _LineMeasure measure;
  double get distanceM => measure.distanceM;
}

class _LineMeasure {
  _LineMeasure(this.distanceM, this.alongM, this.segmentIndex);
  final double distanceM;
  final double alongM;
  final int segmentIndex;
}

class _Projection {
  _Projection(this.distanceM, this.t);
  final double distanceM;
  final double t;
}

class _Intersection {
  _Intersection(this.alongM, this.street, this.point);
  final double alongM;
  final StreetDoc street;
  final List<double> point;
}
