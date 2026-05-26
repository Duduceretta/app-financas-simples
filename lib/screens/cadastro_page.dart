import 'package:financas_simples/services/categoria_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' as drift;
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import '../services/lancamento_service.dart';
import '../database/app_database.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  final _valorController = TextEditingController();
  final _descricaoController = TextEditingController();
  
  bool isDespesa = false;
  DateTime _dataSelecionada = DateTime.now();
  int? _categoriaSelecionadaId;
  
  final LancamentoService _service = LancamentoService();
  final CategoriaService _categoriaService = CategoriaService();

  // FORMATADOR DINÂMICO PARA O CAMPO DE VALOR
  final CurrencyTextInputFormatter _formatter = CurrencyTextInputFormatter.currency(
    locale: 'pt_BR',
    symbol: '',
    decimalDigits: 2,
  );

  @override
  void dispose() {
    _valorController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _selecionarData(BuildContext context) async {
    final DateTime? dataEscolhida = await showDatePicker(
      context: context,
      initialDate: _dataSelecionada,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (dataEscolhida != null && dataEscolhida != _dataSelecionada) {
      setState(() {
        _dataSelecionada = dataEscolhida;
      });
    }
  }

  void _salvarLancamento() async {
    if (_formKey.currentState!.validate()) {
      // Pega o valor não formatado do formatador
      double valorTratado = _formatter.getUnformattedValue().toDouble();

      if(valorTratado <= 0) {
         ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Insira um valor maior que zero!'), backgroundColor: Color(0xFFBA1A1A)),
        );
        return;
      }

      if (_categoriaSelecionadaId == null) {
          ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Por favor, selecione uma categoria.'), backgroundColor: Color(0xFFBA1A1A)),
        );
        return;
      }

      final novoLancamento = LancamentosCompanion(
        descricao: drift.Value(_descricaoController.text),
        valor: drift.Value(valorTratado),
        data: drift.Value(_dataSelecionada),
        isReceita: drift.Value(!isDespesa),
        categoriaId: drift.Value(_categoriaSelecionadaId!),
      );

      await _service.salvarLancamento(novoLancamento);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lançamento salvo com sucesso!'),
            backgroundColor: Color(0xFF007166),
          ),
        );
        _valorController.clear();
        _descricaoController.clear();
        setState(() {
          isDespesa = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dateFormatter = DateFormat('dd \'de\' MMMM, yyyy', 'pt_BR');

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        title: const Text("Novo Lançamento", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // --- TOGGLE RECEITA/DESPESA ---
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isDespesa = false),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: !isDespesa ? const Color(0xFFCCFBF1) : Colors.transparent,
                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), bottomLeft: Radius.circular(24)),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (!isDespesa) const Icon(Icons.north_east, color: Color(0xFF006A60), size: 16),
                                    if (!isDespesa) const SizedBox(width: 4),
                                    Text("Receita", style: TextStyle(fontWeight: FontWeight.w600, color: !isDespesa ? const Color(0xFF006A60) : Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isDespesa = true),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isDespesa ? const Color(0xFFFFDAD6) : Colors.transparent,
                                  borderRadius: const BorderRadius.only(topRight: Radius.circular(24), bottomRight: Radius.circular(24)),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (isDespesa) const Icon(Icons.south_east, color: Color(0xFFBA1A1A), size: 16),
                                    if (isDespesa) const SizedBox(width: 4),
                                    Text("Despesa", style: TextStyle(fontWeight: FontWeight.w600, color: isDespesa ? const Color(0xFFBA1A1A) : Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // --- VALOR (AGORA COM FORMATAÇÃO EM TEMPO REAL) ---
                    TextFormField(
                      controller: _valorController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [_formatter],
                      style: TextStyle(fontSize: 32, color: colorScheme.primary, fontWeight: FontWeight.w400),
                      decoration: InputDecoration(
                        labelText: 'Valor',
                        labelStyle: TextStyle(color: colorScheme.primary),
                        prefixText: 'R\$ ',
                        prefixStyle: TextStyle(fontSize: 20, color: colorScheme.primary, fontWeight: FontWeight.w500),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colorScheme.primary)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colorScheme.primary, width: 1.5)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colorScheme.primary, width: 2)),
                      ),
                      validator: (value) => (value == null || value.isEmpty) ? 'Insira um valor' : null,
                    ),
                    const SizedBox(height: 24),

                    // --- DESCRIÇÃO ---
                    TextFormField(
                      controller: _descricaoController,
                      decoration: InputDecoration(
                        labelText: 'Descrição *',
                        hintText: 'Ex: Conta de Luz',
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                      ),
                      validator: (value) => (value == null || value.isEmpty) ? 'Campo obrigatório' : null,
                    ),
                    const SizedBox(height: 24),

                    // --- CATEGORIA (Dropdown Provisório) ---
                    StreamBuilder<List<Categoria>>(
                      stream: _categoriaService.escutarCategorias(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const CircularProgressIndicator();
                        }
                        
                        final categoriasDoBanco = snapshot.data ?? [];
                        
                        // Se não houver categorias, mostra um aviso
                        if (categoriasDoBanco.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Text("Nenhuma categoria cadastrada. Crie uma primeiro!", style: TextStyle(color: Colors.red)),
                            );
                        }
                        
                        // Se for a primeira vez carregando e _categoriaSelecionadaId for nulo, seleciona a primeira da lista
                        if (_categoriaSelecionadaId == null && categoriasDoBanco.isNotEmpty) {
                             _categoriaSelecionadaId = categoriasDoBanco.first.id;
                        }

                        return DropdownButtonFormField<int>(
                          isExpanded: true,
                          value: _categoriaSelecionadaId,
                          decoration: InputDecoration(
                            labelText: 'Categoria',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                          ),
                          icon: const Icon(Icons.arrow_drop_down),
                          // Mapeia a lista do banco de dados para os itens do Dropdown
                          items: categoriasDoBanco.map((cat) {
                             Color corFundo = Color(int.parse(cat.corHex));
                             Color corIcone = corFundo.withValues(alpha: 1.0, red: corFundo.r * 0.5, green: corFundo.g * 0.5, blue: corFundo.b * 0.5);
                             
                             return DropdownMenuItem<int>(
                                value: cat.id,
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(color: corFundo, shape: BoxShape.circle),
                                      child: Icon(IconData(cat.iconeCode, fontFamily: 'MaterialIcons'), size: 16, color: corIcone),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(cat.nome),
                                  ],
                                ),
                             );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              if (value != null) _categoriaSelecionadaId = value;
                            });
                          },
                        );
                      }
                    ),
                    const SizedBox(height: 24),

                    // --- DATA ---
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: const Color(0xFFF4F2FC), borderRadius: BorderRadius.circular(12)),
                          child: Icon(Icons.calendar_today, color: colorScheme.primary, size: 20),
                        ),
                        title: Text("Data do Lançamento", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                        subtitle: Text(dateFormatter.format(_dataSelecionada), style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500)),
                        trailing: const Icon(Icons.edit_outlined, size: 20),
                        onTap: () => _selecionarData(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // --- BOTÃO SALVAR ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), offset: const Offset(0, -4), blurRadius: 16)],
            ),
            child: ElevatedButton.icon(
              onPressed: _salvarLancamento,
              icon: const Icon(Icons.save_outlined, color: Colors.white),
              label: const Text("Salvar Lançamento", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
      
      // --- BOTTOM NAVIGATION BAR INCLUÍDA AQUI TAMBÉM ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Fixado como 1 (Transações) já que estamos criando uma transação
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/'); // Vai pro Dashboard
          } else if (index == 2) {
             Navigator.pushReplacementNamed(context, '/categorias'); // Vai para as Categorias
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
}