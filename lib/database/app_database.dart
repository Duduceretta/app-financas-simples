import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

class Categorias extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get corHex => text()();
  IntColumn get iconeCode => integer()();
}

class Lancamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get valor => real()();
  TextColumn get descricao => text()();
  DateTimeColumn get data => dateTime()();
  BoolColumn get isReceita => boolean()();
  IntColumn get categoriaId => integer().references(Categorias, #id)();
}

@DriftDatabase(tables: [Categorias, Lancamentos])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_abrirConexao());

  @override
  int get schemaVersion => 1;

  Future<int> inserirLancamento(LancamentosCompanion lancamento) => into(lancamentos).insert(lancamento);
  Future<List<Lancamento>> listarLancamentos() => select(lancamentos).get();
  Future<int> excluirLancamento(int id) => (delete(lancamentos)..where((t) => t.id.equals(id))).go();

  Future<int> inserirCategoria(CategoriasCompanion categoria) => into(categorias).insert(categoria);
  Future<List<Categoria>> listarCategorias() => select(categorias).get();
}

LazyDatabase _abrirConexao() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, 'financas_simples.db');
    return NativeDatabase(File(path));
  });
}