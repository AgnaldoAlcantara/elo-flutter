class Property {
  const Property({
    required this.id,
    required this.street,
    required this.streetId,
    required this.number,
    required this.neighborhood,
    required this.type,
    this.unit,
    this.complement,
    this.notes,
    this.latitude,
    this.longitude,
    this.syncStatus = 'pending',
  });

  final int? id;
  final String street;
  final String streetId;
  final String number;
  final String neighborhood;
  final String type;
  final String? unit;
  final String? complement;
  final String? notes;
  final double? latitude;
  final double? longitude;
  final String syncStatus;

  String get displayAddress =>
      '$street, $number${unit == null || unit!.isEmpty ? '' : ' • $unit'}';

  Map<String, Object?> toMap() => {
    'id': id,
    'street': street,
    'number': number,
    'neighborhood': neighborhood,
    'type': type,
    'unit': unit,
    'complement': complement,
    'notes': notes,
    'latitude': latitude,
    'longitude': longitude,
    'sync_status': syncStatus,
  };

  factory Property.fromMap(Map<String, Object?> map) => Property(
    id: map['id'] as int?,
    street: map['street'] as String,
    streetId: map['streetId'] as String,
    number: map['number'] as String,
    neighborhood: map['neighborhood'] as String,
    type: map['type'] as String,
    unit: map['unit'] as String?,
    complement: map['complement'] as String?,
    notes: map['notes'] as String?,
    latitude: (map['latitude'] as num?)?.toDouble(),
    longitude: (map['longitude'] as num?)?.toDouble(),
    syncStatus: (map['sync_status'] as String?) ?? 'pending',
  );
}
