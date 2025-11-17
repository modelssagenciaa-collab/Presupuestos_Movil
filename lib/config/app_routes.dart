import 'package:flutter/material.dart';
import '../modules/manuals/manuals_page.dart';
import '../modules/clients/clients_page.dart';
import '../modules/budgets/budgets_page.dart';
import '../modules/template/template_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String manuals = '/manuals';
  static const String clients = '/clients';
  static const String budgets = '/budgets';
  static const String template = '/template';

  static Map<String, WidgetBuilder> get routes => {
    home: (c) => HomePage(),
    manuals: (c) => ManualsPage(),
    clients: (c) => ClientsPage(),
    budgets: (c) => BudgetsPage(),
    template: (c) => TemplatePage(),
  };
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Presupuestos')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.list),
              label: Text('Manuales'),
              onPressed: () => Navigator.pushNamed(context, AppRoutes.manuals),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.person),
              label: Text('Clientes'),
              onPressed: () => Navigator.pushNamed(context, AppRoutes.clients),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.receipt_long),
              label: Text('Presupuestos'),
              onPressed: () => Navigator.pushNamed(context, AppRoutes.budgets),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.article),
              label: Text('Plantilla PDF'),
              onPressed: () => Navigator.pushNamed(context, AppRoutes.template),
            ),
          ],
        ),
      ),
    );
  }
}
