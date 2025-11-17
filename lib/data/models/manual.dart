class Manual {
  final String id;
  final String name;
  Manual({required this.id, required this.name});
  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory Manual.fromMap(Map<String,dynamic> m) => Manual(id: m['id'], name: m['name']);
}
