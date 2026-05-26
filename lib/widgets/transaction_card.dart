import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/app_database.dart';
import '../services/categoria_service.dart'; // Importando o Service corretamente

class TransactionCard extends StatelessWidget {
  final Lancamento transacao;
  final VoidCallback onDelete;

  const TransactionCard({super.key, required this.transacao, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dateFormatter = DateFormat('dd/MM/yyyy', 'pt_BR');
    final currencyFormatter = NumberFormat.simpleCurrency(locale: 'pt_BR');
    
    final CategoriaService categoriaService = CategoriaService(); // Instância do Service

    Color amountColor = transacao.isReceita ? const Color(0xFF007166) : colorScheme.error;
    String amountPrefix = transacao.isReceita ? "+" : "-";

    return FutureBuilder<Categoria?>(
      // Chamando a lógica que agora está isolada no Service
      future: categoriaService.buscarCategoriaPorId(transacao.categoriaId),
      builder: (context, snapshot) {
        
        // VISUAL PADRÃO (Enquanto carrega OU se a categoria foi excluída)
        IconData icone = Icons.help_outline;
        Color iconeBgColor = Colors.grey.shade200;
        Color corIcone = Colors.grey.shade500;

        // SE ENCONTROU A CATEGORIA NO BANCO, aplica as cores reais
        if (snapshot.hasData && snapshot.data != null) {
          final cat = snapshot.data!;
          icone = IconData(cat.iconeCode, fontFamily: 'MaterialIcons');
          iconeBgColor = Color(int.parse(cat.corHex));
          corIcone = Color.fromRGBO(
            (iconeBgColor.r * 255 * 0.5).toInt(), 
            (iconeBgColor.g * 255 * 0.5).toInt(), 
            (iconeBgColor.b * 255 * 0.5).toInt(), 
            1.0
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // ÍCONE 
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: iconeBgColor, borderRadius: BorderRadius.circular(25)),
                child: Icon(icone, color: corIcone),
              ),
              const SizedBox(width: 16),
              // TEXTOS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(transacao.descricao, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(dateFormatter.format(transacao.data), style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                  ],
                ),
              ),
              // VALOR
              Text(
                "$amountPrefix ${currencyFormatter.format(transacao.valor)}",
                style: TextStyle(fontSize: 16, color: amountColor, fontWeight: FontWeight.bold),
              ),
              // LIXEIRA
              IconButton(
                icon: const Icon(Icons.delete_outline),
                color: Colors.grey[400],
                onPressed: onDelete,
              ),
            ],
          ),
        );
      }
    );
  }
}