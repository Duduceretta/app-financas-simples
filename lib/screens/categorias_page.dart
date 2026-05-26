import 'package:financas_simples/screens/nova_categoria_page.dart';
import 'package:flutter/material.dart';
import '../services/categoria_service.dart';
import '../database/app_database.dart';

class CategoriasPage extends StatefulWidget {
  const CategoriasPage({super.key});

  @override
  State<CategoriasPage> createState() => _CategoriasPageState();
}

class _CategoriasPageState extends State<CategoriasPage> {
  final CategoriaService _service = CategoriaService();

  // Helper para converter a string Hex do banco (ex: "0xFF85F6E5") de volta para Color
  Color _corDeHex(String hexString) {
    return Color(int.parse(hexString));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        title: Text("Minhas Categorias", style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
      ),
      
      // GRID VIEW REATIVO AO BANCO DE DADOS
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: StreamBuilder<List<Categoria>>(
          stream: _service.escutarCategorias(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final categorias = snapshot.data ?? [];

            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.95,
              ),
              // +1 para o botão de "Nova Categoria" no final
              itemCount: categorias.length + 1,
              itemBuilder: (context, index) {
                if (index == categorias.length) {
                  return _buildAddCategoryCard(colorScheme, context);
                }
                return _buildCategoryCard(categorias[index]);
              },
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // 2 é o índice de "Categorias"
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/cadastro');
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFF2EFF9),
        selectedItemColor: colorScheme.secondary,
        unselectedItemColor: Colors.grey[700],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), activeIcon: Icon(Icons.dashboard), label: "Início"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: "Transações"),
          BottomNavigationBarItem(icon: Icon(Icons.category_outlined), activeIcon: Icon(Icons.category), label: "Categorias"), 
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), activeIcon: Icon(Icons.bar_chart), label: "Relatórios"),
        ],
      ),
    );
  }

  Future<void> _confirmarExclusao(BuildContext context, Categoria cat) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Categoria'),
        content: Text('Deseja realmente excluir a categoria "${cat.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: const Text('Não', style: TextStyle(color: Colors.grey))
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('Sim', style: TextStyle(color: Color(0xFFBA1A1A)))
          ),
        ],
      ),
    );

    if (confirmar == true) {
      await _service.excluirCategoria(cat.id);
    }
  }

  // --- WIDGET DO CARD DA CATEGORIA REAL ---
  Widget _buildCategoryCard(Categoria categoria) {
    Color corFundo = _corDeHex(categoria.corHex);
    Color corIcone = Color.fromRGBO(
      (corFundo.r * 255 * 0.5).toInt(), 
      (corFundo.g * 255 * 0.5).toInt(), 
      (corFundo.b * 255 * 0.5).toInt(), 
      1.0
    );

    return InkWell(
      onTap: () {
        // Envia a categoria atual para a tela de formulário
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => NovaCategoriaPage(categoriaToEdit: categoria),
        ));
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(color: corFundo, shape: BoxShape.circle),
                    // Transforma o código int salvo no banco de volta em IconData
                    child: Icon(IconData(categoria.iconeCode, fontFamily: 'MaterialIcons'), color: corIcone, size: 28),
                  ),
                  const SizedBox(height: 12),
                  Text(categoria.nome, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87)),
                ],
              ),
            ),
            Positioned(
              top: 4, right: 4,
              child: IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: Colors.grey[400],
                onPressed: () => _confirmarExclusao(context, categoria), // <-- ACIONA O POPUP
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- CARD "NOVA CATEGORIA" ---
  Widget _buildAddCategoryCard(ColorScheme colorScheme, BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/nova_categoria'), // Navega para a tela de criação
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF4F2FC),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade300, width: 1.5),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56, height: 56,
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.add, color: Colors.grey, size: 28),
              ),
              const SizedBox(height: 12),
              Text("Nova\nCategoria", textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[600])),
            ],
          ),
        ),
      ),
    );
  }
}