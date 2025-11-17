import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/client.dart';
import '../../data/repositories/client_repository.dart';

class ClientsPage extends StatefulWidget {
  @override
  _ClientsPageState createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  final repo = ClientRepository();
  final _name = TextEditingController();
  final _company = TextEditingController();
  List<Client> clients = [];

  void load() async {
    final c = await repo.getAll();
    setState(() => clients = c);
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  void create() async {
    final id = Uuid().v4();
    final client = Client(
      id: id,
      name: _name.text.trim(),
      company: _company.text.trim(),
      phone: '',
      email: '',
      address: '',
      city: '',
      document: '',
      notes: '',
    );
    await repo.insert(client);
    _name.clear(); _company.clear();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Clientes')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(children: [
          TextField(controller: _name, decoration: InputDecoration(labelText: 'Nombre')),
          TextField(controller: _company, decoration: InputDecoration(labelText: 'Empresa')),
          ElevatedButton(onPressed: create, child: Text('Crear cliente')),
          Expanded(child: ListView.builder(
            itemCount: clients.length,
            itemBuilder: (_, i) {
              final c = clients[i];
              return ListTile(title: Text(c.name), subtitle: Text(c.company ?? ''), trailing: IconButton(icon: Icon(Icons.delete), onPressed: () async {
                await repo.delete(c.id);
                load();
              }));
            },
          ))
        ]),
      ),
    );
  }
}
