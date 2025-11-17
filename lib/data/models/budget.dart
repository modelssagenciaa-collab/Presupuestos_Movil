class Budget {
  final String id;
  final String manualId;
  final String clientId;
  final String note;
  final String createdAt;
  Budget({required this.id, required this.manualId, required this.clientId, this.note='', required this.createdAt});
  Map<String,dynamic> toMap() => {'id': id, 'manual_id': manualId, 'client_id': clientId, 'note': note, 'created_at': createdAt};
  factory Budget.fromMap(Map<String,dynamic> m) => Budget(id: m['id'], manualId: m['manual_id'], clientId: m['client_id'], note: m['note'] ?? '', createdAt: m['created_at']);
}
