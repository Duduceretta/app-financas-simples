import '../database/app_database.dart';
import '../main.dart';

class LancamentoService {
  Future<void> salvarLancamento(LancamentosCompanion lancamento) async {
    await db.inserirLancamento(lancamento);
  }

  Future<void> excluirLancamento(int id) async {
    await (db.delete(db.lancamentos)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<Lancamento>> escutarLancamentos() {
    return db.select(db.lancamentos).watch();
  }
}