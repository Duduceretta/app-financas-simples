import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

// O arquivo gerado automaticamente pelo build_runner
part 'app_database.g.dart';

// 1. Tabela de Categorias
class Categorias extends Table {
  IntColumn get id => integer().autoIncrement()(); // Chave primária
  TextColumn get nome => text()();
  TextColumn get corHex => text()();
  IntColumn get iconeCode => integer()();
}

// 2. Tabela de Lançamentos
class Lancamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get valor => real()();
  TextColumn get descricao => text()();
  DateTimeColumn get data => dateTime()();
  BoolColumn get isReceita => boolean()(); // true para Receita, false para Despesa
  IntColumn get categoriaId => integer().references(Categorias, #id)(); // Chave Estrangeira conectando as tabelas
}

// 3. Classe principal do banco de dados
@DriftDatabase(tables: [Categorias, Lancamentos])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_abrirConexao()); // Construtor chamando a função que abre o banco

  @override
  int get schemaVersion => 1; // Versão do schema

  // --- CRUD LANÇAMENTOS ---
  Future<int> inserirLancamento(LancamentosCompanion lancamento) => into(lancamentos).insert(lancamento);
  Future<List<Lancamento>> listarLancamentos() => select(lancamentos).get();
  Future<int> excluirLancamento(int id) => (delete(lancamentos)..where((t) => t.id.equals(id))).go();

  // --- CRUD CATEGORIAS ---
  Future<int> inserirCategoria(CategoriasCompanion categoria) => into(categorias).insert(categoria);
  Future<List<Categoria>> listarCategorias() => select(categorias).get();
}

// 4. Função para criar e retornar a instância segura do banco local
LazyDatabase _abrirConexao() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory(); // Pasta local do app
    final path = p.join(dir.path, 'financas_simples.db'); // Nome do arquivo do banco
    return NativeDatabase(File(path)); // Retorna o banco SQLite nativo
  });
}