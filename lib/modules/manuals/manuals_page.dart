import 'package:flutter/material.dart';
import '../../data/repositories/manual_repository.dart';

class ManualsPage extends StatefulWidget {
  @override
  _ManualsPageState createState() => _ManualsPageState();
}

class _ManualsPageState extends State<ManualsPage> {
  final repo = ManualRepository();
  final controller = TextEditingController();
  List manuals = [];

  void load() async {
    final m = await repo.getAll();
    setState(() => manuals = m);
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Manuales')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(controller: controller, decoration: InputDecoration(labelText: 'Nuevo manual')),
            SizedBox(height: 8),
            ElevatedButton(onPressed: () async {
              if (controller.text.trim().isEmpty) return;
              await repo.insert(controller.text.trim());
              controller.clear();
              load();
            }, child: Text('Crear manual')),
            Expanded(
              child: ListView.builder(
                itemCount: manuals.length,
                itemBuilder: (_, i) {
                  final m = manuals[i];
                  return ListTile(title: Text(m.name), trailing: IconButton(icon: Icon(Icons.delete), onPressed: () async {
                    await repo.delete(m.id);
                    load();
                  }));
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
