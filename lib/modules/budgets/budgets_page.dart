import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/repositories/client_repository.dart';
import '../../data/repositories/manual_repository.dart';
import '../../data/db/app_database.dart';
import '../../data/models/budget.dart';
import '../../data/models/budget_item.dart';
import '../../services/pdf_service.dart';
import '../../data/models/template.dart';
import '../../data/models/client.dart';
import 'package:intl/intl.dart';

class BudgetsPage extends StatefulWidget {
  @override
  _BudgetsPageState createState() => _BudgetsPageState();
}

class _BudgetsPageState extends State<BudgetsPage> {
  final clientRepo = ClientRepository();
  final manualRepo = ManualRepository();
  List clients = [], manuals = [];
  String? selectedClientId;
  String? selectedManualId;
  final noteCtrl = TextEditingController();

  void load() async {
    clients = await clientRepo.getAll();
    manuals = await manualRepo.getAll();
    setState((){});
  }

  @override
  void initState(){
    super.initState();
    load();
  }

  Future<void> createBudget() async {
    if (selectedClientId==null || selectedManualId==null) return;
    final id = Uuid().v4();
    final createdAt = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final budget = Budget(id: id, manualId: selectedManualId!, clientId: selectedClientId!, note: noteCtrl.text, createdAt: createdAt);
    final db = AppDatabase.db;
    await db.insert('budgets', budget.toMap());
    // no items for now; create an empty budget and open preview
    final clientMap = (await db.query('clients', where: 'id=?', whereArgs: [selectedClientId!])).first;
    final client = Client.fromMap(clientMap);
    final templateMap = (await db.query('template')).isEmpty ? null : (await db.query('template')).first;
    final template = templateMap==null ? TemplateModel(id: 'default') : TemplateModel.fromMap(templateMap);
    final items = <BudgetItem>[];
    final bytes = await PdfService.generate(template: template, client: client, budget: budget, items: items);
    await PdfService.previewAndPrint(bytes);
    setState((){});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Presupuestos')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedClientId,
              hint: Text('Seleccionar cliente'),
              items: clients.map<DropdownMenuItem<String>>((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
              onChanged: (v) => setState(()=>selectedClientId=v),
            ),
            DropdownButtonFormField<String>(
              value: selectedManualId,
              hint: Text('Seleccionar manual'),
              items: manuals.map<DropdownMenuItem<String>>((m) => DropdownMenuItem(value: m.id, child: Text(m.name))).toList(),
              onChanged: (v) => setState(()=>selectedManualId=v),
            ),
            TextField(controller: noteCtrl, decoration: InputDecoration(labelText: 'Nota personalizada')),
            SizedBox(height: 8),
            ElevatedButton(onPressed: createBudget, child: Text('Crear y generar PDF')),
          ],
        ),
      ),
    );
  }
}
