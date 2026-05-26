import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import '../services/categoria_service.dart';
import '../database/app_database.dart';

class NovaCategoriaPage extends StatefulWidget {
  final Categoria? categoriaToEdit;
  
  const NovaCategoriaPage({super.key, this.categoriaToEdit});

  @override
  State<NovaCategoriaPage> createState() => _NovaCategoriaPageState();
}

class _NovaCategoriaPageState extends State<NovaCategoriaPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final CategoriaService _service = CategoriaService();

  // Opções de cores (Mais opções adicionadas)
  final List<String> _opcoesCoresHex = [
    "0xFFFFDCC6", "0xFF85F6E5", "0xFFDEE0FF", "0xFFFFDAD6", "0xFFE3E1EA",
    "0xFFFFD54F", "0xFF81C784", "0xFF64B5F6", "0xFFE57373", "0xFFF06292"
  ];
  
  // Opções de ícones
  final List<IconData> _opcoesIcones = [
    Icons.category, Icons.restaurant, Icons.directions_car, Icons.home,
    Icons.medical_services, Icons.movie, Icons.shopping_cart, Icons.fitness_center,
    Icons.school, Icons.pets, Icons.flight, Icons.work
  ];
  
  String _corSelecionadaHex = "0xFFFFDCC6";
  int _iconeSelecionadoCode = Icons.category.codePoint;

  @override
  void initState() {
    super.initState();
    // Se o usuário clicou para EDITAR, preenchemos os dados da categoria nos controladores!
    if (widget.categoriaToEdit != null) {
      _nomeController.text = widget.categoriaToEdit!.nome;
      _corSelecionadaHex = widget.categoriaToEdit!.corHex;
      _iconeSelecionadoCode = widget.categoriaToEdit!.iconeCode;
    }
  }

  void _salvar() async {
    if (_formKey.currentState!.validate()) {
      
      // VERIFICA SE É EDIÇÃO OU CRIAÇÃO
      if (widget.categoriaToEdit != null) {
        // Modo Edição: Cria um objeto Categoria completo com o ID existente
        final categoriaEditada = Categoria(
          id: widget.categoriaToEdit!.id,
          nome: _nomeController.text,
          corHex: _corSelecionadaHex,
          iconeCode: _iconeSelecionadoCode,
        );
        await _service.atualizarCategoria(categoriaEditada);
      } else {
        // Modo Criação: Cria via Companion (Drift gera o ID)
        final novaCategoria = CategoriasCompanion(
          nome: drift.Value(_nomeController.text),
          corHex: drift.Value(_corSelecionadaHex),
          iconeCode: drift.Value(_iconeSelecionadoCode),
        );
        await _service.salvarCategoria(novaCategoria);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.categoriaToEdit != null ? 'Categoria atualizada!' : 'Categoria criada!'),
            backgroundColor: const Color(0xFF007166),
          )
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool isEdicao = widget.categoriaToEdit != null;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(isEdicao ? "Editar Categoria" : "Nova Categoria", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: InputDecoration(
                  labelText: 'Nome da Categoria',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) => (value == null || value.isEmpty) ? 'Informe um nome' : null,
              ),
              const SizedBox(height: 24),
              
              // --- SELETOR DE CORES ---
              const Text("Escolha uma Cor:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _opcoesCoresHex.map((hexStr) {
                  Color cor = Color(int.parse(hexStr));
                  bool isSelecionada = _corSelecionadaHex == hexStr;
                  return GestureDetector(
                    onTap: () => setState(() => _corSelecionadaHex = hexStr),
                    child: Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: cor,
                        shape: BoxShape.circle,
                        border: isSelecionada ? Border.all(color: colorScheme.primary, width: 3) : null,
                      ),
                      child: isSelecionada ? Icon(Icons.check, color: colorScheme.primary) : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // --- SELETOR DE ÍCONES ---
              const Text("Escolha um Ícone:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _opcoesIcones.map((icone) {
                  bool isSelecionado = _iconeSelecionadoCode == icone.codePoint;
                  return GestureDetector(
                    onTap: () => setState(() => _iconeSelecionadoCode = icone.codePoint),
                    child: Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: isSelecionado ? colorScheme.primary.withValues(alpha: 0.1) : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: isSelecionado ? colorScheme.primary : Colors.grey.shade300),
                      ),
                      child: Icon(icone, color: isSelecionado ? colorScheme.primary : Colors.grey.shade600),
                    ),
                  );
                }).toList(),
              ),
              
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(isEdicao ? "Atualizar Categoria" : "Salvar Categoria", style: const TextStyle(fontSize: 16, color: Colors.white)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}