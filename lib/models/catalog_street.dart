class CatalogStreet {
  const CatalogStreet({
    required this.id,
    required this.nome,
    required this.bairro,
    required this.municipio,
    required this.lat,
    required this.lon,
    this.fromCommunity = false,
    this.distanceM,
    this.papel = 'proxima',
  });

  final String id;
  final String nome;
  final String bairro;
  final String municipio;
  final double lat;
  final double lon;

  final bool fromCommunity;

  final int? distanceM;

  final String papel;
}

class CatalogNeighborhood {
  const CatalogNeighborhood({
    required this.nome,
    required this.municipio,
    required this.qtdRuas,
  });

  final String nome;
  final String municipio;
  final int qtdRuas;
}

/// Situação do catálogo guardado no aparelho.
class CatalogInfo {
  const CatalogInfo({
    required this.versao,
    required this.ruas,
    required this.bairros,
    this.syncedAt,
  });

  final String versao;
  final int ruas;
  final int bairros;
  final DateTime? syncedAt;

  bool get isEmpty => versao.isEmpty;
}
