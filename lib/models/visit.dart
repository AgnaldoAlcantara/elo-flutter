class Visit {
  const Visit({
    required this.propertyId,
    required this.visitType,
    required this.result,
    required this.hadFocus,
    required this.actionTaken,
    required this.visitedAt,
    this.observations,
    this.photoPath,
  });

  final int propertyId;
  final String visitType;
  final String result;
  final bool? hadFocus;
  final String actionTaken;
  final DateTime visitedAt;
  final String? observations;
  final String? photoPath;

  Map<String, Object?> toMap() => {
    'property_id': propertyId,
    'visit_type': visitType,
    'result': result,
    'had_focus': hadFocus == null ? null : (hadFocus! ? 1 : 0),
    'action_taken': actionTaken,
    'visited_at': visitedAt.toIso8601String(),
    'observations': observations,
    'photo_path': photoPath,
    'sync_status': 'pending',
  };
}
