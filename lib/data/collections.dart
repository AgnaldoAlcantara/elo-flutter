import 'package:isar_community/isar.dart';

part 'collections.g.dart';

@Collection(accessor: 'properties')
class PropertyDoc {
  Id id = Isar.autoIncrement;
  late String street;
  String streetId = '';
  late String number;
  late String neighborhood;
  late String type;
  String? unit;
  String? complement;
  String? notes;
  double latitude = 0;
  double longitude = 0;
  bool hasLocation = false;

  String syncStatus = 'pending';
  String? serverId;
  DateTime createdAt = DateTime.now();
}

@Collection(accessor: 'visits')
class VisitDoc {
  Id id = Isar.autoIncrement;
  late int propertyId;
  late String visitType;
  late String result;
  bool? hadFocus;
  late String actionTaken;
  late DateTime visitedAt;
  String? observations;
  String? photoPath;

  String syncStatus = 'pending';
  String? serverId;
}

@Collection(accessor: 'catalogStreets')
class StreetDoc {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String streetId;
  late String nome;
  late String bairro;
  late String municipio;
  double lat = 0;
  double lon = 0;

  String? geometriaJson;

  String fonte = 'catalogo';

  late String busca;

  @Index()
  late String bairroBusca;
}

@Collection(accessor: 'catalogNeighborhoods')
class NeighborhoodDoc {
  Id id = Isar.autoIncrement;
  late String nome;
  late String municipio;
  int qtdRuas = 0;
}

@Collection(accessor: 'catalogMeta')
class CatalogMetaDoc {
  Id id = 0;

  String versao = '';
  int ruas = 0;
  int bairros = 0;
  DateTime? syncedAt;
  DateTime? checkedAt;
}
