// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, Categoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _corHexMeta = const VerificationMeta('corHex');
  @override
  late final GeneratedColumn<String> corHex = GeneratedColumn<String>(
    'cor_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconeCodeMeta = const VerificationMeta(
    'iconeCode',
  );
  @override
  late final GeneratedColumn<int> iconeCode = GeneratedColumn<int>(
    'icone_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, corHex, iconeCode];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Categoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('cor_hex')) {
      context.handle(
        _corHexMeta,
        corHex.isAcceptableOrUnknown(data['cor_hex']!, _corHexMeta),
      );
    } else if (isInserting) {
      context.missing(_corHexMeta);
    }
    if (data.containsKey('icone_code')) {
      context.handle(
        _iconeCodeMeta,
        iconeCode.isAcceptableOrUnknown(data['icone_code']!, _iconeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_iconeCodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Categoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Categoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      corHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cor_hex'],
      )!,
      iconeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}icone_code'],
      )!,
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }
}

class Categoria extends DataClass implements Insertable<Categoria> {
  final int id;
  final String nome;
  final String corHex;
  final int iconeCode;
  const Categoria({
    required this.id,
    required this.nome,
    required this.corHex,
    required this.iconeCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['cor_hex'] = Variable<String>(corHex);
    map['icone_code'] = Variable<int>(iconeCode);
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      nome: Value(nome),
      corHex: Value(corHex),
      iconeCode: Value(iconeCode),
    );
  }

  factory Categoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Categoria(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      corHex: serializer.fromJson<String>(json['corHex']),
      iconeCode: serializer.fromJson<int>(json['iconeCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'corHex': serializer.toJson<String>(corHex),
      'iconeCode': serializer.toJson<int>(iconeCode),
    };
  }

  Categoria copyWith({int? id, String? nome, String? corHex, int? iconeCode}) =>
      Categoria(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        corHex: corHex ?? this.corHex,
        iconeCode: iconeCode ?? this.iconeCode,
      );
  Categoria copyWithCompanion(CategoriasCompanion data) {
    return Categoria(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      corHex: data.corHex.present ? data.corHex.value : this.corHex,
      iconeCode: data.iconeCode.present ? data.iconeCode.value : this.iconeCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Categoria(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('corHex: $corHex, ')
          ..write('iconeCode: $iconeCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, corHex, iconeCode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Categoria &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.corHex == this.corHex &&
          other.iconeCode == this.iconeCode);
}

class CategoriasCompanion extends UpdateCompanion<Categoria> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String> corHex;
  final Value<int> iconeCode;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.corHex = const Value.absent(),
    this.iconeCode = const Value.absent(),
  });
  CategoriasCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String corHex,
    required int iconeCode,
  }) : nome = Value(nome),
       corHex = Value(corHex),
       iconeCode = Value(iconeCode);
  static Insertable<Categoria> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? corHex,
    Expression<int>? iconeCode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (corHex != null) 'cor_hex': corHex,
      if (iconeCode != null) 'icone_code': iconeCode,
    });
  }

  CategoriasCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String>? corHex,
    Value<int>? iconeCode,
  }) {
    return CategoriasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      corHex: corHex ?? this.corHex,
      iconeCode: iconeCode ?? this.iconeCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (corHex.present) {
      map['cor_hex'] = Variable<String>(corHex.value);
    }
    if (iconeCode.present) {
      map['icone_code'] = Variable<int>(iconeCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('corHex: $corHex, ')
          ..write('iconeCode: $iconeCode')
          ..write(')'))
        .toString();
  }
}

class $LancamentosTable extends Lancamentos
    with TableInfo<$LancamentosTable, Lancamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LancamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<DateTime> data = GeneratedColumn<DateTime>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReceitaMeta = const VerificationMeta(
    'isReceita',
  );
  @override
  late final GeneratedColumn<bool> isReceita = GeneratedColumn<bool>(
    'is_receita',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_receita" IN (0, 1))',
    ),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    valor,
    descricao,
    data,
    isReceita,
    categoriaId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lancamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Lancamento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('is_receita')) {
      context.handle(
        _isReceitaMeta,
        isReceita.isAcceptableOrUnknown(data['is_receita']!, _isReceitaMeta),
      );
    } else if (isInserting) {
      context.missing(_isReceitaMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lancamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lancamento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data'],
      )!,
      isReceita: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_receita'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
    );
  }

  @override
  $LancamentosTable createAlias(String alias) {
    return $LancamentosTable(attachedDatabase, alias);
  }
}

class Lancamento extends DataClass implements Insertable<Lancamento> {
  final int id;
  final double valor;
  final String descricao;
  final DateTime data;
  final bool isReceita;
  final int categoriaId;
  const Lancamento({
    required this.id,
    required this.valor,
    required this.descricao,
    required this.data,
    required this.isReceita,
    required this.categoriaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['valor'] = Variable<double>(valor);
    map['descricao'] = Variable<String>(descricao);
    map['data'] = Variable<DateTime>(data);
    map['is_receita'] = Variable<bool>(isReceita);
    map['categoria_id'] = Variable<int>(categoriaId);
    return map;
  }

  LancamentosCompanion toCompanion(bool nullToAbsent) {
    return LancamentosCompanion(
      id: Value(id),
      valor: Value(valor),
      descricao: Value(descricao),
      data: Value(data),
      isReceita: Value(isReceita),
      categoriaId: Value(categoriaId),
    );
  }

  factory Lancamento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lancamento(
      id: serializer.fromJson<int>(json['id']),
      valor: serializer.fromJson<double>(json['valor']),
      descricao: serializer.fromJson<String>(json['descricao']),
      data: serializer.fromJson<DateTime>(json['data']),
      isReceita: serializer.fromJson<bool>(json['isReceita']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'valor': serializer.toJson<double>(valor),
      'descricao': serializer.toJson<String>(descricao),
      'data': serializer.toJson<DateTime>(data),
      'isReceita': serializer.toJson<bool>(isReceita),
      'categoriaId': serializer.toJson<int>(categoriaId),
    };
  }

  Lancamento copyWith({
    int? id,
    double? valor,
    String? descricao,
    DateTime? data,
    bool? isReceita,
    int? categoriaId,
  }) => Lancamento(
    id: id ?? this.id,
    valor: valor ?? this.valor,
    descricao: descricao ?? this.descricao,
    data: data ?? this.data,
    isReceita: isReceita ?? this.isReceita,
    categoriaId: categoriaId ?? this.categoriaId,
  );
  Lancamento copyWithCompanion(LancamentosCompanion data) {
    return Lancamento(
      id: data.id.present ? data.id.value : this.id,
      valor: data.valor.present ? data.valor.value : this.valor,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      data: data.data.present ? data.data.value : this.data,
      isReceita: data.isReceita.present ? data.isReceita.value : this.isReceita,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lancamento(')
          ..write('id: $id, ')
          ..write('valor: $valor, ')
          ..write('descricao: $descricao, ')
          ..write('data: $data, ')
          ..write('isReceita: $isReceita, ')
          ..write('categoriaId: $categoriaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, valor, descricao, data, isReceita, categoriaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lancamento &&
          other.id == this.id &&
          other.valor == this.valor &&
          other.descricao == this.descricao &&
          other.data == this.data &&
          other.isReceita == this.isReceita &&
          other.categoriaId == this.categoriaId);
}

class LancamentosCompanion extends UpdateCompanion<Lancamento> {
  final Value<int> id;
  final Value<double> valor;
  final Value<String> descricao;
  final Value<DateTime> data;
  final Value<bool> isReceita;
  final Value<int> categoriaId;
  const LancamentosCompanion({
    this.id = const Value.absent(),
    this.valor = const Value.absent(),
    this.descricao = const Value.absent(),
    this.data = const Value.absent(),
    this.isReceita = const Value.absent(),
    this.categoriaId = const Value.absent(),
  });
  LancamentosCompanion.insert({
    this.id = const Value.absent(),
    required double valor,
    required String descricao,
    required DateTime data,
    required bool isReceita,
    required int categoriaId,
  }) : valor = Value(valor),
       descricao = Value(descricao),
       data = Value(data),
       isReceita = Value(isReceita),
       categoriaId = Value(categoriaId);
  static Insertable<Lancamento> custom({
    Expression<int>? id,
    Expression<double>? valor,
    Expression<String>? descricao,
    Expression<DateTime>? data,
    Expression<bool>? isReceita,
    Expression<int>? categoriaId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (valor != null) 'valor': valor,
      if (descricao != null) 'descricao': descricao,
      if (data != null) 'data': data,
      if (isReceita != null) 'is_receita': isReceita,
      if (categoriaId != null) 'categoria_id': categoriaId,
    });
  }

  LancamentosCompanion copyWith({
    Value<int>? id,
    Value<double>? valor,
    Value<String>? descricao,
    Value<DateTime>? data,
    Value<bool>? isReceita,
    Value<int>? categoriaId,
  }) {
    return LancamentosCompanion(
      id: id ?? this.id,
      valor: valor ?? this.valor,
      descricao: descricao ?? this.descricao,
      data: data ?? this.data,
      isReceita: isReceita ?? this.isReceita,
      categoriaId: categoriaId ?? this.categoriaId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (data.present) {
      map['data'] = Variable<DateTime>(data.value);
    }
    if (isReceita.present) {
      map['is_receita'] = Variable<bool>(isReceita.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LancamentosCompanion(')
          ..write('id: $id, ')
          ..write('valor: $valor, ')
          ..write('descricao: $descricao, ')
          ..write('data: $data, ')
          ..write('isReceita: $isReceita, ')
          ..write('categoriaId: $categoriaId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $LancamentosTable lancamentos = $LancamentosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [categorias, lancamentos];
}

typedef $$CategoriasTableCreateCompanionBuilder =
    CategoriasCompanion Function({
      Value<int> id,
      required String nome,
      required String corHex,
      required int iconeCode,
    });
typedef $$CategoriasTableUpdateCompanionBuilder =
    CategoriasCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String> corHex,
      Value<int> iconeCode,
    });

final class $$CategoriasTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriasTable, Categoria> {
  $$CategoriasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LancamentosTable, List<Lancamento>>
  _lancamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lancamentos,
    aliasName: $_aliasNameGenerator(
      db.categorias.id,
      db.lancamentos.categoriaId,
    ),
  );

  $$LancamentosTableProcessedTableManager get lancamentosRefs {
    final manager = $$LancamentosTableTableManager(
      $_db,
      $_db.lancamentos,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lancamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get corHex => $composableBuilder(
    column: $table.corHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get iconeCode => $composableBuilder(
    column: $table.iconeCode,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lancamentosRefs(
    Expression<bool> Function($$LancamentosTableFilterComposer f) f,
  ) {
    final $$LancamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lancamentos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableFilterComposer(
            $db: $db,
            $table: $db.lancamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get corHex => $composableBuilder(
    column: $table.corHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get iconeCode => $composableBuilder(
    column: $table.iconeCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get corHex =>
      $composableBuilder(column: $table.corHex, builder: (column) => column);

  GeneratedColumn<int> get iconeCode =>
      $composableBuilder(column: $table.iconeCode, builder: (column) => column);

  Expression<T> lancamentosRefs<T extends Object>(
    Expression<T> Function($$LancamentosTableAnnotationComposer a) f,
  ) {
    final $$LancamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lancamentos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.lancamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriasTable,
          Categoria,
          $$CategoriasTableFilterComposer,
          $$CategoriasTableOrderingComposer,
          $$CategoriasTableAnnotationComposer,
          $$CategoriasTableCreateCompanionBuilder,
          $$CategoriasTableUpdateCompanionBuilder,
          (Categoria, $$CategoriasTableReferences),
          Categoria,
          PrefetchHooks Function({bool lancamentosRefs})
        > {
  $$CategoriasTableTableManager(_$AppDatabase db, $CategoriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> corHex = const Value.absent(),
                Value<int> iconeCode = const Value.absent(),
              }) => CategoriasCompanion(
                id: id,
                nome: nome,
                corHex: corHex,
                iconeCode: iconeCode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required String corHex,
                required int iconeCode,
              }) => CategoriasCompanion.insert(
                id: id,
                nome: nome,
                corHex: corHex,
                iconeCode: iconeCode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lancamentosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lancamentosRefs) db.lancamentos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lancamentosRefs)
                    await $_getPrefetchedData<
                      Categoria,
                      $CategoriasTable,
                      Lancamento
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriasTableReferences
                          ._lancamentosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriasTableReferences(
                            db,
                            table,
                            p0,
                          ).lancamentosRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.categoriaId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriasTable,
      Categoria,
      $$CategoriasTableFilterComposer,
      $$CategoriasTableOrderingComposer,
      $$CategoriasTableAnnotationComposer,
      $$CategoriasTableCreateCompanionBuilder,
      $$CategoriasTableUpdateCompanionBuilder,
      (Categoria, $$CategoriasTableReferences),
      Categoria,
      PrefetchHooks Function({bool lancamentosRefs})
    >;
typedef $$LancamentosTableCreateCompanionBuilder =
    LancamentosCompanion Function({
      Value<int> id,
      required double valor,
      required String descricao,
      required DateTime data,
      required bool isReceita,
      required int categoriaId,
    });
typedef $$LancamentosTableUpdateCompanionBuilder =
    LancamentosCompanion Function({
      Value<int> id,
      Value<double> valor,
      Value<String> descricao,
      Value<DateTime> data,
      Value<bool> isReceita,
      Value<int> categoriaId,
    });

final class $$LancamentosTableReferences
    extends BaseReferences<_$AppDatabase, $LancamentosTable, Lancamento> {
  $$LancamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) =>
      db.categorias.createAlias(
        $_aliasNameGenerator(db.lancamentos.categoriaId, db.categorias.id),
      );

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableManager(
      $_db,
      $_db.categorias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LancamentosTableFilterComposer
    extends Composer<_$AppDatabase, $LancamentosTable> {
  $$LancamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReceita => $composableBuilder(
    column: $table.isReceita,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableFilterComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LancamentosTableOrderingComposer
    extends Composer<_$AppDatabase, $LancamentosTable> {
  $$LancamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReceita => $composableBuilder(
    column: $table.isReceita,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableOrderingComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LancamentosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LancamentosTable> {
  $$LancamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<DateTime> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<bool> get isReceita =>
      $composableBuilder(column: $table.isReceita, builder: (column) => column);

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableAnnotationComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LancamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LancamentosTable,
          Lancamento,
          $$LancamentosTableFilterComposer,
          $$LancamentosTableOrderingComposer,
          $$LancamentosTableAnnotationComposer,
          $$LancamentosTableCreateCompanionBuilder,
          $$LancamentosTableUpdateCompanionBuilder,
          (Lancamento, $$LancamentosTableReferences),
          Lancamento,
          PrefetchHooks Function({bool categoriaId})
        > {
  $$LancamentosTableTableManager(_$AppDatabase db, $LancamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LancamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LancamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LancamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<DateTime> data = const Value.absent(),
                Value<bool> isReceita = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
              }) => LancamentosCompanion(
                id: id,
                valor: valor,
                descricao: descricao,
                data: data,
                isReceita: isReceita,
                categoriaId: categoriaId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required double valor,
                required String descricao,
                required DateTime data,
                required bool isReceita,
                required int categoriaId,
              }) => LancamentosCompanion.insert(
                id: id,
                valor: valor,
                descricao: descricao,
                data: data,
                isReceita: isReceita,
                categoriaId: categoriaId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LancamentosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoriaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (categoriaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoriaId,
                                referencedTable: $$LancamentosTableReferences
                                    ._categoriaIdTable(db),
                                referencedColumn: $$LancamentosTableReferences
                                    ._categoriaIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LancamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LancamentosTable,
      Lancamento,
      $$LancamentosTableFilterComposer,
      $$LancamentosTableOrderingComposer,
      $$LancamentosTableAnnotationComposer,
      $$LancamentosTableCreateCompanionBuilder,
      $$LancamentosTableUpdateCompanionBuilder,
      (Lancamento, $$LancamentosTableReferences),
      Lancamento,
      PrefetchHooks Function({bool categoriaId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$LancamentosTableTableManager get lancamentos =>
      $$LancamentosTableTableManager(_db, _db.lancamentos);
}
