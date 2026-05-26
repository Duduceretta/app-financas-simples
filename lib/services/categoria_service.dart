import '../database/app_database.dart';
import '../main.dart';

class CategoriaService {
  Stream<List<Categoria>> escutarCategorias() {
    return db.select(db.categorias).watch();
  }

  Future<void> salvarCategoria(CategoriasCompanion categoria) async {
    await db.inserirCategoria(categoria);
  }

  Future<void> atualizarCategoria(Categoria categoria) async {
    await db.update(db.categorias).replace(categoria);
  }

  Future<Categoria?> buscarCategoriaPorId(int id) async {
    return await (db.select(db.categorias)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> excluirCategoria(int id) async {
    await (db.delete(db.categorias)..where((t) => t.id.equals(id))).go();
  }
}