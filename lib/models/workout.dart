class Workout {
  final int? id;
  final String name;
  final String type;
  final bool isFavorite;

  Workout({
    this.id,
    required this.name,
    required this.type,
    this.isFavorite = false,
  });

  Workout copyWith({int? id, String? name, String? type, bool? isFavorite}) {
    return Workout(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory Workout.fromMap(Map<String, dynamic> map) {
    return Workout(
      id: map['id'] as int?,
      name: map['name'] as String,
      type: map['type'] as String,
      isFavorite: (map['isFavorite'] as int) == 1,
    );
  }
}
