class Client {
  final String id;
  final String name;
  final String company;
  final String phone;
  final String email;
  final String address;
  final String city;
  final String document;
  final String notes;
  Client({required this.id, required this.name, this.company='', this.phone='', this.email='', this.address='', this.city='', this.document='', this.notes=''});
  Map<String,dynamic> toMap() => {'id': id,'name': name,'company': company,'phone': phone,'email': email,'address': address,'city': city,'document': document,'notes': notes};
  factory Client.fromMap(Map<String,dynamic> m) => Client(
    id: m['id'], name: m['name'], company: m['company'] ?? '', phone: m['phone'] ?? '', email: m['email'] ?? '',
    address: m['address'] ?? '', city: m['city'] ?? '', document: m['document'] ?? '', notes: m['notes'] ?? '');
}
