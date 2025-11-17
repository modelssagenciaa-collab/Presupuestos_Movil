import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../data/models/template.dart';
import '../data/models/client.dart';
import '../data/models/budget.dart';
import '../data/models/budget_item.dart';

class PdfService {
  static Future<Uint8List> generate({
    required TemplateModel template,
    required Client client,
    required Budget budget,
    required List<BudgetItem> items,
  }) async {
    final doc = pw.Document();
    final font = await PdfGoogleFonts.openSansRegular();
    doc.addPage(pw.MultiPage(
      build: (c) {
        final table = items.map((it) => [
          it.productId,
          it.quantity.toString(),
          it.totalPrice.toStringAsFixed(2)
        ]).toList();
        return [
          pw.Row(children: [
            pw.Text(template.title, style: pw.TextStyle(fontSize: 18, font: font)),
          ]),
          pw.SizedBox(height: 10),
          pw.Text('Cliente: ${client.name}'),
          pw.SizedBox(height: 10),
          pw.Table.fromTextArray(headers: ['Producto','Cantidad','Total'], data: table),
          pw.SizedBox(height: 10),
          pw.Text('Nota: ${budget.note}'),
          pw.Spacer(),
          pw.Text(template.footerText),
        ];
      }
    ));
    return doc.save();
  }

  static Future<void> previewAndPrint(Uint8List bytes) async {
    await Printing.layoutPdf(onLayout: (format) async => bytes);
  }
}
