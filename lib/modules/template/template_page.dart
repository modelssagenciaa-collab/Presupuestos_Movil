import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/template.dart';
import '../../data/db/app_database.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class TemplatePage extends StatefulWidget {
  @override
  _TemplatePageState createState() => _TemplatePageState();
}

class _TemplatePageState extends State<TemplatePage> {
  final titleCtrl = TextEditingController();
  final headerCtrl = TextEditingController();
  final footerCtrl = TextEditingController();
  String primary = '#3F51B5';
  String secondary = '#FF5722';

  void load() async {
    final db = AppDatabase.db;
    final res = await db.query('template');
    if (res.isNotEmpty) {
      final t = res.first;
      titleCtrl.text = t['title'] ?? '';
      headerCtrl.text = t['header_text'] ?? '';
      footerCtrl.text = t['footer_text'] ?? '';
      primary = t['primary_color'] ?? primary;
      secondary = t['secondary_color'] ?? secondary;
      setState((){});
    }
  }

  void save() async {
    final db = AppDatabase.db;
    final exists = (await db.query('template')).isNotEmpty;
    final model = TemplateModel(id: exists ? (await db.query('template')).first['id'] : Uuid().v4(),
      title: titleCtrl.text, headerText: headerCtrl.text, footerText: footerCtrl.text, logoPath: '', primaryColor: primary, secondaryColor: secondary);
    if (exists) {
      await db.update('template', model.toMap(), where: 'id=?', whereArgs: [model.id]);
    } else {
      await db.insert('template', model.toMap());
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Plantilla guardada')));
  }

  @override
  void initState(){ super.initState(); load(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editor de Plantilla')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView(children: [
          TextField(controller: titleCtrl, decoration: InputDecoration(labelText: 'Título')),
          TextField(controller: headerCtrl, decoration: InputDecoration(labelText: 'Encabezado')),
          TextField(controller: footerCtrl, decoration: InputDecoration(labelText: 'Pie de página')),
          SizedBox(height: 12),
          Text('Color principal'),
          ElevatedButton(onPressed: () async {
            Color c = Color(int.parse(primary.substring(1,7), radix:16) + 0xFF000000);
            showDialog(context: context, builder: (cxt) => AlertDialog(
              title: Text('Selecciona color'),
              content: SingleChildScrollView(
                child: ColorPicker(pickerColor: c, onColorChanged: (col){ primary = '#'+col.value.toRadixString(16).substring(2); }),
              ),
              actions: [TextButton(onPressed: ()=>Navigator.pop(context), child: Text('Cerrar'))],
            ));
          }, child: Text('Editar color principal')),
          SizedBox(height: 12),
          ElevatedButton(onPressed: save, child: Text('Guardar plantilla')),
        ]),
      ),
    );
  }
}
