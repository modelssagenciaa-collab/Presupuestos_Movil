import 'package:flutter/material.dart';
import 'config/app_routes.dart';
import 'config/theme.dart';
import 'modules/manuals/manuals_page.dart';
import 'modules/clients/clients_page.dart';
import 'modules/budgets/budgets_page.dart';
import 'modules/template/template_page.dart';
import 'data/db/app_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDatabase.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Presupuestos',
      theme: AppTheme.light(),
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
