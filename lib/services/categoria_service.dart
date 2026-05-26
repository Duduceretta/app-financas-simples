import '../database/app_database.dart';
import '../main.dart';

class CategoriaService {
  // Escuta as categorias no banco em tempo real
  Stream<List<Categoria>> escutarCategorias() {
    return db.select(db.categorias).watch();
  }

  // Salva uma nova categoria
  Future<void> salvarCategoria(CategoriasCompanion categoria) async {
    await db.inserirCategoria(categoria);
  }

  Future<void> atualizarCategoria(Categoria categoria) async {
    await db.update(db.categorias).replace(categoria);
  }

  Future<Categoria?> buscarCategoriaPorId(int id) async {
    // getSingleOrNull evita que o app quebre se a categoria foi excluída
    return await (db.select(db.categorias)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // Exclui uma categoria pelo ID
  Future<void> excluirCategoria(int id) async {
    await (db.delete(db.categorias)..where((t) => t.id.equals(id))).go();
  }
}