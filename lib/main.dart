import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; 
import 'database/app_database.dart';
import 'screens/dashboard_page.dart';
import 'screens/cadastro_page.dart';
import 'screens/categorias_page.dart'; // <-- Nova importação
import 'screens/nova_categoria_page.dart'; // <-- Nova importação
import 'themes/app_theme.dart';

final db = AppDatabase();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await initializeDateFormatting('pt_BR'); 
  runApp(const FinancasApp());
}

class FinancasApp extends StatelessWidget {
  const FinancasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finanças Simples',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, 
      initialRoute: '/', 
      routes: {
        '/': (context) => const DashboardScreen(),
        '/cadastro': (context) => const CadastroPage(),
        '/categorias': (context) => const CategoriasPage(),
        '/nova_categoria': (context) => const NovaCategoriaPage(),
      },
    );
  }
}