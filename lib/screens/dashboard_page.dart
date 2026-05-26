import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/lancamento_service.dart';
import '../database/app_database.dart'; 
import '../widgets/transaction_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final LancamentoService _service = LancamentoService();

  // --- POP-UP DE CONFIRMAÇÃO DE EXCLUSÃO ---
  Future<void> _confirmarExclusao(BuildContext context, Lancamento tx) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Transação'),
        content: Text('Deseja realmente excluir a transação "${tx.descricao}"?'),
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
      await _service.excluirLancamento(tx.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: IconButton(
            icon: Icon(Icons.account_balance_wallet_outlined, color: colorScheme.primary, size: 28),
            onPressed: () {}, 
          ),
        ),
        title: Text("Finanças Simples", style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 22)),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Color(0xFF67D9C9),
              child: Text("PA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      
      // --- STREAMBUILDER AGORA ENVOLVE O BODY PARA CALCULAR O SALDO ---
      body: StreamBuilder<List<Lancamento>>(
        stream: _service.escutarLancamentos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final lancamentos = snapshot.data ?? [];

          // --- CÁLCULO DO SALDO DINÂMICO ---
          double saldoTotal = 0;
          for (var tx in lancamentos) {
            if (tx.isReceita) {
              saldoTotal += tx.valor;
            } else {
              saldoTotal -= tx.valor;
            }
          }
          final saldoFormatado = NumberFormat.simpleCurrency(locale: 'pt_BR').format(saldoTotal);

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CARD DE SALDO
                  Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("SALDO ATUAL", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.2, color: Colors.grey[700])),
                          const SizedBox(height: 8),
                          Text(
                            saldoFormatado, // Saldo real aplicado aqui!
                            style: TextStyle(fontSize: 34, color: colorScheme.primary, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Text("Últimos Lançamentos", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 16),

                  // CONTAINER DA LISTA
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: lancamentos.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(32.0),
                            child: Center(child: Text("Nenhum lançamento registrado.", style: TextStyle(color: Colors.grey))),
                          )
                        : Column(
                            children: lancamentos.asMap().entries.map((entry) {
                              int index = entry.key;
                              Lancamento tx = entry.value;

                              return Column(
                                children: [
                                  TransactionCard(
                                    transacao: tx,
                                    onDelete: () => _confirmarExclusao(context, tx), // Passando a ação da lixeira
                                  ),
                                  if (index < lancamentos.length - 1)
                                    Divider(height: 1, color: Colors.grey[200]),
                                ],
                              );
                            }).toList(),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/cadastro'),
        backgroundColor: colorScheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacementNamed(context, '/cadastro');
          } else if (index == 2) {
             Navigator.pushReplacementNamed(context, '/categorias');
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