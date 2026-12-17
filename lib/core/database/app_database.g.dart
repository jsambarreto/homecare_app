// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfissionaisTable extends Profissionais
    with TableInfo<$ProfissionaisTable, Profissionai> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfissionaisTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _nomeCompletoMeta = const VerificationMeta(
    'nomeCompleto',
  );
  @override
  late final GeneratedColumn<String> nomeCompleto = GeneratedColumn<String>(
    'nome_completo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 150,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _especialidadeMeta = const VerificationMeta(
    'especialidade',
  );
  @override
  late final GeneratedColumn<String> especialidade = GeneratedColumn<String>(
    'especialidade',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conselhoTipoMeta = const VerificationMeta(
    'conselhoTipo',
  );
  @override
  late final GeneratedColumn<String> conselhoTipo = GeneratedColumn<String>(
    'conselho_tipo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conselhoNumeroMeta = const VerificationMeta(
    'conselhoNumero',
  );
  @override
  late final GeneratedColumn<String> conselhoNumero = GeneratedColumn<String>(
    'conselho_numero',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assinaturaUrlMeta = const VerificationMeta(
    'assinaturaUrl',
  );
  @override
  late final GeneratedColumn<String> assinaturaUrl = GeneratedColumn<String>(
    'assinatura_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoUrlMeta = const VerificationMeta(
    'logoUrl',
  );
  @override
  late final GeneratedColumn<String> logoUrl = GeneratedColumn<String>(
    'logo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cpfMeta = const VerificationMeta('cpf');
  @override
  late final GeneratedColumn<String> cpf = GeneratedColumn<String>(
    'cpf',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enderecoCompletoMeta = const VerificationMeta(
    'enderecoCompleto',
  );
  @override
  late final GeneratedColumn<String> enderecoCompleto = GeneratedColumn<String>(
    'endereco_completo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    nomeCompleto,
    email,
    especialidade,
    conselhoTipo,
    conselhoNumero,
    assinaturaUrl,
    logoUrl,
    cpf,
    enderecoCompleto,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profissionais';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profissionai> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('nome_completo')) {
      context.handle(
        _nomeCompletoMeta,
        nomeCompleto.isAcceptableOrUnknown(
          data['nome_completo']!,
          _nomeCompletoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nomeCompletoMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('especialidade')) {
      context.handle(
        _especialidadeMeta,
        especialidade.isAcceptableOrUnknown(
          data['especialidade']!,
          _especialidadeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_especialidadeMeta);
    }
    if (data.containsKey('conselho_tipo')) {
      context.handle(
        _conselhoTipoMeta,
        conselhoTipo.isAcceptableOrUnknown(
          data['conselho_tipo']!,
          _conselhoTipoMeta,
        ),
      );
    }
    if (data.containsKey('conselho_numero')) {
      context.handle(
        _conselhoNumeroMeta,
        conselhoNumero.isAcceptableOrUnknown(
          data['conselho_numero']!,
          _conselhoNumeroMeta,
        ),
      );
    }
    if (data.containsKey('assinatura_url')) {
      context.handle(
        _assinaturaUrlMeta,
        assinaturaUrl.isAcceptableOrUnknown(
          data['assinatura_url']!,
          _assinaturaUrlMeta,
        ),
      );
    }
    if (data.containsKey('logo_url')) {
      context.handle(
        _logoUrlMeta,
        logoUrl.isAcceptableOrUnknown(data['logo_url']!, _logoUrlMeta),
      );
    }
    if (data.containsKey('cpf')) {
      context.handle(
        _cpfMeta,
        cpf.isAcceptableOrUnknown(data['cpf']!, _cpfMeta),
      );
    }
    if (data.containsKey('endereco_completo')) {
      context.handle(
        _enderecoCompletoMeta,
        enderecoCompleto.isAcceptableOrUnknown(
          data['endereco_completo']!,
          _enderecoCompletoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profissionai map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profissionai(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      nomeCompleto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_completo'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      especialidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}especialidade'],
      )!,
      conselhoTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conselho_tipo'],
      ),
      conselhoNumero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conselho_numero'],
      ),
      assinaturaUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assinatura_url'],
      ),
      logoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_url'],
      ),
      cpf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cpf'],
      ),
      enderecoCompleto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco_completo'],
      ),
    );
  }

  @override
  $ProfissionaisTable createAlias(String alias) {
    return $ProfissionaisTable(attachedDatabase, alias);
  }
}

class Profissionai extends DataClass implements Insertable<Profissionai> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String nomeCompleto;
  final String email;
  final String especialidade;
  final String? conselhoTipo;
  final String? conselhoNumero;
  final String? assinaturaUrl;
  final String? logoUrl;
  final String? cpf;
  final String? enderecoCompleto;
  const Profissionai({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.nomeCompleto,
    required this.email,
    required this.especialidade,
    this.conselhoTipo,
    this.conselhoNumero,
    this.assinaturaUrl,
    this.logoUrl,
    this.cpf,
    this.enderecoCompleto,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['nome_completo'] = Variable<String>(nomeCompleto);
    map['email'] = Variable<String>(email);
    map['especialidade'] = Variable<String>(especialidade);
    if (!nullToAbsent || conselhoTipo != null) {
      map['conselho_tipo'] = Variable<String>(conselhoTipo);
    }
    if (!nullToAbsent || conselhoNumero != null) {
      map['conselho_numero'] = Variable<String>(conselhoNumero);
    }
    if (!nullToAbsent || assinaturaUrl != null) {
      map['assinatura_url'] = Variable<String>(assinaturaUrl);
    }
    if (!nullToAbsent || logoUrl != null) {
      map['logo_url'] = Variable<String>(logoUrl);
    }
    if (!nullToAbsent || cpf != null) {
      map['cpf'] = Variable<String>(cpf);
    }
    if (!nullToAbsent || enderecoCompleto != null) {
      map['endereco_completo'] = Variable<String>(enderecoCompleto);
    }
    return map;
  }

  ProfissionaisCompanion toCompanion(bool nullToAbsent) {
    return ProfissionaisCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      nomeCompleto: Value(nomeCompleto),
      email: Value(email),
      especialidade: Value(especialidade),
      conselhoTipo: conselhoTipo == null && nullToAbsent
          ? const Value.absent()
          : Value(conselhoTipo),
      conselhoNumero: conselhoNumero == null && nullToAbsent
          ? const Value.absent()
          : Value(conselhoNumero),
      assinaturaUrl: assinaturaUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(assinaturaUrl),
      logoUrl: logoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(logoUrl),
      cpf: cpf == null && nullToAbsent ? const Value.absent() : Value(cpf),
      enderecoCompleto: enderecoCompleto == null && nullToAbsent
          ? const Value.absent()
          : Value(enderecoCompleto),
    );
  }

  factory Profissionai.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profissionai(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      nomeCompleto: serializer.fromJson<String>(json['nomeCompleto']),
      email: serializer.fromJson<String>(json['email']),
      especialidade: serializer.fromJson<String>(json['especialidade']),
      conselhoTipo: serializer.fromJson<String?>(json['conselhoTipo']),
      conselhoNumero: serializer.fromJson<String?>(json['conselhoNumero']),
      assinaturaUrl: serializer.fromJson<String?>(json['assinaturaUrl']),
      logoUrl: serializer.fromJson<String?>(json['logoUrl']),
      cpf: serializer.fromJson<String?>(json['cpf']),
      enderecoCompleto: serializer.fromJson<String?>(json['enderecoCompleto']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'nomeCompleto': serializer.toJson<String>(nomeCompleto),
      'email': serializer.toJson<String>(email),
      'especialidade': serializer.toJson<String>(especialidade),
      'conselhoTipo': serializer.toJson<String?>(conselhoTipo),
      'conselhoNumero': serializer.toJson<String?>(conselhoNumero),
      'assinaturaUrl': serializer.toJson<String?>(assinaturaUrl),
      'logoUrl': serializer.toJson<String?>(logoUrl),
      'cpf': serializer.toJson<String?>(cpf),
      'enderecoCompleto': serializer.toJson<String?>(enderecoCompleto),
    };
  }

  Profissionai copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? nomeCompleto,
    String? email,
    String? especialidade,
    Value<String?> conselhoTipo = const Value.absent(),
    Value<String?> conselhoNumero = const Value.absent(),
    Value<String?> assinaturaUrl = const Value.absent(),
    Value<String?> logoUrl = const Value.absent(),
    Value<String?> cpf = const Value.absent(),
    Value<String?> enderecoCompleto = const Value.absent(),
  }) => Profissionai(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    nomeCompleto: nomeCompleto ?? this.nomeCompleto,
    email: email ?? this.email,
    especialidade: especialidade ?? this.especialidade,
    conselhoTipo: conselhoTipo.present ? conselhoTipo.value : this.conselhoTipo,
    conselhoNumero: conselhoNumero.present
        ? conselhoNumero.value
        : this.conselhoNumero,
    assinaturaUrl: assinaturaUrl.present
        ? assinaturaUrl.value
        : this.assinaturaUrl,
    logoUrl: logoUrl.present ? logoUrl.value : this.logoUrl,
    cpf: cpf.present ? cpf.value : this.cpf,
    enderecoCompleto: enderecoCompleto.present
        ? enderecoCompleto.value
        : this.enderecoCompleto,
  );
  Profissionai copyWithCompanion(ProfissionaisCompanion data) {
    return Profissionai(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      nomeCompleto: data.nomeCompleto.present
          ? data.nomeCompleto.value
          : this.nomeCompleto,
      email: data.email.present ? data.email.value : this.email,
      especialidade: data.especialidade.present
          ? data.especialidade.value
          : this.especialidade,
      conselhoTipo: data.conselhoTipo.present
          ? data.conselhoTipo.value
          : this.conselhoTipo,
      conselhoNumero: data.conselhoNumero.present
          ? data.conselhoNumero.value
          : this.conselhoNumero,
      assinaturaUrl: data.assinaturaUrl.present
          ? data.assinaturaUrl.value
          : this.assinaturaUrl,
      logoUrl: data.logoUrl.present ? data.logoUrl.value : this.logoUrl,
      cpf: data.cpf.present ? data.cpf.value : this.cpf,
      enderecoCompleto: data.enderecoCompleto.present
          ? data.enderecoCompleto.value
          : this.enderecoCompleto,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profissionai(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nomeCompleto: $nomeCompleto, ')
          ..write('email: $email, ')
          ..write('especialidade: $especialidade, ')
          ..write('conselhoTipo: $conselhoTipo, ')
          ..write('conselhoNumero: $conselhoNumero, ')
          ..write('assinaturaUrl: $assinaturaUrl, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('cpf: $cpf, ')
          ..write('enderecoCompleto: $enderecoCompleto')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    nomeCompleto,
    email,
    especialidade,
    conselhoTipo,
    conselhoNumero,
    assinaturaUrl,
    logoUrl,
    cpf,
    enderecoCompleto,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profissionai &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.nomeCompleto == this.nomeCompleto &&
          other.email == this.email &&
          other.especialidade == this.especialidade &&
          other.conselhoTipo == this.conselhoTipo &&
          other.conselhoNumero == this.conselhoNumero &&
          other.assinaturaUrl == this.assinaturaUrl &&
          other.logoUrl == this.logoUrl &&
          other.cpf == this.cpf &&
          other.enderecoCompleto == this.enderecoCompleto);
}

class ProfissionaisCompanion extends UpdateCompanion<Profissionai> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> nomeCompleto;
  final Value<String> email;
  final Value<String> especialidade;
  final Value<String?> conselhoTipo;
  final Value<String?> conselhoNumero;
  final Value<String?> assinaturaUrl;
  final Value<String?> logoUrl;
  final Value<String?> cpf;
  final Value<String?> enderecoCompleto;
  final Value<int> rowid;
  const ProfissionaisCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.nomeCompleto = const Value.absent(),
    this.email = const Value.absent(),
    this.especialidade = const Value.absent(),
    this.conselhoTipo = const Value.absent(),
    this.conselhoNumero = const Value.absent(),
    this.assinaturaUrl = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.cpf = const Value.absent(),
    this.enderecoCompleto = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfissionaisCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String nomeCompleto,
    required String email,
    required String especialidade,
    this.conselhoTipo = const Value.absent(),
    this.conselhoNumero = const Value.absent(),
    this.assinaturaUrl = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.cpf = const Value.absent(),
    this.enderecoCompleto = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nomeCompleto = Value(nomeCompleto),
       email = Value(email),
       especialidade = Value(especialidade);
  static Insertable<Profissionai> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? nomeCompleto,
    Expression<String>? email,
    Expression<String>? especialidade,
    Expression<String>? conselhoTipo,
    Expression<String>? conselhoNumero,
    Expression<String>? assinaturaUrl,
    Expression<String>? logoUrl,
    Expression<String>? cpf,
    Expression<String>? enderecoCompleto,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (nomeCompleto != null) 'nome_completo': nomeCompleto,
      if (email != null) 'email': email,
      if (especialidade != null) 'especialidade': especialidade,
      if (conselhoTipo != null) 'conselho_tipo': conselhoTipo,
      if (conselhoNumero != null) 'conselho_numero': conselhoNumero,
      if (assinaturaUrl != null) 'assinatura_url': assinaturaUrl,
      if (logoUrl != null) 'logo_url': logoUrl,
      if (cpf != null) 'cpf': cpf,
      if (enderecoCompleto != null) 'endereco_completo': enderecoCompleto,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfissionaisCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? nomeCompleto,
    Value<String>? email,
    Value<String>? especialidade,
    Value<String?>? conselhoTipo,
    Value<String?>? conselhoNumero,
    Value<String?>? assinaturaUrl,
    Value<String?>? logoUrl,
    Value<String?>? cpf,
    Value<String?>? enderecoCompleto,
    Value<int>? rowid,
  }) {
    return ProfissionaisCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      nomeCompleto: nomeCompleto ?? this.nomeCompleto,
      email: email ?? this.email,
      especialidade: especialidade ?? this.especialidade,
      conselhoTipo: conselhoTipo ?? this.conselhoTipo,
      conselhoNumero: conselhoNumero ?? this.conselhoNumero,
      assinaturaUrl: assinaturaUrl ?? this.assinaturaUrl,
      logoUrl: logoUrl ?? this.logoUrl,
      cpf: cpf ?? this.cpf,
      enderecoCompleto: enderecoCompleto ?? this.enderecoCompleto,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (nomeCompleto.present) {
      map['nome_completo'] = Variable<String>(nomeCompleto.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (especialidade.present) {
      map['especialidade'] = Variable<String>(especialidade.value);
    }
    if (conselhoTipo.present) {
      map['conselho_tipo'] = Variable<String>(conselhoTipo.value);
    }
    if (conselhoNumero.present) {
      map['conselho_numero'] = Variable<String>(conselhoNumero.value);
    }
    if (assinaturaUrl.present) {
      map['assinatura_url'] = Variable<String>(assinaturaUrl.value);
    }
    if (logoUrl.present) {
      map['logo_url'] = Variable<String>(logoUrl.value);
    }
    if (cpf.present) {
      map['cpf'] = Variable<String>(cpf.value);
    }
    if (enderecoCompleto.present) {
      map['endereco_completo'] = Variable<String>(enderecoCompleto.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfissionaisCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nomeCompleto: $nomeCompleto, ')
          ..write('email: $email, ')
          ..write('especialidade: $especialidade, ')
          ..write('conselhoTipo: $conselhoTipo, ')
          ..write('conselhoNumero: $conselhoNumero, ')
          ..write('assinaturaUrl: $assinaturaUrl, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('cpf: $cpf, ')
          ..write('enderecoCompleto: $enderecoCompleto, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PacientesTable extends Pacientes
    with TableInfo<$PacientesTable, Paciente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PacientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _nomeCompletoMeta = const VerificationMeta(
    'nomeCompleto',
  );
  @override
  late final GeneratedColumn<String> nomeCompleto = GeneratedColumn<String>(
    'nome_completo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 150,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cpfMeta = const VerificationMeta('cpf');
  @override
  late final GeneratedColumn<String> cpf = GeneratedColumn<String>(
    'cpf',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataNascimentoMeta = const VerificationMeta(
    'dataNascimento',
  );
  @override
  late final GeneratedColumn<DateTime> dataNascimento =
      GeneratedColumn<DateTime>(
        'data_nascimento',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _responsavelNomeMeta = const VerificationMeta(
    'responsavelNome',
  );
  @override
  late final GeneratedColumn<String> responsavelNome = GeneratedColumn<String>(
    'responsavel_nome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _responsavelTelefoneMeta =
      const VerificationMeta('responsavelTelefone');
  @override
  late final GeneratedColumn<String> responsavelTelefone =
      GeneratedColumn<String>(
        'responsavel_telefone',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _enderecoCompletoMeta = const VerificationMeta(
    'enderecoCompleto',
  );
  @override
  late final GeneratedColumn<String> enderecoCompleto = GeneratedColumn<String>(
    'endereco_completo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoAtendimentoMeta = const VerificationMeta(
    'tipoAtendimento',
  );
  @override
  late final GeneratedColumn<String> tipoAtendimento = GeneratedColumn<String>(
    'tipo_atendimento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('particular'),
  );
  static const VerificationMeta _convenioNomeMeta = const VerificationMeta(
    'convenioNome',
  );
  @override
  late final GeneratedColumn<String> convenioNome = GeneratedColumn<String>(
    'convenio_nome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorPadraoSessaoMeta = const VerificationMeta(
    'valorPadraoSessao',
  );
  @override
  late final GeneratedColumn<double> valorPadraoSessao =
      GeneratedColumn<double>(
        'valor_padrao_sessao',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ativo'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    nomeCompleto,
    cpf,
    dataNascimento,
    telefone,
    responsavelNome,
    responsavelTelefone,
    enderecoCompleto,
    latitude,
    longitude,
    tipoAtendimento,
    convenioNome,
    valorPadraoSessao,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pacientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Paciente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('nome_completo')) {
      context.handle(
        _nomeCompletoMeta,
        nomeCompleto.isAcceptableOrUnknown(
          data['nome_completo']!,
          _nomeCompletoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nomeCompletoMeta);
    }
    if (data.containsKey('cpf')) {
      context.handle(
        _cpfMeta,
        cpf.isAcceptableOrUnknown(data['cpf']!, _cpfMeta),
      );
    }
    if (data.containsKey('data_nascimento')) {
      context.handle(
        _dataNascimentoMeta,
        dataNascimento.isAcceptableOrUnknown(
          data['data_nascimento']!,
          _dataNascimentoMeta,
        ),
      );
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    }
    if (data.containsKey('responsavel_nome')) {
      context.handle(
        _responsavelNomeMeta,
        responsavelNome.isAcceptableOrUnknown(
          data['responsavel_nome']!,
          _responsavelNomeMeta,
        ),
      );
    }
    if (data.containsKey('responsavel_telefone')) {
      context.handle(
        _responsavelTelefoneMeta,
        responsavelTelefone.isAcceptableOrUnknown(
          data['responsavel_telefone']!,
          _responsavelTelefoneMeta,
        ),
      );
    }
    if (data.containsKey('endereco_completo')) {
      context.handle(
        _enderecoCompletoMeta,
        enderecoCompleto.isAcceptableOrUnknown(
          data['endereco_completo']!,
          _enderecoCompletoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_enderecoCompletoMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('tipo_atendimento')) {
      context.handle(
        _tipoAtendimentoMeta,
        tipoAtendimento.isAcceptableOrUnknown(
          data['tipo_atendimento']!,
          _tipoAtendimentoMeta,
        ),
      );
    }
    if (data.containsKey('convenio_nome')) {
      context.handle(
        _convenioNomeMeta,
        convenioNome.isAcceptableOrUnknown(
          data['convenio_nome']!,
          _convenioNomeMeta,
        ),
      );
    }
    if (data.containsKey('valor_padrao_sessao')) {
      context.handle(
        _valorPadraoSessaoMeta,
        valorPadraoSessao.isAcceptableOrUnknown(
          data['valor_padrao_sessao']!,
          _valorPadraoSessaoMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Paciente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Paciente(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      nomeCompleto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_completo'],
      )!,
      cpf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cpf'],
      ),
      dataNascimento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_nascimento'],
      ),
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      ),
      responsavelNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}responsavel_nome'],
      ),
      responsavelTelefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}responsavel_telefone'],
      ),
      enderecoCompleto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco_completo'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      tipoAtendimento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_atendimento'],
      )!,
      convenioNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}convenio_nome'],
      ),
      valorPadraoSessao: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_padrao_sessao'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $PacientesTable createAlias(String alias) {
    return $PacientesTable(attachedDatabase, alias);
  }
}

class Paciente extends DataClass implements Insertable<Paciente> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String nomeCompleto;
  final String? cpf;
  final DateTime? dataNascimento;
  final String? telefone;
  final String? responsavelNome;
  final String? responsavelTelefone;
  final String enderecoCompleto;
  final double? latitude;
  final double? longitude;
  final String tipoAtendimento;
  final String? convenioNome;
  final double valorPadraoSessao;
  final String status;
  const Paciente({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.nomeCompleto,
    this.cpf,
    this.dataNascimento,
    this.telefone,
    this.responsavelNome,
    this.responsavelTelefone,
    required this.enderecoCompleto,
    this.latitude,
    this.longitude,
    required this.tipoAtendimento,
    this.convenioNome,
    required this.valorPadraoSessao,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['nome_completo'] = Variable<String>(nomeCompleto);
    if (!nullToAbsent || cpf != null) {
      map['cpf'] = Variable<String>(cpf);
    }
    if (!nullToAbsent || dataNascimento != null) {
      map['data_nascimento'] = Variable<DateTime>(dataNascimento);
    }
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    if (!nullToAbsent || responsavelNome != null) {
      map['responsavel_nome'] = Variable<String>(responsavelNome);
    }
    if (!nullToAbsent || responsavelTelefone != null) {
      map['responsavel_telefone'] = Variable<String>(responsavelTelefone);
    }
    map['endereco_completo'] = Variable<String>(enderecoCompleto);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['tipo_atendimento'] = Variable<String>(tipoAtendimento);
    if (!nullToAbsent || convenioNome != null) {
      map['convenio_nome'] = Variable<String>(convenioNome);
    }
    map['valor_padrao_sessao'] = Variable<double>(valorPadraoSessao);
    map['status'] = Variable<String>(status);
    return map;
  }

  PacientesCompanion toCompanion(bool nullToAbsent) {
    return PacientesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      nomeCompleto: Value(nomeCompleto),
      cpf: cpf == null && nullToAbsent ? const Value.absent() : Value(cpf),
      dataNascimento: dataNascimento == null && nullToAbsent
          ? const Value.absent()
          : Value(dataNascimento),
      telefone: telefone == null && nullToAbsent
          ? const Value.absent()
          : Value(telefone),
      responsavelNome: responsavelNome == null && nullToAbsent
          ? const Value.absent()
          : Value(responsavelNome),
      responsavelTelefone: responsavelTelefone == null && nullToAbsent
          ? const Value.absent()
          : Value(responsavelTelefone),
      enderecoCompleto: Value(enderecoCompleto),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      tipoAtendimento: Value(tipoAtendimento),
      convenioNome: convenioNome == null && nullToAbsent
          ? const Value.absent()
          : Value(convenioNome),
      valorPadraoSessao: Value(valorPadraoSessao),
      status: Value(status),
    );
  }

  factory Paciente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Paciente(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      nomeCompleto: serializer.fromJson<String>(json['nomeCompleto']),
      cpf: serializer.fromJson<String?>(json['cpf']),
      dataNascimento: serializer.fromJson<DateTime?>(json['dataNascimento']),
      telefone: serializer.fromJson<String?>(json['telefone']),
      responsavelNome: serializer.fromJson<String?>(json['responsavelNome']),
      responsavelTelefone: serializer.fromJson<String?>(
        json['responsavelTelefone'],
      ),
      enderecoCompleto: serializer.fromJson<String>(json['enderecoCompleto']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      tipoAtendimento: serializer.fromJson<String>(json['tipoAtendimento']),
      convenioNome: serializer.fromJson<String?>(json['convenioNome']),
      valorPadraoSessao: serializer.fromJson<double>(json['valorPadraoSessao']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'nomeCompleto': serializer.toJson<String>(nomeCompleto),
      'cpf': serializer.toJson<String?>(cpf),
      'dataNascimento': serializer.toJson<DateTime?>(dataNascimento),
      'telefone': serializer.toJson<String?>(telefone),
      'responsavelNome': serializer.toJson<String?>(responsavelNome),
      'responsavelTelefone': serializer.toJson<String?>(responsavelTelefone),
      'enderecoCompleto': serializer.toJson<String>(enderecoCompleto),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'tipoAtendimento': serializer.toJson<String>(tipoAtendimento),
      'convenioNome': serializer.toJson<String?>(convenioNome),
      'valorPadraoSessao': serializer.toJson<double>(valorPadraoSessao),
      'status': serializer.toJson<String>(status),
    };
  }

  Paciente copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? nomeCompleto,
    Value<String?> cpf = const Value.absent(),
    Value<DateTime?> dataNascimento = const Value.absent(),
    Value<String?> telefone = const Value.absent(),
    Value<String?> responsavelNome = const Value.absent(),
    Value<String?> responsavelTelefone = const Value.absent(),
    String? enderecoCompleto,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? tipoAtendimento,
    Value<String?> convenioNome = const Value.absent(),
    double? valorPadraoSessao,
    String? status,
  }) => Paciente(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    nomeCompleto: nomeCompleto ?? this.nomeCompleto,
    cpf: cpf.present ? cpf.value : this.cpf,
    dataNascimento: dataNascimento.present
        ? dataNascimento.value
        : this.dataNascimento,
    telefone: telefone.present ? telefone.value : this.telefone,
    responsavelNome: responsavelNome.present
        ? responsavelNome.value
        : this.responsavelNome,
    responsavelTelefone: responsavelTelefone.present
        ? responsavelTelefone.value
        : this.responsavelTelefone,
    enderecoCompleto: enderecoCompleto ?? this.enderecoCompleto,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    tipoAtendimento: tipoAtendimento ?? this.tipoAtendimento,
    convenioNome: convenioNome.present ? convenioNome.value : this.convenioNome,
    valorPadraoSessao: valorPadraoSessao ?? this.valorPadraoSessao,
    status: status ?? this.status,
  );
  Paciente copyWithCompanion(PacientesCompanion data) {
    return Paciente(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      nomeCompleto: data.nomeCompleto.present
          ? data.nomeCompleto.value
          : this.nomeCompleto,
      cpf: data.cpf.present ? data.cpf.value : this.cpf,
      dataNascimento: data.dataNascimento.present
          ? data.dataNascimento.value
          : this.dataNascimento,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      responsavelNome: data.responsavelNome.present
          ? data.responsavelNome.value
          : this.responsavelNome,
      responsavelTelefone: data.responsavelTelefone.present
          ? data.responsavelTelefone.value
          : this.responsavelTelefone,
      enderecoCompleto: data.enderecoCompleto.present
          ? data.enderecoCompleto.value
          : this.enderecoCompleto,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      tipoAtendimento: data.tipoAtendimento.present
          ? data.tipoAtendimento.value
          : this.tipoAtendimento,
      convenioNome: data.convenioNome.present
          ? data.convenioNome.value
          : this.convenioNome,
      valorPadraoSessao: data.valorPadraoSessao.present
          ? data.valorPadraoSessao.value
          : this.valorPadraoSessao,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Paciente(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('nomeCompleto: $nomeCompleto, ')
          ..write('cpf: $cpf, ')
          ..write('dataNascimento: $dataNascimento, ')
          ..write('telefone: $telefone, ')
          ..write('responsavelNome: $responsavelNome, ')
          ..write('responsavelTelefone: $responsavelTelefone, ')
          ..write('enderecoCompleto: $enderecoCompleto, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipoAtendimento: $tipoAtendimento, ')
          ..write('convenioNome: $convenioNome, ')
          ..write('valorPadraoSessao: $valorPadraoSessao, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    nomeCompleto,
    cpf,
    dataNascimento,
    telefone,
    responsavelNome,
    responsavelTelefone,
    enderecoCompleto,
    latitude,
    longitude,
    tipoAtendimento,
    convenioNome,
    valorPadraoSessao,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Paciente &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.nomeCompleto == this.nomeCompleto &&
          other.cpf == this.cpf &&
          other.dataNascimento == this.dataNascimento &&
          other.telefone == this.telefone &&
          other.responsavelNome == this.responsavelNome &&
          other.responsavelTelefone == this.responsavelTelefone &&
          other.enderecoCompleto == this.enderecoCompleto &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.tipoAtendimento == this.tipoAtendimento &&
          other.convenioNome == this.convenioNome &&
          other.valorPadraoSessao == this.valorPadraoSessao &&
          other.status == this.status);
}

class PacientesCompanion extends UpdateCompanion<Paciente> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> nomeCompleto;
  final Value<String?> cpf;
  final Value<DateTime?> dataNascimento;
  final Value<String?> telefone;
  final Value<String?> responsavelNome;
  final Value<String?> responsavelTelefone;
  final Value<String> enderecoCompleto;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> tipoAtendimento;
  final Value<String?> convenioNome;
  final Value<double> valorPadraoSessao;
  final Value<String> status;
  final Value<int> rowid;
  const PacientesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.nomeCompleto = const Value.absent(),
    this.cpf = const Value.absent(),
    this.dataNascimento = const Value.absent(),
    this.telefone = const Value.absent(),
    this.responsavelNome = const Value.absent(),
    this.responsavelTelefone = const Value.absent(),
    this.enderecoCompleto = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tipoAtendimento = const Value.absent(),
    this.convenioNome = const Value.absent(),
    this.valorPadraoSessao = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PacientesCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String nomeCompleto,
    this.cpf = const Value.absent(),
    this.dataNascimento = const Value.absent(),
    this.telefone = const Value.absent(),
    this.responsavelNome = const Value.absent(),
    this.responsavelTelefone = const Value.absent(),
    required String enderecoCompleto,
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tipoAtendimento = const Value.absent(),
    this.convenioNome = const Value.absent(),
    this.valorPadraoSessao = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       nomeCompleto = Value(nomeCompleto),
       enderecoCompleto = Value(enderecoCompleto);
  static Insertable<Paciente> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? nomeCompleto,
    Expression<String>? cpf,
    Expression<DateTime>? dataNascimento,
    Expression<String>? telefone,
    Expression<String>? responsavelNome,
    Expression<String>? responsavelTelefone,
    Expression<String>? enderecoCompleto,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? tipoAtendimento,
    Expression<String>? convenioNome,
    Expression<double>? valorPadraoSessao,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (nomeCompleto != null) 'nome_completo': nomeCompleto,
      if (cpf != null) 'cpf': cpf,
      if (dataNascimento != null) 'data_nascimento': dataNascimento,
      if (telefone != null) 'telefone': telefone,
      if (responsavelNome != null) 'responsavel_nome': responsavelNome,
      if (responsavelTelefone != null)
        'responsavel_telefone': responsavelTelefone,
      if (enderecoCompleto != null) 'endereco_completo': enderecoCompleto,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (tipoAtendimento != null) 'tipo_atendimento': tipoAtendimento,
      if (convenioNome != null) 'convenio_nome': convenioNome,
      if (valorPadraoSessao != null) 'valor_padrao_sessao': valorPadraoSessao,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PacientesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? nomeCompleto,
    Value<String?>? cpf,
    Value<DateTime?>? dataNascimento,
    Value<String?>? telefone,
    Value<String?>? responsavelNome,
    Value<String?>? responsavelTelefone,
    Value<String>? enderecoCompleto,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? tipoAtendimento,
    Value<String?>? convenioNome,
    Value<double>? valorPadraoSessao,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return PacientesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      nomeCompleto: nomeCompleto ?? this.nomeCompleto,
      cpf: cpf ?? this.cpf,
      dataNascimento: dataNascimento ?? this.dataNascimento,
      telefone: telefone ?? this.telefone,
      responsavelNome: responsavelNome ?? this.responsavelNome,
      responsavelTelefone: responsavelTelefone ?? this.responsavelTelefone,
      enderecoCompleto: enderecoCompleto ?? this.enderecoCompleto,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tipoAtendimento: tipoAtendimento ?? this.tipoAtendimento,
      convenioNome: convenioNome ?? this.convenioNome,
      valorPadraoSessao: valorPadraoSessao ?? this.valorPadraoSessao,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (nomeCompleto.present) {
      map['nome_completo'] = Variable<String>(nomeCompleto.value);
    }
    if (cpf.present) {
      map['cpf'] = Variable<String>(cpf.value);
    }
    if (dataNascimento.present) {
      map['data_nascimento'] = Variable<DateTime>(dataNascimento.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (responsavelNome.present) {
      map['responsavel_nome'] = Variable<String>(responsavelNome.value);
    }
    if (responsavelTelefone.present) {
      map['responsavel_telefone'] = Variable<String>(responsavelTelefone.value);
    }
    if (enderecoCompleto.present) {
      map['endereco_completo'] = Variable<String>(enderecoCompleto.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (tipoAtendimento.present) {
      map['tipo_atendimento'] = Variable<String>(tipoAtendimento.value);
    }
    if (convenioNome.present) {
      map['convenio_nome'] = Variable<String>(convenioNome.value);
    }
    if (valorPadraoSessao.present) {
      map['valor_padrao_sessao'] = Variable<double>(valorPadraoSessao.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PacientesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('nomeCompleto: $nomeCompleto, ')
          ..write('cpf: $cpf, ')
          ..write('dataNascimento: $dataNascimento, ')
          ..write('telefone: $telefone, ')
          ..write('responsavelNome: $responsavelNome, ')
          ..write('responsavelTelefone: $responsavelTelefone, ')
          ..write('enderecoCompleto: $enderecoCompleto, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipoAtendimento: $tipoAtendimento, ')
          ..write('convenioNome: $convenioNome, ')
          ..write('valorPadraoSessao: $valorPadraoSessao, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PacotesFinanceirosTable extends PacotesFinanceiros
    with TableInfo<$PacotesFinanceirosTable, PacotesFinanceiro> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PacotesFinanceirosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _pacienteIdMeta = const VerificationMeta(
    'pacienteId',
  );
  @override
  late final GeneratedColumn<String> pacienteId = GeneratedColumn<String>(
    'paciente_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacientes (id)',
    ),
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
  static const VerificationMeta _qtdSessoesTotalMeta = const VerificationMeta(
    'qtdSessoesTotal',
  );
  @override
  late final GeneratedColumn<int> qtdSessoesTotal = GeneratedColumn<int>(
    'qtd_sessoes_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtdSessoesRealizadasMeta =
      const VerificationMeta('qtdSessoesRealizadas');
  @override
  late final GeneratedColumn<int> qtdSessoesRealizadas = GeneratedColumn<int>(
    'qtd_sessoes_realizadas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _valorTotalMeta = const VerificationMeta(
    'valorTotal',
  );
  @override
  late final GeneratedColumn<double> valorTotal = GeneratedColumn<double>(
    'valor_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ativo'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    descricao,
    qtdSessoesTotal,
    qtdSessoesRealizadas,
    valorTotal,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pacotes_financeiros';
  @override
  VerificationContext validateIntegrity(
    Insertable<PacotesFinanceiro> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('paciente_id')) {
      context.handle(
        _pacienteIdMeta,
        pacienteId.isAcceptableOrUnknown(data['paciente_id']!, _pacienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pacienteIdMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('qtd_sessoes_total')) {
      context.handle(
        _qtdSessoesTotalMeta,
        qtdSessoesTotal.isAcceptableOrUnknown(
          data['qtd_sessoes_total']!,
          _qtdSessoesTotalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qtdSessoesTotalMeta);
    }
    if (data.containsKey('qtd_sessoes_realizadas')) {
      context.handle(
        _qtdSessoesRealizadasMeta,
        qtdSessoesRealizadas.isAcceptableOrUnknown(
          data['qtd_sessoes_realizadas']!,
          _qtdSessoesRealizadasMeta,
        ),
      );
    }
    if (data.containsKey('valor_total')) {
      context.handle(
        _valorTotalMeta,
        valorTotal.isAcceptableOrUnknown(data['valor_total']!, _valorTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_valorTotalMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PacotesFinanceiro map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PacotesFinanceiro(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      pacienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paciente_id'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      qtdSessoesTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qtd_sessoes_total'],
      )!,
      qtdSessoesRealizadas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qtd_sessoes_realizadas'],
      )!,
      valorTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_total'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $PacotesFinanceirosTable createAlias(String alias) {
    return $PacotesFinanceirosTable(attachedDatabase, alias);
  }
}

class PacotesFinanceiro extends DataClass
    implements Insertable<PacotesFinanceiro> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String pacienteId;
  final String descricao;
  final int qtdSessoesTotal;
  final int qtdSessoesRealizadas;
  final double valorTotal;
  final String status;
  const PacotesFinanceiro({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.pacienteId,
    required this.descricao,
    required this.qtdSessoesTotal,
    required this.qtdSessoesRealizadas,
    required this.valorTotal,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['paciente_id'] = Variable<String>(pacienteId);
    map['descricao'] = Variable<String>(descricao);
    map['qtd_sessoes_total'] = Variable<int>(qtdSessoesTotal);
    map['qtd_sessoes_realizadas'] = Variable<int>(qtdSessoesRealizadas);
    map['valor_total'] = Variable<double>(valorTotal);
    map['status'] = Variable<String>(status);
    return map;
  }

  PacotesFinanceirosCompanion toCompanion(bool nullToAbsent) {
    return PacotesFinanceirosCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      pacienteId: Value(pacienteId),
      descricao: Value(descricao),
      qtdSessoesTotal: Value(qtdSessoesTotal),
      qtdSessoesRealizadas: Value(qtdSessoesRealizadas),
      valorTotal: Value(valorTotal),
      status: Value(status),
    );
  }

  factory PacotesFinanceiro.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PacotesFinanceiro(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      pacienteId: serializer.fromJson<String>(json['pacienteId']),
      descricao: serializer.fromJson<String>(json['descricao']),
      qtdSessoesTotal: serializer.fromJson<int>(json['qtdSessoesTotal']),
      qtdSessoesRealizadas: serializer.fromJson<int>(
        json['qtdSessoesRealizadas'],
      ),
      valorTotal: serializer.fromJson<double>(json['valorTotal']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'pacienteId': serializer.toJson<String>(pacienteId),
      'descricao': serializer.toJson<String>(descricao),
      'qtdSessoesTotal': serializer.toJson<int>(qtdSessoesTotal),
      'qtdSessoesRealizadas': serializer.toJson<int>(qtdSessoesRealizadas),
      'valorTotal': serializer.toJson<double>(valorTotal),
      'status': serializer.toJson<String>(status),
    };
  }

  PacotesFinanceiro copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? pacienteId,
    String? descricao,
    int? qtdSessoesTotal,
    int? qtdSessoesRealizadas,
    double? valorTotal,
    String? status,
  }) => PacotesFinanceiro(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    pacienteId: pacienteId ?? this.pacienteId,
    descricao: descricao ?? this.descricao,
    qtdSessoesTotal: qtdSessoesTotal ?? this.qtdSessoesTotal,
    qtdSessoesRealizadas: qtdSessoesRealizadas ?? this.qtdSessoesRealizadas,
    valorTotal: valorTotal ?? this.valorTotal,
    status: status ?? this.status,
  );
  PacotesFinanceiro copyWithCompanion(PacotesFinanceirosCompanion data) {
    return PacotesFinanceiro(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      pacienteId: data.pacienteId.present
          ? data.pacienteId.value
          : this.pacienteId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      qtdSessoesTotal: data.qtdSessoesTotal.present
          ? data.qtdSessoesTotal.value
          : this.qtdSessoesTotal,
      qtdSessoesRealizadas: data.qtdSessoesRealizadas.present
          ? data.qtdSessoesRealizadas.value
          : this.qtdSessoesRealizadas,
      valorTotal: data.valorTotal.present
          ? data.valorTotal.value
          : this.valorTotal,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PacotesFinanceiro(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('descricao: $descricao, ')
          ..write('qtdSessoesTotal: $qtdSessoesTotal, ')
          ..write('qtdSessoesRealizadas: $qtdSessoesRealizadas, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    descricao,
    qtdSessoesTotal,
    qtdSessoesRealizadas,
    valorTotal,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PacotesFinanceiro &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.pacienteId == this.pacienteId &&
          other.descricao == this.descricao &&
          other.qtdSessoesTotal == this.qtdSessoesTotal &&
          other.qtdSessoesRealizadas == this.qtdSessoesRealizadas &&
          other.valorTotal == this.valorTotal &&
          other.status == this.status);
}

class PacotesFinanceirosCompanion extends UpdateCompanion<PacotesFinanceiro> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> pacienteId;
  final Value<String> descricao;
  final Value<int> qtdSessoesTotal;
  final Value<int> qtdSessoesRealizadas;
  final Value<double> valorTotal;
  final Value<String> status;
  final Value<int> rowid;
  const PacotesFinanceirosCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.pacienteId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.qtdSessoesTotal = const Value.absent(),
    this.qtdSessoesRealizadas = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PacotesFinanceirosCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String pacienteId,
    required String descricao,
    required int qtdSessoesTotal,
    this.qtdSessoesRealizadas = const Value.absent(),
    required double valorTotal,
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       pacienteId = Value(pacienteId),
       descricao = Value(descricao),
       qtdSessoesTotal = Value(qtdSessoesTotal),
       valorTotal = Value(valorTotal);
  static Insertable<PacotesFinanceiro> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? pacienteId,
    Expression<String>? descricao,
    Expression<int>? qtdSessoesTotal,
    Expression<int>? qtdSessoesRealizadas,
    Expression<double>? valorTotal,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (pacienteId != null) 'paciente_id': pacienteId,
      if (descricao != null) 'descricao': descricao,
      if (qtdSessoesTotal != null) 'qtd_sessoes_total': qtdSessoesTotal,
      if (qtdSessoesRealizadas != null)
        'qtd_sessoes_realizadas': qtdSessoesRealizadas,
      if (valorTotal != null) 'valor_total': valorTotal,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PacotesFinanceirosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? pacienteId,
    Value<String>? descricao,
    Value<int>? qtdSessoesTotal,
    Value<int>? qtdSessoesRealizadas,
    Value<double>? valorTotal,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return PacotesFinanceirosCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      pacienteId: pacienteId ?? this.pacienteId,
      descricao: descricao ?? this.descricao,
      qtdSessoesTotal: qtdSessoesTotal ?? this.qtdSessoesTotal,
      qtdSessoesRealizadas: qtdSessoesRealizadas ?? this.qtdSessoesRealizadas,
      valorTotal: valorTotal ?? this.valorTotal,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (pacienteId.present) {
      map['paciente_id'] = Variable<String>(pacienteId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (qtdSessoesTotal.present) {
      map['qtd_sessoes_total'] = Variable<int>(qtdSessoesTotal.value);
    }
    if (qtdSessoesRealizadas.present) {
      map['qtd_sessoes_realizadas'] = Variable<int>(qtdSessoesRealizadas.value);
    }
    if (valorTotal.present) {
      map['valor_total'] = Variable<double>(valorTotal.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PacotesFinanceirosCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('descricao: $descricao, ')
          ..write('qtdSessoesTotal: $qtdSessoesTotal, ')
          ..write('qtdSessoesRealizadas: $qtdSessoesRealizadas, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AgendamentosTable extends Agendamentos
    with TableInfo<$AgendamentosTable, Agendamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _pacienteIdMeta = const VerificationMeta(
    'pacienteId',
  );
  @override
  late final GeneratedColumn<String> pacienteId = GeneratedColumn<String>(
    'paciente_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacientes (id)',
    ),
  );
  static const VerificationMeta _pacoteIdMeta = const VerificationMeta(
    'pacoteId',
  );
  @override
  late final GeneratedColumn<String> pacoteId = GeneratedColumn<String>(
    'pacote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacotes_financeiros (id)',
    ),
  );
  static const VerificationMeta _dataHoraInicioMeta = const VerificationMeta(
    'dataHoraInicio',
  );
  @override
  late final GeneratedColumn<DateTime> dataHoraInicio =
      GeneratedColumn<DateTime>(
        'data_hora_inicio',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dataHoraFimMeta = const VerificationMeta(
    'dataHoraFim',
  );
  @override
  late final GeneratedColumn<DateTime> dataHoraFim = GeneratedColumn<DateTime>(
    'data_hora_fim',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('agendado'),
  );
  static const VerificationMeta _recorrenciaRegraMeta = const VerificationMeta(
    'recorrenciaRegra',
  );
  @override
  late final GeneratedColumn<String> recorrenciaRegra = GeneratedColumn<String>(
    'recorrencia_regra',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordemRotaMeta = const VerificationMeta(
    'ordemRota',
  );
  @override
  late final GeneratedColumn<int> ordemRota = GeneratedColumn<int>(
    'ordem_rota',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesAgendaMeta = const VerificationMeta(
    'observacoesAgenda',
  );
  @override
  late final GeneratedColumn<String> observacoesAgenda =
      GeneratedColumn<String>(
        'observacoes_agenda',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    pacoteId,
    dataHoraInicio,
    dataHoraFim,
    status,
    recorrenciaRegra,
    ordemRota,
    observacoesAgenda,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agendamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Agendamento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('paciente_id')) {
      context.handle(
        _pacienteIdMeta,
        pacienteId.isAcceptableOrUnknown(data['paciente_id']!, _pacienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pacienteIdMeta);
    }
    if (data.containsKey('pacote_id')) {
      context.handle(
        _pacoteIdMeta,
        pacoteId.isAcceptableOrUnknown(data['pacote_id']!, _pacoteIdMeta),
      );
    }
    if (data.containsKey('data_hora_inicio')) {
      context.handle(
        _dataHoraInicioMeta,
        dataHoraInicio.isAcceptableOrUnknown(
          data['data_hora_inicio']!,
          _dataHoraInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataHoraInicioMeta);
    }
    if (data.containsKey('data_hora_fim')) {
      context.handle(
        _dataHoraFimMeta,
        dataHoraFim.isAcceptableOrUnknown(
          data['data_hora_fim']!,
          _dataHoraFimMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataHoraFimMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('recorrencia_regra')) {
      context.handle(
        _recorrenciaRegraMeta,
        recorrenciaRegra.isAcceptableOrUnknown(
          data['recorrencia_regra']!,
          _recorrenciaRegraMeta,
        ),
      );
    }
    if (data.containsKey('ordem_rota')) {
      context.handle(
        _ordemRotaMeta,
        ordemRota.isAcceptableOrUnknown(data['ordem_rota']!, _ordemRotaMeta),
      );
    }
    if (data.containsKey('observacoes_agenda')) {
      context.handle(
        _observacoesAgendaMeta,
        observacoesAgenda.isAcceptableOrUnknown(
          data['observacoes_agenda']!,
          _observacoesAgendaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Agendamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Agendamento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      pacienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paciente_id'],
      )!,
      pacoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pacote_id'],
      ),
      dataHoraInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_hora_inicio'],
      )!,
      dataHoraFim: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_hora_fim'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      recorrenciaRegra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorrencia_regra'],
      ),
      ordemRota: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem_rota'],
      ),
      observacoesAgenda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes_agenda'],
      ),
    );
  }

  @override
  $AgendamentosTable createAlias(String alias) {
    return $AgendamentosTable(attachedDatabase, alias);
  }
}

class Agendamento extends DataClass implements Insertable<Agendamento> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String pacienteId;
  final String? pacoteId;
  final DateTime dataHoraInicio;
  final DateTime dataHoraFim;
  final String status;
  final String? recorrenciaRegra;
  final int? ordemRota;
  final String? observacoesAgenda;
  const Agendamento({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.pacienteId,
    this.pacoteId,
    required this.dataHoraInicio,
    required this.dataHoraFim,
    required this.status,
    this.recorrenciaRegra,
    this.ordemRota,
    this.observacoesAgenda,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['paciente_id'] = Variable<String>(pacienteId);
    if (!nullToAbsent || pacoteId != null) {
      map['pacote_id'] = Variable<String>(pacoteId);
    }
    map['data_hora_inicio'] = Variable<DateTime>(dataHoraInicio);
    map['data_hora_fim'] = Variable<DateTime>(dataHoraFim);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || recorrenciaRegra != null) {
      map['recorrencia_regra'] = Variable<String>(recorrenciaRegra);
    }
    if (!nullToAbsent || ordemRota != null) {
      map['ordem_rota'] = Variable<int>(ordemRota);
    }
    if (!nullToAbsent || observacoesAgenda != null) {
      map['observacoes_agenda'] = Variable<String>(observacoesAgenda);
    }
    return map;
  }

  AgendamentosCompanion toCompanion(bool nullToAbsent) {
    return AgendamentosCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      pacienteId: Value(pacienteId),
      pacoteId: pacoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(pacoteId),
      dataHoraInicio: Value(dataHoraInicio),
      dataHoraFim: Value(dataHoraFim),
      status: Value(status),
      recorrenciaRegra: recorrenciaRegra == null && nullToAbsent
          ? const Value.absent()
          : Value(recorrenciaRegra),
      ordemRota: ordemRota == null && nullToAbsent
          ? const Value.absent()
          : Value(ordemRota),
      observacoesAgenda: observacoesAgenda == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoesAgenda),
    );
  }

  factory Agendamento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Agendamento(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      pacienteId: serializer.fromJson<String>(json['pacienteId']),
      pacoteId: serializer.fromJson<String?>(json['pacoteId']),
      dataHoraInicio: serializer.fromJson<DateTime>(json['dataHoraInicio']),
      dataHoraFim: serializer.fromJson<DateTime>(json['dataHoraFim']),
      status: serializer.fromJson<String>(json['status']),
      recorrenciaRegra: serializer.fromJson<String?>(json['recorrenciaRegra']),
      ordemRota: serializer.fromJson<int?>(json['ordemRota']),
      observacoesAgenda: serializer.fromJson<String?>(
        json['observacoesAgenda'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'pacienteId': serializer.toJson<String>(pacienteId),
      'pacoteId': serializer.toJson<String?>(pacoteId),
      'dataHoraInicio': serializer.toJson<DateTime>(dataHoraInicio),
      'dataHoraFim': serializer.toJson<DateTime>(dataHoraFim),
      'status': serializer.toJson<String>(status),
      'recorrenciaRegra': serializer.toJson<String?>(recorrenciaRegra),
      'ordemRota': serializer.toJson<int?>(ordemRota),
      'observacoesAgenda': serializer.toJson<String?>(observacoesAgenda),
    };
  }

  Agendamento copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? pacienteId,
    Value<String?> pacoteId = const Value.absent(),
    DateTime? dataHoraInicio,
    DateTime? dataHoraFim,
    String? status,
    Value<String?> recorrenciaRegra = const Value.absent(),
    Value<int?> ordemRota = const Value.absent(),
    Value<String?> observacoesAgenda = const Value.absent(),
  }) => Agendamento(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    pacienteId: pacienteId ?? this.pacienteId,
    pacoteId: pacoteId.present ? pacoteId.value : this.pacoteId,
    dataHoraInicio: dataHoraInicio ?? this.dataHoraInicio,
    dataHoraFim: dataHoraFim ?? this.dataHoraFim,
    status: status ?? this.status,
    recorrenciaRegra: recorrenciaRegra.present
        ? recorrenciaRegra.value
        : this.recorrenciaRegra,
    ordemRota: ordemRota.present ? ordemRota.value : this.ordemRota,
    observacoesAgenda: observacoesAgenda.present
        ? observacoesAgenda.value
        : this.observacoesAgenda,
  );
  Agendamento copyWithCompanion(AgendamentosCompanion data) {
    return Agendamento(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      pacienteId: data.pacienteId.present
          ? data.pacienteId.value
          : this.pacienteId,
      pacoteId: data.pacoteId.present ? data.pacoteId.value : this.pacoteId,
      dataHoraInicio: data.dataHoraInicio.present
          ? data.dataHoraInicio.value
          : this.dataHoraInicio,
      dataHoraFim: data.dataHoraFim.present
          ? data.dataHoraFim.value
          : this.dataHoraFim,
      status: data.status.present ? data.status.value : this.status,
      recorrenciaRegra: data.recorrenciaRegra.present
          ? data.recorrenciaRegra.value
          : this.recorrenciaRegra,
      ordemRota: data.ordemRota.present ? data.ordemRota.value : this.ordemRota,
      observacoesAgenda: data.observacoesAgenda.present
          ? data.observacoesAgenda.value
          : this.observacoesAgenda,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Agendamento(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('pacoteId: $pacoteId, ')
          ..write('dataHoraInicio: $dataHoraInicio, ')
          ..write('dataHoraFim: $dataHoraFim, ')
          ..write('status: $status, ')
          ..write('recorrenciaRegra: $recorrenciaRegra, ')
          ..write('ordemRota: $ordemRota, ')
          ..write('observacoesAgenda: $observacoesAgenda')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    pacoteId,
    dataHoraInicio,
    dataHoraFim,
    status,
    recorrenciaRegra,
    ordemRota,
    observacoesAgenda,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Agendamento &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.pacienteId == this.pacienteId &&
          other.pacoteId == this.pacoteId &&
          other.dataHoraInicio == this.dataHoraInicio &&
          other.dataHoraFim == this.dataHoraFim &&
          other.status == this.status &&
          other.recorrenciaRegra == this.recorrenciaRegra &&
          other.ordemRota == this.ordemRota &&
          other.observacoesAgenda == this.observacoesAgenda);
}

class AgendamentosCompanion extends UpdateCompanion<Agendamento> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> pacienteId;
  final Value<String?> pacoteId;
  final Value<DateTime> dataHoraInicio;
  final Value<DateTime> dataHoraFim;
  final Value<String> status;
  final Value<String?> recorrenciaRegra;
  final Value<int?> ordemRota;
  final Value<String?> observacoesAgenda;
  final Value<int> rowid;
  const AgendamentosCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.pacienteId = const Value.absent(),
    this.pacoteId = const Value.absent(),
    this.dataHoraInicio = const Value.absent(),
    this.dataHoraFim = const Value.absent(),
    this.status = const Value.absent(),
    this.recorrenciaRegra = const Value.absent(),
    this.ordemRota = const Value.absent(),
    this.observacoesAgenda = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AgendamentosCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String pacienteId,
    this.pacoteId = const Value.absent(),
    required DateTime dataHoraInicio,
    required DateTime dataHoraFim,
    this.status = const Value.absent(),
    this.recorrenciaRegra = const Value.absent(),
    this.ordemRota = const Value.absent(),
    this.observacoesAgenda = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       pacienteId = Value(pacienteId),
       dataHoraInicio = Value(dataHoraInicio),
       dataHoraFim = Value(dataHoraFim);
  static Insertable<Agendamento> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? pacienteId,
    Expression<String>? pacoteId,
    Expression<DateTime>? dataHoraInicio,
    Expression<DateTime>? dataHoraFim,
    Expression<String>? status,
    Expression<String>? recorrenciaRegra,
    Expression<int>? ordemRota,
    Expression<String>? observacoesAgenda,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (pacienteId != null) 'paciente_id': pacienteId,
      if (pacoteId != null) 'pacote_id': pacoteId,
      if (dataHoraInicio != null) 'data_hora_inicio': dataHoraInicio,
      if (dataHoraFim != null) 'data_hora_fim': dataHoraFim,
      if (status != null) 'status': status,
      if (recorrenciaRegra != null) 'recorrencia_regra': recorrenciaRegra,
      if (ordemRota != null) 'ordem_rota': ordemRota,
      if (observacoesAgenda != null) 'observacoes_agenda': observacoesAgenda,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AgendamentosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? pacienteId,
    Value<String?>? pacoteId,
    Value<DateTime>? dataHoraInicio,
    Value<DateTime>? dataHoraFim,
    Value<String>? status,
    Value<String?>? recorrenciaRegra,
    Value<int?>? ordemRota,
    Value<String?>? observacoesAgenda,
    Value<int>? rowid,
  }) {
    return AgendamentosCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      pacienteId: pacienteId ?? this.pacienteId,
      pacoteId: pacoteId ?? this.pacoteId,
      dataHoraInicio: dataHoraInicio ?? this.dataHoraInicio,
      dataHoraFim: dataHoraFim ?? this.dataHoraFim,
      status: status ?? this.status,
      recorrenciaRegra: recorrenciaRegra ?? this.recorrenciaRegra,
      ordemRota: ordemRota ?? this.ordemRota,
      observacoesAgenda: observacoesAgenda ?? this.observacoesAgenda,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (pacienteId.present) {
      map['paciente_id'] = Variable<String>(pacienteId.value);
    }
    if (pacoteId.present) {
      map['pacote_id'] = Variable<String>(pacoteId.value);
    }
    if (dataHoraInicio.present) {
      map['data_hora_inicio'] = Variable<DateTime>(dataHoraInicio.value);
    }
    if (dataHoraFim.present) {
      map['data_hora_fim'] = Variable<DateTime>(dataHoraFim.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (recorrenciaRegra.present) {
      map['recorrencia_regra'] = Variable<String>(recorrenciaRegra.value);
    }
    if (ordemRota.present) {
      map['ordem_rota'] = Variable<int>(ordemRota.value);
    }
    if (observacoesAgenda.present) {
      map['observacoes_agenda'] = Variable<String>(observacoesAgenda.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('pacoteId: $pacoteId, ')
          ..write('dataHoraInicio: $dataHoraInicio, ')
          ..write('dataHoraFim: $dataHoraFim, ')
          ..write('status: $status, ')
          ..write('recorrenciaRegra: $recorrenciaRegra, ')
          ..write('ordemRota: $ordemRota, ')
          ..write('observacoesAgenda: $observacoesAgenda, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnamnesesTable extends Anamneses
    with TableInfo<$AnamnesesTable, Anamnese> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnamnesesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _pacienteIdMeta = const VerificationMeta(
    'pacienteId',
  );
  @override
  late final GeneratedColumn<String> pacienteId = GeneratedColumn<String>(
    'paciente_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacientes (id)',
    ),
  );
  static const VerificationMeta _queixaPrincipalMeta = const VerificationMeta(
    'queixaPrincipal',
  );
  @override
  late final GeneratedColumn<String> queixaPrincipal = GeneratedColumn<String>(
    'queixa_principal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diagnosticoClinicoMeta =
      const VerificationMeta('diagnosticoClinico');
  @override
  late final GeneratedColumn<String> diagnosticoClinico =
      GeneratedColumn<String>(
        'diagnostico_clinico',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _comorbidadesAlergiasMeta =
      const VerificationMeta('comorbidadesAlergias');
  @override
  late final GeneratedColumn<String> comorbidadesAlergias =
      GeneratedColumn<String>(
        'comorbidades_alergias',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dadosEspecificosJsonMeta =
      const VerificationMeta('dadosEspecificosJson');
  @override
  late final GeneratedColumn<String> dadosEspecificosJson =
      GeneratedColumn<String>(
        'dados_especificos_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _dataAvaliacaoMeta = const VerificationMeta(
    'dataAvaliacao',
  );
  @override
  late final GeneratedColumn<DateTime> dataAvaliacao =
      GeneratedColumn<DateTime>(
        'data_avaliacao',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    queixaPrincipal,
    diagnosticoClinico,
    comorbidadesAlergias,
    dadosEspecificosJson,
    dataAvaliacao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anamneses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Anamnese> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('paciente_id')) {
      context.handle(
        _pacienteIdMeta,
        pacienteId.isAcceptableOrUnknown(data['paciente_id']!, _pacienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pacienteIdMeta);
    }
    if (data.containsKey('queixa_principal')) {
      context.handle(
        _queixaPrincipalMeta,
        queixaPrincipal.isAcceptableOrUnknown(
          data['queixa_principal']!,
          _queixaPrincipalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queixaPrincipalMeta);
    }
    if (data.containsKey('diagnostico_clinico')) {
      context.handle(
        _diagnosticoClinicoMeta,
        diagnosticoClinico.isAcceptableOrUnknown(
          data['diagnostico_clinico']!,
          _diagnosticoClinicoMeta,
        ),
      );
    }
    if (data.containsKey('comorbidades_alergias')) {
      context.handle(
        _comorbidadesAlergiasMeta,
        comorbidadesAlergias.isAcceptableOrUnknown(
          data['comorbidades_alergias']!,
          _comorbidadesAlergiasMeta,
        ),
      );
    }
    if (data.containsKey('dados_especificos_json')) {
      context.handle(
        _dadosEspecificosJsonMeta,
        dadosEspecificosJson.isAcceptableOrUnknown(
          data['dados_especificos_json']!,
          _dadosEspecificosJsonMeta,
        ),
      );
    }
    if (data.containsKey('data_avaliacao')) {
      context.handle(
        _dataAvaliacaoMeta,
        dataAvaliacao.isAcceptableOrUnknown(
          data['data_avaliacao']!,
          _dataAvaliacaoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Anamnese map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Anamnese(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      pacienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paciente_id'],
      )!,
      queixaPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}queixa_principal'],
      )!,
      diagnosticoClinico: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diagnostico_clinico'],
      ),
      comorbidadesAlergias: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comorbidades_alergias'],
      ),
      dadosEspecificosJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dados_especificos_json'],
      )!,
      dataAvaliacao: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_avaliacao'],
      )!,
    );
  }

  @override
  $AnamnesesTable createAlias(String alias) {
    return $AnamnesesTable(attachedDatabase, alias);
  }
}

class Anamnese extends DataClass implements Insertable<Anamnese> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String pacienteId;
  final String queixaPrincipal;
  final String? diagnosticoClinico;
  final String? comorbidadesAlergias;
  final String dadosEspecificosJson;
  final DateTime dataAvaliacao;
  const Anamnese({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.pacienteId,
    required this.queixaPrincipal,
    this.diagnosticoClinico,
    this.comorbidadesAlergias,
    required this.dadosEspecificosJson,
    required this.dataAvaliacao,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['paciente_id'] = Variable<String>(pacienteId);
    map['queixa_principal'] = Variable<String>(queixaPrincipal);
    if (!nullToAbsent || diagnosticoClinico != null) {
      map['diagnostico_clinico'] = Variable<String>(diagnosticoClinico);
    }
    if (!nullToAbsent || comorbidadesAlergias != null) {
      map['comorbidades_alergias'] = Variable<String>(comorbidadesAlergias);
    }
    map['dados_especificos_json'] = Variable<String>(dadosEspecificosJson);
    map['data_avaliacao'] = Variable<DateTime>(dataAvaliacao);
    return map;
  }

  AnamnesesCompanion toCompanion(bool nullToAbsent) {
    return AnamnesesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      pacienteId: Value(pacienteId),
      queixaPrincipal: Value(queixaPrincipal),
      diagnosticoClinico: diagnosticoClinico == null && nullToAbsent
          ? const Value.absent()
          : Value(diagnosticoClinico),
      comorbidadesAlergias: comorbidadesAlergias == null && nullToAbsent
          ? const Value.absent()
          : Value(comorbidadesAlergias),
      dadosEspecificosJson: Value(dadosEspecificosJson),
      dataAvaliacao: Value(dataAvaliacao),
    );
  }

  factory Anamnese.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Anamnese(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      pacienteId: serializer.fromJson<String>(json['pacienteId']),
      queixaPrincipal: serializer.fromJson<String>(json['queixaPrincipal']),
      diagnosticoClinico: serializer.fromJson<String?>(
        json['diagnosticoClinico'],
      ),
      comorbidadesAlergias: serializer.fromJson<String?>(
        json['comorbidadesAlergias'],
      ),
      dadosEspecificosJson: serializer.fromJson<String>(
        json['dadosEspecificosJson'],
      ),
      dataAvaliacao: serializer.fromJson<DateTime>(json['dataAvaliacao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'pacienteId': serializer.toJson<String>(pacienteId),
      'queixaPrincipal': serializer.toJson<String>(queixaPrincipal),
      'diagnosticoClinico': serializer.toJson<String?>(diagnosticoClinico),
      'comorbidadesAlergias': serializer.toJson<String?>(comorbidadesAlergias),
      'dadosEspecificosJson': serializer.toJson<String>(dadosEspecificosJson),
      'dataAvaliacao': serializer.toJson<DateTime>(dataAvaliacao),
    };
  }

  Anamnese copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? pacienteId,
    String? queixaPrincipal,
    Value<String?> diagnosticoClinico = const Value.absent(),
    Value<String?> comorbidadesAlergias = const Value.absent(),
    String? dadosEspecificosJson,
    DateTime? dataAvaliacao,
  }) => Anamnese(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    pacienteId: pacienteId ?? this.pacienteId,
    queixaPrincipal: queixaPrincipal ?? this.queixaPrincipal,
    diagnosticoClinico: diagnosticoClinico.present
        ? diagnosticoClinico.value
        : this.diagnosticoClinico,
    comorbidadesAlergias: comorbidadesAlergias.present
        ? comorbidadesAlergias.value
        : this.comorbidadesAlergias,
    dadosEspecificosJson: dadosEspecificosJson ?? this.dadosEspecificosJson,
    dataAvaliacao: dataAvaliacao ?? this.dataAvaliacao,
  );
  Anamnese copyWithCompanion(AnamnesesCompanion data) {
    return Anamnese(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      pacienteId: data.pacienteId.present
          ? data.pacienteId.value
          : this.pacienteId,
      queixaPrincipal: data.queixaPrincipal.present
          ? data.queixaPrincipal.value
          : this.queixaPrincipal,
      diagnosticoClinico: data.diagnosticoClinico.present
          ? data.diagnosticoClinico.value
          : this.diagnosticoClinico,
      comorbidadesAlergias: data.comorbidadesAlergias.present
          ? data.comorbidadesAlergias.value
          : this.comorbidadesAlergias,
      dadosEspecificosJson: data.dadosEspecificosJson.present
          ? data.dadosEspecificosJson.value
          : this.dadosEspecificosJson,
      dataAvaliacao: data.dataAvaliacao.present
          ? data.dataAvaliacao.value
          : this.dataAvaliacao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Anamnese(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('queixaPrincipal: $queixaPrincipal, ')
          ..write('diagnosticoClinico: $diagnosticoClinico, ')
          ..write('comorbidadesAlergias: $comorbidadesAlergias, ')
          ..write('dadosEspecificosJson: $dadosEspecificosJson, ')
          ..write('dataAvaliacao: $dataAvaliacao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    queixaPrincipal,
    diagnosticoClinico,
    comorbidadesAlergias,
    dadosEspecificosJson,
    dataAvaliacao,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Anamnese &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.pacienteId == this.pacienteId &&
          other.queixaPrincipal == this.queixaPrincipal &&
          other.diagnosticoClinico == this.diagnosticoClinico &&
          other.comorbidadesAlergias == this.comorbidadesAlergias &&
          other.dadosEspecificosJson == this.dadosEspecificosJson &&
          other.dataAvaliacao == this.dataAvaliacao);
}

class AnamnesesCompanion extends UpdateCompanion<Anamnese> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> pacienteId;
  final Value<String> queixaPrincipal;
  final Value<String?> diagnosticoClinico;
  final Value<String?> comorbidadesAlergias;
  final Value<String> dadosEspecificosJson;
  final Value<DateTime> dataAvaliacao;
  final Value<int> rowid;
  const AnamnesesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.pacienteId = const Value.absent(),
    this.queixaPrincipal = const Value.absent(),
    this.diagnosticoClinico = const Value.absent(),
    this.comorbidadesAlergias = const Value.absent(),
    this.dadosEspecificosJson = const Value.absent(),
    this.dataAvaliacao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnamnesesCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String pacienteId,
    required String queixaPrincipal,
    this.diagnosticoClinico = const Value.absent(),
    this.comorbidadesAlergias = const Value.absent(),
    this.dadosEspecificosJson = const Value.absent(),
    this.dataAvaliacao = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       pacienteId = Value(pacienteId),
       queixaPrincipal = Value(queixaPrincipal);
  static Insertable<Anamnese> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? pacienteId,
    Expression<String>? queixaPrincipal,
    Expression<String>? diagnosticoClinico,
    Expression<String>? comorbidadesAlergias,
    Expression<String>? dadosEspecificosJson,
    Expression<DateTime>? dataAvaliacao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (pacienteId != null) 'paciente_id': pacienteId,
      if (queixaPrincipal != null) 'queixa_principal': queixaPrincipal,
      if (diagnosticoClinico != null) 'diagnostico_clinico': diagnosticoClinico,
      if (comorbidadesAlergias != null)
        'comorbidades_alergias': comorbidadesAlergias,
      if (dadosEspecificosJson != null)
        'dados_especificos_json': dadosEspecificosJson,
      if (dataAvaliacao != null) 'data_avaliacao': dataAvaliacao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnamnesesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? pacienteId,
    Value<String>? queixaPrincipal,
    Value<String?>? diagnosticoClinico,
    Value<String?>? comorbidadesAlergias,
    Value<String>? dadosEspecificosJson,
    Value<DateTime>? dataAvaliacao,
    Value<int>? rowid,
  }) {
    return AnamnesesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      pacienteId: pacienteId ?? this.pacienteId,
      queixaPrincipal: queixaPrincipal ?? this.queixaPrincipal,
      diagnosticoClinico: diagnosticoClinico ?? this.diagnosticoClinico,
      comorbidadesAlergias: comorbidadesAlergias ?? this.comorbidadesAlergias,
      dadosEspecificosJson: dadosEspecificosJson ?? this.dadosEspecificosJson,
      dataAvaliacao: dataAvaliacao ?? this.dataAvaliacao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (pacienteId.present) {
      map['paciente_id'] = Variable<String>(pacienteId.value);
    }
    if (queixaPrincipal.present) {
      map['queixa_principal'] = Variable<String>(queixaPrincipal.value);
    }
    if (diagnosticoClinico.present) {
      map['diagnostico_clinico'] = Variable<String>(diagnosticoClinico.value);
    }
    if (comorbidadesAlergias.present) {
      map['comorbidades_alergias'] = Variable<String>(
        comorbidadesAlergias.value,
      );
    }
    if (dadosEspecificosJson.present) {
      map['dados_especificos_json'] = Variable<String>(
        dadosEspecificosJson.value,
      );
    }
    if (dataAvaliacao.present) {
      map['data_avaliacao'] = Variable<DateTime>(dataAvaliacao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnamnesesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('queixaPrincipal: $queixaPrincipal, ')
          ..write('diagnosticoClinico: $diagnosticoClinico, ')
          ..write('comorbidadesAlergias: $comorbidadesAlergias, ')
          ..write('dadosEspecificosJson: $dadosEspecificosJson, ')
          ..write('dataAvaliacao: $dataAvaliacao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EvolucoesTable extends Evolucoes
    with TableInfo<$EvolucoesTable, Evolucoe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvolucoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _pacienteIdMeta = const VerificationMeta(
    'pacienteId',
  );
  @override
  late final GeneratedColumn<String> pacienteId = GeneratedColumn<String>(
    'paciente_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacientes (id)',
    ),
  );
  static const VerificationMeta _agendamentoIdMeta = const VerificationMeta(
    'agendamentoId',
  );
  @override
  late final GeneratedColumn<String> agendamentoId = GeneratedColumn<String>(
    'agendamento_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES agendamentos (id)',
    ),
  );
  static const VerificationMeta _evolucaoPaiIdMeta = const VerificationMeta(
    'evolucaoPaiId',
  );
  @override
  late final GeneratedColumn<String> evolucaoPaiId = GeneratedColumn<String>(
    'evolucao_pai_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataAtendimentoMeta = const VerificationMeta(
    'dataAtendimento',
  );
  @override
  late final GeneratedColumn<DateTime> dataAtendimento =
      GeneratedColumn<DateTime>(
        'data_atendimento',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _descricaoClinicaMeta = const VerificationMeta(
    'descricaoClinica',
  );
  @override
  late final GeneratedColumn<String> descricaoClinica = GeneratedColumn<String>(
    'descricao_clinica',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sinaisVitaisJsonMeta = const VerificationMeta(
    'sinaisVitaisJson',
  );
  @override
  late final GeneratedColumn<String> sinaisVitaisJson = GeneratedColumn<String>(
    'sinais_vitais_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _assinaturaPacienteUrlMeta =
      const VerificationMeta('assinaturaPacienteUrl');
  @override
  late final GeneratedColumn<String> assinaturaPacienteUrl =
      GeneratedColumn<String>(
        'assinatura_paciente_url',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _finalizadoMeta = const VerificationMeta(
    'finalizado',
  );
  @override
  late final GeneratedColumn<bool> finalizado = GeneratedColumn<bool>(
    'finalizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("finalizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    agendamentoId,
    evolucaoPaiId,
    dataAtendimento,
    descricaoClinica,
    sinaisVitaisJson,
    assinaturaPacienteUrl,
    finalizado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evolucoes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Evolucoe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('paciente_id')) {
      context.handle(
        _pacienteIdMeta,
        pacienteId.isAcceptableOrUnknown(data['paciente_id']!, _pacienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pacienteIdMeta);
    }
    if (data.containsKey('agendamento_id')) {
      context.handle(
        _agendamentoIdMeta,
        agendamentoId.isAcceptableOrUnknown(
          data['agendamento_id']!,
          _agendamentoIdMeta,
        ),
      );
    }
    if (data.containsKey('evolucao_pai_id')) {
      context.handle(
        _evolucaoPaiIdMeta,
        evolucaoPaiId.isAcceptableOrUnknown(
          data['evolucao_pai_id']!,
          _evolucaoPaiIdMeta,
        ),
      );
    }
    if (data.containsKey('data_atendimento')) {
      context.handle(
        _dataAtendimentoMeta,
        dataAtendimento.isAcceptableOrUnknown(
          data['data_atendimento']!,
          _dataAtendimentoMeta,
        ),
      );
    }
    if (data.containsKey('descricao_clinica')) {
      context.handle(
        _descricaoClinicaMeta,
        descricaoClinica.isAcceptableOrUnknown(
          data['descricao_clinica']!,
          _descricaoClinicaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descricaoClinicaMeta);
    }
    if (data.containsKey('sinais_vitais_json')) {
      context.handle(
        _sinaisVitaisJsonMeta,
        sinaisVitaisJson.isAcceptableOrUnknown(
          data['sinais_vitais_json']!,
          _sinaisVitaisJsonMeta,
        ),
      );
    }
    if (data.containsKey('assinatura_paciente_url')) {
      context.handle(
        _assinaturaPacienteUrlMeta,
        assinaturaPacienteUrl.isAcceptableOrUnknown(
          data['assinatura_paciente_url']!,
          _assinaturaPacienteUrlMeta,
        ),
      );
    }
    if (data.containsKey('finalizado')) {
      context.handle(
        _finalizadoMeta,
        finalizado.isAcceptableOrUnknown(data['finalizado']!, _finalizadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Evolucoe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Evolucoe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      pacienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paciente_id'],
      )!,
      agendamentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agendamento_id'],
      ),
      evolucaoPaiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evolucao_pai_id'],
      ),
      dataAtendimento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_atendimento'],
      )!,
      descricaoClinica: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao_clinica'],
      )!,
      sinaisVitaisJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sinais_vitais_json'],
      )!,
      assinaturaPacienteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assinatura_paciente_url'],
      ),
      finalizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}finalizado'],
      )!,
    );
  }

  @override
  $EvolucoesTable createAlias(String alias) {
    return $EvolucoesTable(attachedDatabase, alias);
  }
}

class Evolucoe extends DataClass implements Insertable<Evolucoe> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String pacienteId;
  final String? agendamentoId;
  final String? evolucaoPaiId;
  final DateTime dataAtendimento;
  final String descricaoClinica;
  final String sinaisVitaisJson;
  final String? assinaturaPacienteUrl;
  final bool finalizado;
  const Evolucoe({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.pacienteId,
    this.agendamentoId,
    this.evolucaoPaiId,
    required this.dataAtendimento,
    required this.descricaoClinica,
    required this.sinaisVitaisJson,
    this.assinaturaPacienteUrl,
    required this.finalizado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['paciente_id'] = Variable<String>(pacienteId);
    if (!nullToAbsent || agendamentoId != null) {
      map['agendamento_id'] = Variable<String>(agendamentoId);
    }
    if (!nullToAbsent || evolucaoPaiId != null) {
      map['evolucao_pai_id'] = Variable<String>(evolucaoPaiId);
    }
    map['data_atendimento'] = Variable<DateTime>(dataAtendimento);
    map['descricao_clinica'] = Variable<String>(descricaoClinica);
    map['sinais_vitais_json'] = Variable<String>(sinaisVitaisJson);
    if (!nullToAbsent || assinaturaPacienteUrl != null) {
      map['assinatura_paciente_url'] = Variable<String>(assinaturaPacienteUrl);
    }
    map['finalizado'] = Variable<bool>(finalizado);
    return map;
  }

  EvolucoesCompanion toCompanion(bool nullToAbsent) {
    return EvolucoesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      pacienteId: Value(pacienteId),
      agendamentoId: agendamentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(agendamentoId),
      evolucaoPaiId: evolucaoPaiId == null && nullToAbsent
          ? const Value.absent()
          : Value(evolucaoPaiId),
      dataAtendimento: Value(dataAtendimento),
      descricaoClinica: Value(descricaoClinica),
      sinaisVitaisJson: Value(sinaisVitaisJson),
      assinaturaPacienteUrl: assinaturaPacienteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(assinaturaPacienteUrl),
      finalizado: Value(finalizado),
    );
  }

  factory Evolucoe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Evolucoe(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      pacienteId: serializer.fromJson<String>(json['pacienteId']),
      agendamentoId: serializer.fromJson<String?>(json['agendamentoId']),
      evolucaoPaiId: serializer.fromJson<String?>(json['evolucaoPaiId']),
      dataAtendimento: serializer.fromJson<DateTime>(json['dataAtendimento']),
      descricaoClinica: serializer.fromJson<String>(json['descricaoClinica']),
      sinaisVitaisJson: serializer.fromJson<String>(json['sinaisVitaisJson']),
      assinaturaPacienteUrl: serializer.fromJson<String?>(
        json['assinaturaPacienteUrl'],
      ),
      finalizado: serializer.fromJson<bool>(json['finalizado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'pacienteId': serializer.toJson<String>(pacienteId),
      'agendamentoId': serializer.toJson<String?>(agendamentoId),
      'evolucaoPaiId': serializer.toJson<String?>(evolucaoPaiId),
      'dataAtendimento': serializer.toJson<DateTime>(dataAtendimento),
      'descricaoClinica': serializer.toJson<String>(descricaoClinica),
      'sinaisVitaisJson': serializer.toJson<String>(sinaisVitaisJson),
      'assinaturaPacienteUrl': serializer.toJson<String?>(
        assinaturaPacienteUrl,
      ),
      'finalizado': serializer.toJson<bool>(finalizado),
    };
  }

  Evolucoe copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? pacienteId,
    Value<String?> agendamentoId = const Value.absent(),
    Value<String?> evolucaoPaiId = const Value.absent(),
    DateTime? dataAtendimento,
    String? descricaoClinica,
    String? sinaisVitaisJson,
    Value<String?> assinaturaPacienteUrl = const Value.absent(),
    bool? finalizado,
  }) => Evolucoe(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    pacienteId: pacienteId ?? this.pacienteId,
    agendamentoId: agendamentoId.present
        ? agendamentoId.value
        : this.agendamentoId,
    evolucaoPaiId: evolucaoPaiId.present
        ? evolucaoPaiId.value
        : this.evolucaoPaiId,
    dataAtendimento: dataAtendimento ?? this.dataAtendimento,
    descricaoClinica: descricaoClinica ?? this.descricaoClinica,
    sinaisVitaisJson: sinaisVitaisJson ?? this.sinaisVitaisJson,
    assinaturaPacienteUrl: assinaturaPacienteUrl.present
        ? assinaturaPacienteUrl.value
        : this.assinaturaPacienteUrl,
    finalizado: finalizado ?? this.finalizado,
  );
  Evolucoe copyWithCompanion(EvolucoesCompanion data) {
    return Evolucoe(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      pacienteId: data.pacienteId.present
          ? data.pacienteId.value
          : this.pacienteId,
      agendamentoId: data.agendamentoId.present
          ? data.agendamentoId.value
          : this.agendamentoId,
      evolucaoPaiId: data.evolucaoPaiId.present
          ? data.evolucaoPaiId.value
          : this.evolucaoPaiId,
      dataAtendimento: data.dataAtendimento.present
          ? data.dataAtendimento.value
          : this.dataAtendimento,
      descricaoClinica: data.descricaoClinica.present
          ? data.descricaoClinica.value
          : this.descricaoClinica,
      sinaisVitaisJson: data.sinaisVitaisJson.present
          ? data.sinaisVitaisJson.value
          : this.sinaisVitaisJson,
      assinaturaPacienteUrl: data.assinaturaPacienteUrl.present
          ? data.assinaturaPacienteUrl.value
          : this.assinaturaPacienteUrl,
      finalizado: data.finalizado.present
          ? data.finalizado.value
          : this.finalizado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Evolucoe(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('evolucaoPaiId: $evolucaoPaiId, ')
          ..write('dataAtendimento: $dataAtendimento, ')
          ..write('descricaoClinica: $descricaoClinica, ')
          ..write('sinaisVitaisJson: $sinaisVitaisJson, ')
          ..write('assinaturaPacienteUrl: $assinaturaPacienteUrl, ')
          ..write('finalizado: $finalizado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    agendamentoId,
    evolucaoPaiId,
    dataAtendimento,
    descricaoClinica,
    sinaisVitaisJson,
    assinaturaPacienteUrl,
    finalizado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Evolucoe &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.pacienteId == this.pacienteId &&
          other.agendamentoId == this.agendamentoId &&
          other.evolucaoPaiId == this.evolucaoPaiId &&
          other.dataAtendimento == this.dataAtendimento &&
          other.descricaoClinica == this.descricaoClinica &&
          other.sinaisVitaisJson == this.sinaisVitaisJson &&
          other.assinaturaPacienteUrl == this.assinaturaPacienteUrl &&
          other.finalizado == this.finalizado);
}

class EvolucoesCompanion extends UpdateCompanion<Evolucoe> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> pacienteId;
  final Value<String?> agendamentoId;
  final Value<String?> evolucaoPaiId;
  final Value<DateTime> dataAtendimento;
  final Value<String> descricaoClinica;
  final Value<String> sinaisVitaisJson;
  final Value<String?> assinaturaPacienteUrl;
  final Value<bool> finalizado;
  final Value<int> rowid;
  const EvolucoesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.pacienteId = const Value.absent(),
    this.agendamentoId = const Value.absent(),
    this.evolucaoPaiId = const Value.absent(),
    this.dataAtendimento = const Value.absent(),
    this.descricaoClinica = const Value.absent(),
    this.sinaisVitaisJson = const Value.absent(),
    this.assinaturaPacienteUrl = const Value.absent(),
    this.finalizado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EvolucoesCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String pacienteId,
    this.agendamentoId = const Value.absent(),
    this.evolucaoPaiId = const Value.absent(),
    this.dataAtendimento = const Value.absent(),
    required String descricaoClinica,
    this.sinaisVitaisJson = const Value.absent(),
    this.assinaturaPacienteUrl = const Value.absent(),
    this.finalizado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       pacienteId = Value(pacienteId),
       descricaoClinica = Value(descricaoClinica);
  static Insertable<Evolucoe> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? pacienteId,
    Expression<String>? agendamentoId,
    Expression<String>? evolucaoPaiId,
    Expression<DateTime>? dataAtendimento,
    Expression<String>? descricaoClinica,
    Expression<String>? sinaisVitaisJson,
    Expression<String>? assinaturaPacienteUrl,
    Expression<bool>? finalizado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (pacienteId != null) 'paciente_id': pacienteId,
      if (agendamentoId != null) 'agendamento_id': agendamentoId,
      if (evolucaoPaiId != null) 'evolucao_pai_id': evolucaoPaiId,
      if (dataAtendimento != null) 'data_atendimento': dataAtendimento,
      if (descricaoClinica != null) 'descricao_clinica': descricaoClinica,
      if (sinaisVitaisJson != null) 'sinais_vitais_json': sinaisVitaisJson,
      if (assinaturaPacienteUrl != null)
        'assinatura_paciente_url': assinaturaPacienteUrl,
      if (finalizado != null) 'finalizado': finalizado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EvolucoesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? pacienteId,
    Value<String?>? agendamentoId,
    Value<String?>? evolucaoPaiId,
    Value<DateTime>? dataAtendimento,
    Value<String>? descricaoClinica,
    Value<String>? sinaisVitaisJson,
    Value<String?>? assinaturaPacienteUrl,
    Value<bool>? finalizado,
    Value<int>? rowid,
  }) {
    return EvolucoesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      pacienteId: pacienteId ?? this.pacienteId,
      agendamentoId: agendamentoId ?? this.agendamentoId,
      evolucaoPaiId: evolucaoPaiId ?? this.evolucaoPaiId,
      dataAtendimento: dataAtendimento ?? this.dataAtendimento,
      descricaoClinica: descricaoClinica ?? this.descricaoClinica,
      sinaisVitaisJson: sinaisVitaisJson ?? this.sinaisVitaisJson,
      assinaturaPacienteUrl:
          assinaturaPacienteUrl ?? this.assinaturaPacienteUrl,
      finalizado: finalizado ?? this.finalizado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (pacienteId.present) {
      map['paciente_id'] = Variable<String>(pacienteId.value);
    }
    if (agendamentoId.present) {
      map['agendamento_id'] = Variable<String>(agendamentoId.value);
    }
    if (evolucaoPaiId.present) {
      map['evolucao_pai_id'] = Variable<String>(evolucaoPaiId.value);
    }
    if (dataAtendimento.present) {
      map['data_atendimento'] = Variable<DateTime>(dataAtendimento.value);
    }
    if (descricaoClinica.present) {
      map['descricao_clinica'] = Variable<String>(descricaoClinica.value);
    }
    if (sinaisVitaisJson.present) {
      map['sinais_vitais_json'] = Variable<String>(sinaisVitaisJson.value);
    }
    if (assinaturaPacienteUrl.present) {
      map['assinatura_paciente_url'] = Variable<String>(
        assinaturaPacienteUrl.value,
      );
    }
    if (finalizado.present) {
      map['finalizado'] = Variable<bool>(finalizado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvolucoesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('evolucaoPaiId: $evolucaoPaiId, ')
          ..write('dataAtendimento: $dataAtendimento, ')
          ..write('descricaoClinica: $descricaoClinica, ')
          ..write('sinaisVitaisJson: $sinaisVitaisJson, ')
          ..write('assinaturaPacienteUrl: $assinaturaPacienteUrl, ')
          ..write('finalizado: $finalizado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnexosClinicosTable extends AnexosClinicos
    with TableInfo<$AnexosClinicosTable, AnexosClinico> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnexosClinicosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _evolucaoIdMeta = const VerificationMeta(
    'evolucaoId',
  );
  @override
  late final GeneratedColumn<String> evolucaoId = GeneratedColumn<String>(
    'evolucao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES evolucoes (id)',
    ),
  );
  static const VerificationMeta _arquivoUrlMeta = const VerificationMeta(
    'arquivoUrl',
  );
  @override
  late final GeneratedColumn<String> arquivoUrl = GeneratedColumn<String>(
    'arquivo_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoArquivoMeta = const VerificationMeta(
    'tipoArquivo',
  );
  @override
  late final GeneratedColumn<String> tipoArquivo = GeneratedColumn<String>(
    'tipo_arquivo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    evolucaoId,
    arquivoUrl,
    tipoArquivo,
    descricao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anexos_clinicos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnexosClinico> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('evolucao_id')) {
      context.handle(
        _evolucaoIdMeta,
        evolucaoId.isAcceptableOrUnknown(data['evolucao_id']!, _evolucaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_evolucaoIdMeta);
    }
    if (data.containsKey('arquivo_url')) {
      context.handle(
        _arquivoUrlMeta,
        arquivoUrl.isAcceptableOrUnknown(data['arquivo_url']!, _arquivoUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_arquivoUrlMeta);
    }
    if (data.containsKey('tipo_arquivo')) {
      context.handle(
        _tipoArquivoMeta,
        tipoArquivo.isAcceptableOrUnknown(
          data['tipo_arquivo']!,
          _tipoArquivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoArquivoMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnexosClinico map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnexosClinico(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      evolucaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evolucao_id'],
      )!,
      arquivoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arquivo_url'],
      )!,
      tipoArquivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_arquivo'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      ),
    );
  }

  @override
  $AnexosClinicosTable createAlias(String alias) {
    return $AnexosClinicosTable(attachedDatabase, alias);
  }
}

class AnexosClinico extends DataClass implements Insertable<AnexosClinico> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String evolucaoId;
  final String arquivoUrl;
  final String tipoArquivo;
  final String? descricao;
  const AnexosClinico({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.evolucaoId,
    required this.arquivoUrl,
    required this.tipoArquivo,
    this.descricao,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['evolucao_id'] = Variable<String>(evolucaoId);
    map['arquivo_url'] = Variable<String>(arquivoUrl);
    map['tipo_arquivo'] = Variable<String>(tipoArquivo);
    if (!nullToAbsent || descricao != null) {
      map['descricao'] = Variable<String>(descricao);
    }
    return map;
  }

  AnexosClinicosCompanion toCompanion(bool nullToAbsent) {
    return AnexosClinicosCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      evolucaoId: Value(evolucaoId),
      arquivoUrl: Value(arquivoUrl),
      tipoArquivo: Value(tipoArquivo),
      descricao: descricao == null && nullToAbsent
          ? const Value.absent()
          : Value(descricao),
    );
  }

  factory AnexosClinico.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnexosClinico(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      evolucaoId: serializer.fromJson<String>(json['evolucaoId']),
      arquivoUrl: serializer.fromJson<String>(json['arquivoUrl']),
      tipoArquivo: serializer.fromJson<String>(json['tipoArquivo']),
      descricao: serializer.fromJson<String?>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'evolucaoId': serializer.toJson<String>(evolucaoId),
      'arquivoUrl': serializer.toJson<String>(arquivoUrl),
      'tipoArquivo': serializer.toJson<String>(tipoArquivo),
      'descricao': serializer.toJson<String?>(descricao),
    };
  }

  AnexosClinico copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? evolucaoId,
    String? arquivoUrl,
    String? tipoArquivo,
    Value<String?> descricao = const Value.absent(),
  }) => AnexosClinico(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    evolucaoId: evolucaoId ?? this.evolucaoId,
    arquivoUrl: arquivoUrl ?? this.arquivoUrl,
    tipoArquivo: tipoArquivo ?? this.tipoArquivo,
    descricao: descricao.present ? descricao.value : this.descricao,
  );
  AnexosClinico copyWithCompanion(AnexosClinicosCompanion data) {
    return AnexosClinico(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      evolucaoId: data.evolucaoId.present
          ? data.evolucaoId.value
          : this.evolucaoId,
      arquivoUrl: data.arquivoUrl.present
          ? data.arquivoUrl.value
          : this.arquivoUrl,
      tipoArquivo: data.tipoArquivo.present
          ? data.tipoArquivo.value
          : this.tipoArquivo,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnexosClinico(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('evolucaoId: $evolucaoId, ')
          ..write('arquivoUrl: $arquivoUrl, ')
          ..write('tipoArquivo: $tipoArquivo, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    evolucaoId,
    arquivoUrl,
    tipoArquivo,
    descricao,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnexosClinico &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.evolucaoId == this.evolucaoId &&
          other.arquivoUrl == this.arquivoUrl &&
          other.tipoArquivo == this.tipoArquivo &&
          other.descricao == this.descricao);
}

class AnexosClinicosCompanion extends UpdateCompanion<AnexosClinico> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> evolucaoId;
  final Value<String> arquivoUrl;
  final Value<String> tipoArquivo;
  final Value<String?> descricao;
  final Value<int> rowid;
  const AnexosClinicosCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.evolucaoId = const Value.absent(),
    this.arquivoUrl = const Value.absent(),
    this.tipoArquivo = const Value.absent(),
    this.descricao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnexosClinicosCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String evolucaoId,
    required String arquivoUrl,
    required String tipoArquivo,
    this.descricao = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       evolucaoId = Value(evolucaoId),
       arquivoUrl = Value(arquivoUrl),
       tipoArquivo = Value(tipoArquivo);
  static Insertable<AnexosClinico> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? evolucaoId,
    Expression<String>? arquivoUrl,
    Expression<String>? tipoArquivo,
    Expression<String>? descricao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (evolucaoId != null) 'evolucao_id': evolucaoId,
      if (arquivoUrl != null) 'arquivo_url': arquivoUrl,
      if (tipoArquivo != null) 'tipo_arquivo': tipoArquivo,
      if (descricao != null) 'descricao': descricao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnexosClinicosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? evolucaoId,
    Value<String>? arquivoUrl,
    Value<String>? tipoArquivo,
    Value<String?>? descricao,
    Value<int>? rowid,
  }) {
    return AnexosClinicosCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      evolucaoId: evolucaoId ?? this.evolucaoId,
      arquivoUrl: arquivoUrl ?? this.arquivoUrl,
      tipoArquivo: tipoArquivo ?? this.tipoArquivo,
      descricao: descricao ?? this.descricao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (evolucaoId.present) {
      map['evolucao_id'] = Variable<String>(evolucaoId.value);
    }
    if (arquivoUrl.present) {
      map['arquivo_url'] = Variable<String>(arquivoUrl.value);
    }
    if (tipoArquivo.present) {
      map['tipo_arquivo'] = Variable<String>(tipoArquivo.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnexosClinicosCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('evolucaoId: $evolucaoId, ')
          ..write('arquivoUrl: $arquivoUrl, ')
          ..write('tipoArquivo: $tipoArquivo, ')
          ..write('descricao: $descricao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PagamentosTable extends Pagamentos
    with TableInfo<$PagamentosTable, Pagamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PagamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _profissionalIdMeta = const VerificationMeta(
    'profissionalId',
  );
  @override
  late final GeneratedColumn<String> profissionalId = GeneratedColumn<String>(
    'profissional_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profissionais (id)',
    ),
  );
  static const VerificationMeta _pacienteIdMeta = const VerificationMeta(
    'pacienteId',
  );
  @override
  late final GeneratedColumn<String> pacienteId = GeneratedColumn<String>(
    'paciente_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacientes (id)',
    ),
  );
  static const VerificationMeta _agendamentoIdMeta = const VerificationMeta(
    'agendamentoId',
  );
  @override
  late final GeneratedColumn<String> agendamentoId = GeneratedColumn<String>(
    'agendamento_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES agendamentos (id)',
    ),
  );
  static const VerificationMeta _pacoteIdMeta = const VerificationMeta(
    'pacoteId',
  );
  @override
  late final GeneratedColumn<String> pacoteId = GeneratedColumn<String>(
    'pacote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pacotes_financeiros (id)',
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
  static const VerificationMeta _dataVencimentoMeta = const VerificationMeta(
    'dataVencimento',
  );
  @override
  late final GeneratedColumn<DateTime> dataVencimento =
      GeneratedColumn<DateTime>(
        'data_vencimento',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dataPagamentoMeta = const VerificationMeta(
    'dataPagamento',
  );
  @override
  late final GeneratedColumn<DateTime> dataPagamento =
      GeneratedColumn<DateTime>(
        'data_pagamento',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _formaPagamentoMeta = const VerificationMeta(
    'formaPagamento',
  );
  @override
  late final GeneratedColumn<String> formaPagamento = GeneratedColumn<String>(
    'forma_pagamento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  static const VerificationMeta _reciboGeradoMeta = const VerificationMeta(
    'reciboGerado',
  );
  @override
  late final GeneratedColumn<bool> reciboGerado = GeneratedColumn<bool>(
    'recibo_gerado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("recibo_gerado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    agendamentoId,
    pacoteId,
    valor,
    dataVencimento,
    dataPagamento,
    formaPagamento,
    status,
    reciboGerado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pagamento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('profissional_id')) {
      context.handle(
        _profissionalIdMeta,
        profissionalId.isAcceptableOrUnknown(
          data['profissional_id']!,
          _profissionalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profissionalIdMeta);
    }
    if (data.containsKey('paciente_id')) {
      context.handle(
        _pacienteIdMeta,
        pacienteId.isAcceptableOrUnknown(data['paciente_id']!, _pacienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pacienteIdMeta);
    }
    if (data.containsKey('agendamento_id')) {
      context.handle(
        _agendamentoIdMeta,
        agendamentoId.isAcceptableOrUnknown(
          data['agendamento_id']!,
          _agendamentoIdMeta,
        ),
      );
    }
    if (data.containsKey('pacote_id')) {
      context.handle(
        _pacoteIdMeta,
        pacoteId.isAcceptableOrUnknown(data['pacote_id']!, _pacoteIdMeta),
      );
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('data_vencimento')) {
      context.handle(
        _dataVencimentoMeta,
        dataVencimento.isAcceptableOrUnknown(
          data['data_vencimento']!,
          _dataVencimentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataVencimentoMeta);
    }
    if (data.containsKey('data_pagamento')) {
      context.handle(
        _dataPagamentoMeta,
        dataPagamento.isAcceptableOrUnknown(
          data['data_pagamento']!,
          _dataPagamentoMeta,
        ),
      );
    }
    if (data.containsKey('forma_pagamento')) {
      context.handle(
        _formaPagamentoMeta,
        formaPagamento.isAcceptableOrUnknown(
          data['forma_pagamento']!,
          _formaPagamentoMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('recibo_gerado')) {
      context.handle(
        _reciboGeradoMeta,
        reciboGerado.isAcceptableOrUnknown(
          data['recibo_gerado']!,
          _reciboGeradoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pagamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pagamento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      profissionalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profissional_id'],
      )!,
      pacienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paciente_id'],
      )!,
      agendamentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agendamento_id'],
      ),
      pacoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pacote_id'],
      ),
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      dataVencimento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_vencimento'],
      )!,
      dataPagamento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_pagamento'],
      ),
      formaPagamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}forma_pagamento'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      reciboGerado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}recibo_gerado'],
      )!,
    );
  }

  @override
  $PagamentosTable createAlias(String alias) {
    return $PagamentosTable(attachedDatabase, alias);
  }
}

class Pagamento extends DataClass implements Insertable<Pagamento> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  final String profissionalId;
  final String pacienteId;
  final String? agendamentoId;
  final String? pacoteId;
  final double valor;
  final DateTime dataVencimento;
  final DateTime? dataPagamento;
  final String? formaPagamento;
  final String status;
  final bool reciboGerado;
  const Pagamento({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.profissionalId,
    required this.pacienteId,
    this.agendamentoId,
    this.pacoteId,
    required this.valor,
    required this.dataVencimento,
    this.dataPagamento,
    this.formaPagamento,
    required this.status,
    required this.reciboGerado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['profissional_id'] = Variable<String>(profissionalId);
    map['paciente_id'] = Variable<String>(pacienteId);
    if (!nullToAbsent || agendamentoId != null) {
      map['agendamento_id'] = Variable<String>(agendamentoId);
    }
    if (!nullToAbsent || pacoteId != null) {
      map['pacote_id'] = Variable<String>(pacoteId);
    }
    map['valor'] = Variable<double>(valor);
    map['data_vencimento'] = Variable<DateTime>(dataVencimento);
    if (!nullToAbsent || dataPagamento != null) {
      map['data_pagamento'] = Variable<DateTime>(dataPagamento);
    }
    if (!nullToAbsent || formaPagamento != null) {
      map['forma_pagamento'] = Variable<String>(formaPagamento);
    }
    map['status'] = Variable<String>(status);
    map['recibo_gerado'] = Variable<bool>(reciboGerado);
    return map;
  }

  PagamentosCompanion toCompanion(bool nullToAbsent) {
    return PagamentosCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      profissionalId: Value(profissionalId),
      pacienteId: Value(pacienteId),
      agendamentoId: agendamentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(agendamentoId),
      pacoteId: pacoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(pacoteId),
      valor: Value(valor),
      dataVencimento: Value(dataVencimento),
      dataPagamento: dataPagamento == null && nullToAbsent
          ? const Value.absent()
          : Value(dataPagamento),
      formaPagamento: formaPagamento == null && nullToAbsent
          ? const Value.absent()
          : Value(formaPagamento),
      status: Value(status),
      reciboGerado: Value(reciboGerado),
    );
  }

  factory Pagamento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pagamento(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      profissionalId: serializer.fromJson<String>(json['profissionalId']),
      pacienteId: serializer.fromJson<String>(json['pacienteId']),
      agendamentoId: serializer.fromJson<String?>(json['agendamentoId']),
      pacoteId: serializer.fromJson<String?>(json['pacoteId']),
      valor: serializer.fromJson<double>(json['valor']),
      dataVencimento: serializer.fromJson<DateTime>(json['dataVencimento']),
      dataPagamento: serializer.fromJson<DateTime?>(json['dataPagamento']),
      formaPagamento: serializer.fromJson<String?>(json['formaPagamento']),
      status: serializer.fromJson<String>(json['status']),
      reciboGerado: serializer.fromJson<bool>(json['reciboGerado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'profissionalId': serializer.toJson<String>(profissionalId),
      'pacienteId': serializer.toJson<String>(pacienteId),
      'agendamentoId': serializer.toJson<String?>(agendamentoId),
      'pacoteId': serializer.toJson<String?>(pacoteId),
      'valor': serializer.toJson<double>(valor),
      'dataVencimento': serializer.toJson<DateTime>(dataVencimento),
      'dataPagamento': serializer.toJson<DateTime?>(dataPagamento),
      'formaPagamento': serializer.toJson<String?>(formaPagamento),
      'status': serializer.toJson<String>(status),
      'reciboGerado': serializer.toJson<bool>(reciboGerado),
    };
  }

  Pagamento copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
    String? profissionalId,
    String? pacienteId,
    Value<String?> agendamentoId = const Value.absent(),
    Value<String?> pacoteId = const Value.absent(),
    double? valor,
    DateTime? dataVencimento,
    Value<DateTime?> dataPagamento = const Value.absent(),
    Value<String?> formaPagamento = const Value.absent(),
    String? status,
    bool? reciboGerado,
  }) => Pagamento(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    profissionalId: profissionalId ?? this.profissionalId,
    pacienteId: pacienteId ?? this.pacienteId,
    agendamentoId: agendamentoId.present
        ? agendamentoId.value
        : this.agendamentoId,
    pacoteId: pacoteId.present ? pacoteId.value : this.pacoteId,
    valor: valor ?? this.valor,
    dataVencimento: dataVencimento ?? this.dataVencimento,
    dataPagamento: dataPagamento.present
        ? dataPagamento.value
        : this.dataPagamento,
    formaPagamento: formaPagamento.present
        ? formaPagamento.value
        : this.formaPagamento,
    status: status ?? this.status,
    reciboGerado: reciboGerado ?? this.reciboGerado,
  );
  Pagamento copyWithCompanion(PagamentosCompanion data) {
    return Pagamento(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      profissionalId: data.profissionalId.present
          ? data.profissionalId.value
          : this.profissionalId,
      pacienteId: data.pacienteId.present
          ? data.pacienteId.value
          : this.pacienteId,
      agendamentoId: data.agendamentoId.present
          ? data.agendamentoId.value
          : this.agendamentoId,
      pacoteId: data.pacoteId.present ? data.pacoteId.value : this.pacoteId,
      valor: data.valor.present ? data.valor.value : this.valor,
      dataVencimento: data.dataVencimento.present
          ? data.dataVencimento.value
          : this.dataVencimento,
      dataPagamento: data.dataPagamento.present
          ? data.dataPagamento.value
          : this.dataPagamento,
      formaPagamento: data.formaPagamento.present
          ? data.formaPagamento.value
          : this.formaPagamento,
      status: data.status.present ? data.status.value : this.status,
      reciboGerado: data.reciboGerado.present
          ? data.reciboGerado.value
          : this.reciboGerado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pagamento(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('pacoteId: $pacoteId, ')
          ..write('valor: $valor, ')
          ..write('dataVencimento: $dataVencimento, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('formaPagamento: $formaPagamento, ')
          ..write('status: $status, ')
          ..write('reciboGerado: $reciboGerado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncStatus,
    profissionalId,
    pacienteId,
    agendamentoId,
    pacoteId,
    valor,
    dataVencimento,
    dataPagamento,
    formaPagamento,
    status,
    reciboGerado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pagamento &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.profissionalId == this.profissionalId &&
          other.pacienteId == this.pacienteId &&
          other.agendamentoId == this.agendamentoId &&
          other.pacoteId == this.pacoteId &&
          other.valor == this.valor &&
          other.dataVencimento == this.dataVencimento &&
          other.dataPagamento == this.dataPagamento &&
          other.formaPagamento == this.formaPagamento &&
          other.status == this.status &&
          other.reciboGerado == this.reciboGerado);
}

class PagamentosCompanion extends UpdateCompanion<Pagamento> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<String> profissionalId;
  final Value<String> pacienteId;
  final Value<String?> agendamentoId;
  final Value<String?> pacoteId;
  final Value<double> valor;
  final Value<DateTime> dataVencimento;
  final Value<DateTime?> dataPagamento;
  final Value<String?> formaPagamento;
  final Value<String> status;
  final Value<bool> reciboGerado;
  final Value<int> rowid;
  const PagamentosCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.profissionalId = const Value.absent(),
    this.pacienteId = const Value.absent(),
    this.agendamentoId = const Value.absent(),
    this.pacoteId = const Value.absent(),
    this.valor = const Value.absent(),
    this.dataVencimento = const Value.absent(),
    this.dataPagamento = const Value.absent(),
    this.formaPagamento = const Value.absent(),
    this.status = const Value.absent(),
    this.reciboGerado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PagamentosCompanion.insert({
    required String id,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String profissionalId,
    required String pacienteId,
    this.agendamentoId = const Value.absent(),
    this.pacoteId = const Value.absent(),
    required double valor,
    required DateTime dataVencimento,
    this.dataPagamento = const Value.absent(),
    this.formaPagamento = const Value.absent(),
    this.status = const Value.absent(),
    this.reciboGerado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profissionalId = Value(profissionalId),
       pacienteId = Value(pacienteId),
       valor = Value(valor),
       dataVencimento = Value(dataVencimento);
  static Insertable<Pagamento> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? profissionalId,
    Expression<String>? pacienteId,
    Expression<String>? agendamentoId,
    Expression<String>? pacoteId,
    Expression<double>? valor,
    Expression<DateTime>? dataVencimento,
    Expression<DateTime>? dataPagamento,
    Expression<String>? formaPagamento,
    Expression<String>? status,
    Expression<bool>? reciboGerado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (profissionalId != null) 'profissional_id': profissionalId,
      if (pacienteId != null) 'paciente_id': pacienteId,
      if (agendamentoId != null) 'agendamento_id': agendamentoId,
      if (pacoteId != null) 'pacote_id': pacoteId,
      if (valor != null) 'valor': valor,
      if (dataVencimento != null) 'data_vencimento': dataVencimento,
      if (dataPagamento != null) 'data_pagamento': dataPagamento,
      if (formaPagamento != null) 'forma_pagamento': formaPagamento,
      if (status != null) 'status': status,
      if (reciboGerado != null) 'recibo_gerado': reciboGerado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PagamentosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<String>? profissionalId,
    Value<String>? pacienteId,
    Value<String?>? agendamentoId,
    Value<String?>? pacoteId,
    Value<double>? valor,
    Value<DateTime>? dataVencimento,
    Value<DateTime?>? dataPagamento,
    Value<String?>? formaPagamento,
    Value<String>? status,
    Value<bool>? reciboGerado,
    Value<int>? rowid,
  }) {
    return PagamentosCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      profissionalId: profissionalId ?? this.profissionalId,
      pacienteId: pacienteId ?? this.pacienteId,
      agendamentoId: agendamentoId ?? this.agendamentoId,
      pacoteId: pacoteId ?? this.pacoteId,
      valor: valor ?? this.valor,
      dataVencimento: dataVencimento ?? this.dataVencimento,
      dataPagamento: dataPagamento ?? this.dataPagamento,
      formaPagamento: formaPagamento ?? this.formaPagamento,
      status: status ?? this.status,
      reciboGerado: reciboGerado ?? this.reciboGerado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (profissionalId.present) {
      map['profissional_id'] = Variable<String>(profissionalId.value);
    }
    if (pacienteId.present) {
      map['paciente_id'] = Variable<String>(pacienteId.value);
    }
    if (agendamentoId.present) {
      map['agendamento_id'] = Variable<String>(agendamentoId.value);
    }
    if (pacoteId.present) {
      map['pacote_id'] = Variable<String>(pacoteId.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (dataVencimento.present) {
      map['data_vencimento'] = Variable<DateTime>(dataVencimento.value);
    }
    if (dataPagamento.present) {
      map['data_pagamento'] = Variable<DateTime>(dataPagamento.value);
    }
    if (formaPagamento.present) {
      map['forma_pagamento'] = Variable<String>(formaPagamento.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (reciboGerado.present) {
      map['recibo_gerado'] = Variable<bool>(reciboGerado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PagamentosCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('profissionalId: $profissionalId, ')
          ..write('pacienteId: $pacienteId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('pacoteId: $pacoteId, ')
          ..write('valor: $valor, ')
          ..write('dataVencimento: $dataVencimento, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('formaPagamento: $formaPagamento, ')
          ..write('status: $status, ')
          ..write('reciboGerado: $reciboGerado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfissionaisTable profissionais = $ProfissionaisTable(this);
  late final $PacientesTable pacientes = $PacientesTable(this);
  late final $PacotesFinanceirosTable pacotesFinanceiros =
      $PacotesFinanceirosTable(this);
  late final $AgendamentosTable agendamentos = $AgendamentosTable(this);
  late final $AnamnesesTable anamneses = $AnamnesesTable(this);
  late final $EvolucoesTable evolucoes = $EvolucoesTable(this);
  late final $AnexosClinicosTable anexosClinicos = $AnexosClinicosTable(this);
  late final $PagamentosTable pagamentos = $PagamentosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profissionais,
    pacientes,
    pacotesFinanceiros,
    agendamentos,
    anamneses,
    evolucoes,
    anexosClinicos,
    pagamentos,
  ];
}

typedef $$ProfissionaisTableCreateCompanionBuilder =
    ProfissionaisCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String nomeCompleto,
      required String email,
      required String especialidade,
      Value<String?> conselhoTipo,
      Value<String?> conselhoNumero,
      Value<String?> assinaturaUrl,
      Value<String?> logoUrl,
      Value<String?> cpf,
      Value<String?> enderecoCompleto,
      Value<int> rowid,
    });
typedef $$ProfissionaisTableUpdateCompanionBuilder =
    ProfissionaisCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> nomeCompleto,
      Value<String> email,
      Value<String> especialidade,
      Value<String?> conselhoTipo,
      Value<String?> conselhoNumero,
      Value<String?> assinaturaUrl,
      Value<String?> logoUrl,
      Value<String?> cpf,
      Value<String?> enderecoCompleto,
      Value<int> rowid,
    });

final class $$ProfissionaisTableReferences
    extends BaseReferences<_$AppDatabase, $ProfissionaisTable, Profissionai> {
  $$ProfissionaisTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PacientesTable, List<Paciente>>
  _pacientesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pacientes,
    aliasName: 'profissionais__id__pacientes__profissional_id',
  );

  $$PacientesTableProcessedTableManager get pacientesRefs {
    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pacientesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PacotesFinanceirosTable, List<PacotesFinanceiro>>
  _pacotesFinanceirosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pacotesFinanceiros,
        aliasName: 'profissionais__id__pacotes_financeiros__profissional_id',
      );

  $$PacotesFinanceirosTableProcessedTableManager get pacotesFinanceirosRefs {
    final manager = $$PacotesFinanceirosTableTableManager(
      $_db,
      $_db.pacotesFinanceiros,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pacotesFinanceirosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AgendamentosTable, List<Agendamento>>
  _agendamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.agendamentos,
    aliasName: 'profissionais__id__agendamentos__profissional_id',
  );

  $$AgendamentosTableProcessedTableManager get agendamentosRefs {
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_agendamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AnamnesesTable, List<Anamnese>>
  _anamnesesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anamneses,
    aliasName: 'profissionais__id__anamneses__profissional_id',
  );

  $$AnamnesesTableProcessedTableManager get anamnesesRefs {
    final manager = $$AnamnesesTableTableManager(
      $_db,
      $_db.anamneses,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_anamnesesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EvolucoesTable, List<Evolucoe>>
  _evolucoesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.evolucoes,
    aliasName: 'profissionais__id__evolucoes__profissional_id',
  );

  $$EvolucoesTableProcessedTableManager get evolucoesRefs {
    final manager = $$EvolucoesTableTableManager(
      $_db,
      $_db.evolucoes,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_evolucoesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AnexosClinicosTable, List<AnexosClinico>>
  _anexosClinicosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anexosClinicos,
    aliasName: 'profissionais__id__anexos_clinicos__profissional_id',
  );

  $$AnexosClinicosTableProcessedTableManager get anexosClinicosRefs {
    final manager = $$AnexosClinicosTableTableManager(
      $_db,
      $_db.anexosClinicos,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_anexosClinicosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>>
  _pagamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagamentos,
    aliasName: 'profissionais__id__pagamentos__profissional_id',
  );

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.profissionalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProfissionaisTableFilterComposer
    extends Composer<_$AppDatabase, $ProfissionaisTable> {
  $$ProfissionaisTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get especialidade => $composableBuilder(
    column: $table.especialidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conselhoTipo => $composableBuilder(
    column: $table.conselhoTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conselhoNumero => $composableBuilder(
    column: $table.conselhoNumero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assinaturaUrl => $composableBuilder(
    column: $table.assinaturaUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pacientesRefs(
    Expression<bool> Function($$PacientesTableFilterComposer f) f,
  ) {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pacotesFinanceirosRefs(
    Expression<bool> Function($$PacotesFinanceirosTableFilterComposer f) f,
  ) {
    final $$PacotesFinanceirosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableFilterComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> agendamentosRefs(
    Expression<bool> Function($$AgendamentosTableFilterComposer f) f,
  ) {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> anamnesesRefs(
    Expression<bool> Function($$AnamnesesTableFilterComposer f) f,
  ) {
    final $$AnamnesesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anamneses,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnamnesesTableFilterComposer(
            $db: $db,
            $table: $db.anamneses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> evolucoesRefs(
    Expression<bool> Function($$EvolucoesTableFilterComposer f) f,
  ) {
    final $$EvolucoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableFilterComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> anexosClinicosRefs(
    Expression<bool> Function($$AnexosClinicosTableFilterComposer f) f,
  ) {
    final $$AnexosClinicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anexosClinicos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnexosClinicosTableFilterComposer(
            $db: $db,
            $table: $db.anexosClinicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(
    Expression<bool> Function($$PagamentosTableFilterComposer f) f,
  ) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfissionaisTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfissionaisTable> {
  $$ProfissionaisTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get especialidade => $composableBuilder(
    column: $table.especialidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conselhoTipo => $composableBuilder(
    column: $table.conselhoTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conselhoNumero => $composableBuilder(
    column: $table.conselhoNumero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assinaturaUrl => $composableBuilder(
    column: $table.assinaturaUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfissionaisTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfissionaisTable> {
  $$ProfissionaisTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get especialidade => $composableBuilder(
    column: $table.especialidade,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conselhoTipo => $composableBuilder(
    column: $table.conselhoTipo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conselhoNumero => $composableBuilder(
    column: $table.conselhoNumero,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assinaturaUrl => $composableBuilder(
    column: $table.assinaturaUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoUrl =>
      $composableBuilder(column: $table.logoUrl, builder: (column) => column);

  GeneratedColumn<String> get cpf =>
      $composableBuilder(column: $table.cpf, builder: (column) => column);

  GeneratedColumn<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => column,
  );

  Expression<T> pacientesRefs<T extends Object>(
    Expression<T> Function($$PacientesTableAnnotationComposer a) f,
  ) {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pacotesFinanceirosRefs<T extends Object>(
    Expression<T> Function($$PacotesFinanceirosTableAnnotationComposer a) f,
  ) {
    final $$PacotesFinanceirosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pacotesFinanceiros,
          getReferencedColumn: (t) => t.profissionalId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PacotesFinanceirosTableAnnotationComposer(
                $db: $db,
                $table: $db.pacotesFinanceiros,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> agendamentosRefs<T extends Object>(
    Expression<T> Function($$AgendamentosTableAnnotationComposer a) f,
  ) {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> anamnesesRefs<T extends Object>(
    Expression<T> Function($$AnamnesesTableAnnotationComposer a) f,
  ) {
    final $$AnamnesesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anamneses,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnamnesesTableAnnotationComposer(
            $db: $db,
            $table: $db.anamneses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> evolucoesRefs<T extends Object>(
    Expression<T> Function($$EvolucoesTableAnnotationComposer a) f,
  ) {
    final $$EvolucoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableAnnotationComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> anexosClinicosRefs<T extends Object>(
    Expression<T> Function($$AnexosClinicosTableAnnotationComposer a) f,
  ) {
    final $$AnexosClinicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anexosClinicos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnexosClinicosTableAnnotationComposer(
            $db: $db,
            $table: $db.anexosClinicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(
    Expression<T> Function($$PagamentosTableAnnotationComposer a) f,
  ) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.profissionalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfissionaisTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfissionaisTable,
          Profissionai,
          $$ProfissionaisTableFilterComposer,
          $$ProfissionaisTableOrderingComposer,
          $$ProfissionaisTableAnnotationComposer,
          $$ProfissionaisTableCreateCompanionBuilder,
          $$ProfissionaisTableUpdateCompanionBuilder,
          (Profissionai, $$ProfissionaisTableReferences),
          Profissionai,
          PrefetchHooks Function({
            bool pacientesRefs,
            bool pacotesFinanceirosRefs,
            bool agendamentosRefs,
            bool anamnesesRefs,
            bool evolucoesRefs,
            bool anexosClinicosRefs,
            bool pagamentosRefs,
          })
        > {
  $$ProfissionaisTableTableManager(_$AppDatabase db, $ProfissionaisTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfissionaisTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfissionaisTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfissionaisTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> nomeCompleto = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> especialidade = const Value.absent(),
                Value<String?> conselhoTipo = const Value.absent(),
                Value<String?> conselhoNumero = const Value.absent(),
                Value<String?> assinaturaUrl = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<String?> cpf = const Value.absent(),
                Value<String?> enderecoCompleto = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfissionaisCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nomeCompleto: nomeCompleto,
                email: email,
                especialidade: especialidade,
                conselhoTipo: conselhoTipo,
                conselhoNumero: conselhoNumero,
                assinaturaUrl: assinaturaUrl,
                logoUrl: logoUrl,
                cpf: cpf,
                enderecoCompleto: enderecoCompleto,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String nomeCompleto,
                required String email,
                required String especialidade,
                Value<String?> conselhoTipo = const Value.absent(),
                Value<String?> conselhoNumero = const Value.absent(),
                Value<String?> assinaturaUrl = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<String?> cpf = const Value.absent(),
                Value<String?> enderecoCompleto = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfissionaisCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nomeCompleto: nomeCompleto,
                email: email,
                especialidade: especialidade,
                conselhoTipo: conselhoTipo,
                conselhoNumero: conselhoNumero,
                assinaturaUrl: assinaturaUrl,
                logoUrl: logoUrl,
                cpf: cpf,
                enderecoCompleto: enderecoCompleto,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProfissionaisTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                pacientesRefs = false,
                pacotesFinanceirosRefs = false,
                agendamentosRefs = false,
                anamnesesRefs = false,
                evolucoesRefs = false,
                anexosClinicosRefs = false,
                pagamentosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pacientesRefs) db.pacientes,
                    if (pacotesFinanceirosRefs) db.pacotesFinanceiros,
                    if (agendamentosRefs) db.agendamentos,
                    if (anamnesesRefs) db.anamneses,
                    if (evolucoesRefs) db.evolucoes,
                    if (anexosClinicosRefs) db.anexosClinicos,
                    if (pagamentosRefs) db.pagamentos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pacientesRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          Paciente
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._pacientesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).pacientesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pacotesFinanceirosRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          PacotesFinanceiro
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._pacotesFinanceirosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).pacotesFinanceirosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (agendamentosRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          Agendamento
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._agendamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).agendamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (anamnesesRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          Anamnese
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._anamnesesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).anamnesesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (evolucoesRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          Evolucoe
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._evolucoesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).evolucoesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (anexosClinicosRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          AnexosClinico
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._anexosClinicosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).anexosClinicosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagamentosRefs)
                        await $_getPrefetchedData<
                          Profissionai,
                          $ProfissionaisTable,
                          Pagamento
                        >(
                          currentTable: table,
                          referencedTable: $$ProfissionaisTableReferences
                              ._pagamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfissionaisTableReferences(
                                db,
                                table,
                                p0,
                              ).pagamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profissionalId == item.id,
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

typedef $$ProfissionaisTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfissionaisTable,
      Profissionai,
      $$ProfissionaisTableFilterComposer,
      $$ProfissionaisTableOrderingComposer,
      $$ProfissionaisTableAnnotationComposer,
      $$ProfissionaisTableCreateCompanionBuilder,
      $$ProfissionaisTableUpdateCompanionBuilder,
      (Profissionai, $$ProfissionaisTableReferences),
      Profissionai,
      PrefetchHooks Function({
        bool pacientesRefs,
        bool pacotesFinanceirosRefs,
        bool agendamentosRefs,
        bool anamnesesRefs,
        bool evolucoesRefs,
        bool anexosClinicosRefs,
        bool pagamentosRefs,
      })
    >;
typedef $$PacientesTableCreateCompanionBuilder =
    PacientesCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String nomeCompleto,
      Value<String?> cpf,
      Value<DateTime?> dataNascimento,
      Value<String?> telefone,
      Value<String?> responsavelNome,
      Value<String?> responsavelTelefone,
      required String enderecoCompleto,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> tipoAtendimento,
      Value<String?> convenioNome,
      Value<double> valorPadraoSessao,
      Value<String> status,
      Value<int> rowid,
    });
typedef $$PacientesTableUpdateCompanionBuilder =
    PacientesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> nomeCompleto,
      Value<String?> cpf,
      Value<DateTime?> dataNascimento,
      Value<String?> telefone,
      Value<String?> responsavelNome,
      Value<String?> responsavelTelefone,
      Value<String> enderecoCompleto,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> tipoAtendimento,
      Value<String?> convenioNome,
      Value<double> valorPadraoSessao,
      Value<String> status,
      Value<int> rowid,
    });

final class $$PacientesTableReferences
    extends BaseReferences<_$AppDatabase, $PacientesTable, Paciente> {
  $$PacientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('pacientes__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PacotesFinanceirosTable, List<PacotesFinanceiro>>
  _pacotesFinanceirosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pacotesFinanceiros,
        aliasName: 'pacientes__id__pacotes_financeiros__paciente_id',
      );

  $$PacotesFinanceirosTableProcessedTableManager get pacotesFinanceirosRefs {
    final manager = $$PacotesFinanceirosTableTableManager(
      $_db,
      $_db.pacotesFinanceiros,
    ).filter((f) => f.pacienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pacotesFinanceirosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AgendamentosTable, List<Agendamento>>
  _agendamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.agendamentos,
    aliasName: 'pacientes__id__agendamentos__paciente_id',
  );

  $$AgendamentosTableProcessedTableManager get agendamentosRefs {
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.pacienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_agendamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AnamnesesTable, List<Anamnese>>
  _anamnesesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anamneses,
    aliasName: 'pacientes__id__anamneses__paciente_id',
  );

  $$AnamnesesTableProcessedTableManager get anamnesesRefs {
    final manager = $$AnamnesesTableTableManager(
      $_db,
      $_db.anamneses,
    ).filter((f) => f.pacienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_anamnesesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EvolucoesTable, List<Evolucoe>>
  _evolucoesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.evolucoes,
    aliasName: 'pacientes__id__evolucoes__paciente_id',
  );

  $$EvolucoesTableProcessedTableManager get evolucoesRefs {
    final manager = $$EvolucoesTableTableManager(
      $_db,
      $_db.evolucoes,
    ).filter((f) => f.pacienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_evolucoesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>>
  _pagamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagamentos,
    aliasName: 'pacientes__id__pagamentos__paciente_id',
  );

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.pacienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PacientesTableFilterComposer
    extends Composer<_$AppDatabase, $PacientesTable> {
  $$PacientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responsavelNome => $composableBuilder(
    column: $table.responsavelNome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responsavelTelefone => $composableBuilder(
    column: $table.responsavelTelefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoAtendimento => $composableBuilder(
    column: $table.tipoAtendimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get convenioNome => $composableBuilder(
    column: $table.convenioNome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorPadraoSessao => $composableBuilder(
    column: $table.valorPadraoSessao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pacotesFinanceirosRefs(
    Expression<bool> Function($$PacotesFinanceirosTableFilterComposer f) f,
  ) {
    final $$PacotesFinanceirosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableFilterComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> agendamentosRefs(
    Expression<bool> Function($$AgendamentosTableFilterComposer f) f,
  ) {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> anamnesesRefs(
    Expression<bool> Function($$AnamnesesTableFilterComposer f) f,
  ) {
    final $$AnamnesesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anamneses,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnamnesesTableFilterComposer(
            $db: $db,
            $table: $db.anamneses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> evolucoesRefs(
    Expression<bool> Function($$EvolucoesTableFilterComposer f) f,
  ) {
    final $$EvolucoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableFilterComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(
    Expression<bool> Function($$PagamentosTableFilterComposer f) f,
  ) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PacientesTableOrderingComposer
    extends Composer<_$AppDatabase, $PacientesTable> {
  $$PacientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responsavelNome => $composableBuilder(
    column: $table.responsavelNome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responsavelTelefone => $composableBuilder(
    column: $table.responsavelTelefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoAtendimento => $composableBuilder(
    column: $table.tipoAtendimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get convenioNome => $composableBuilder(
    column: $table.convenioNome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorPadraoSessao => $composableBuilder(
    column: $table.valorPadraoSessao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PacientesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PacientesTable> {
  $$PacientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nomeCompleto => $composableBuilder(
    column: $table.nomeCompleto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cpf =>
      $composableBuilder(column: $table.cpf, builder: (column) => column);

  GeneratedColumn<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get responsavelNome => $composableBuilder(
    column: $table.responsavelNome,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responsavelTelefone => $composableBuilder(
    column: $table.responsavelTelefone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get enderecoCompleto => $composableBuilder(
    column: $table.enderecoCompleto,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get tipoAtendimento => $composableBuilder(
    column: $table.tipoAtendimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get convenioNome => $composableBuilder(
    column: $table.convenioNome,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorPadraoSessao => $composableBuilder(
    column: $table.valorPadraoSessao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pacotesFinanceirosRefs<T extends Object>(
    Expression<T> Function($$PacotesFinanceirosTableAnnotationComposer a) f,
  ) {
    final $$PacotesFinanceirosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pacotesFinanceiros,
          getReferencedColumn: (t) => t.pacienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PacotesFinanceirosTableAnnotationComposer(
                $db: $db,
                $table: $db.pacotesFinanceiros,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> agendamentosRefs<T extends Object>(
    Expression<T> Function($$AgendamentosTableAnnotationComposer a) f,
  ) {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> anamnesesRefs<T extends Object>(
    Expression<T> Function($$AnamnesesTableAnnotationComposer a) f,
  ) {
    final $$AnamnesesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anamneses,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnamnesesTableAnnotationComposer(
            $db: $db,
            $table: $db.anamneses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> evolucoesRefs<T extends Object>(
    Expression<T> Function($$EvolucoesTableAnnotationComposer a) f,
  ) {
    final $$EvolucoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableAnnotationComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(
    Expression<T> Function($$PagamentosTableAnnotationComposer a) f,
  ) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.pacienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PacientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PacientesTable,
          Paciente,
          $$PacientesTableFilterComposer,
          $$PacientesTableOrderingComposer,
          $$PacientesTableAnnotationComposer,
          $$PacientesTableCreateCompanionBuilder,
          $$PacientesTableUpdateCompanionBuilder,
          (Paciente, $$PacientesTableReferences),
          Paciente,
          PrefetchHooks Function({
            bool profissionalId,
            bool pacotesFinanceirosRefs,
            bool agendamentosRefs,
            bool anamnesesRefs,
            bool evolucoesRefs,
            bool pagamentosRefs,
          })
        > {
  $$PacientesTableTableManager(_$AppDatabase db, $PacientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PacientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PacientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PacientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> nomeCompleto = const Value.absent(),
                Value<String?> cpf = const Value.absent(),
                Value<DateTime?> dataNascimento = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> responsavelNome = const Value.absent(),
                Value<String?> responsavelTelefone = const Value.absent(),
                Value<String> enderecoCompleto = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> tipoAtendimento = const Value.absent(),
                Value<String?> convenioNome = const Value.absent(),
                Value<double> valorPadraoSessao = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PacientesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                nomeCompleto: nomeCompleto,
                cpf: cpf,
                dataNascimento: dataNascimento,
                telefone: telefone,
                responsavelNome: responsavelNome,
                responsavelTelefone: responsavelTelefone,
                enderecoCompleto: enderecoCompleto,
                latitude: latitude,
                longitude: longitude,
                tipoAtendimento: tipoAtendimento,
                convenioNome: convenioNome,
                valorPadraoSessao: valorPadraoSessao,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String nomeCompleto,
                Value<String?> cpf = const Value.absent(),
                Value<DateTime?> dataNascimento = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> responsavelNome = const Value.absent(),
                Value<String?> responsavelTelefone = const Value.absent(),
                required String enderecoCompleto,
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> tipoAtendimento = const Value.absent(),
                Value<String?> convenioNome = const Value.absent(),
                Value<double> valorPadraoSessao = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PacientesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                nomeCompleto: nomeCompleto,
                cpf: cpf,
                dataNascimento: dataNascimento,
                telefone: telefone,
                responsavelNome: responsavelNome,
                responsavelTelefone: responsavelTelefone,
                enderecoCompleto: enderecoCompleto,
                latitude: latitude,
                longitude: longitude,
                tipoAtendimento: tipoAtendimento,
                convenioNome: convenioNome,
                valorPadraoSessao: valorPadraoSessao,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PacientesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profissionalId = false,
                pacotesFinanceirosRefs = false,
                agendamentosRefs = false,
                anamnesesRefs = false,
                evolucoesRefs = false,
                pagamentosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pacotesFinanceirosRefs) db.pacotesFinanceiros,
                    if (agendamentosRefs) db.agendamentos,
                    if (anamnesesRefs) db.anamneses,
                    if (evolucoesRefs) db.evolucoes,
                    if (pagamentosRefs) db.pagamentos,
                  ],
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable: $$PacientesTableReferences
                                        ._profissionalIdTable(db),
                                    referencedColumn: $$PacientesTableReferences
                                        ._profissionalIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pacotesFinanceirosRefs)
                        await $_getPrefetchedData<
                          Paciente,
                          $PacientesTable,
                          PacotesFinanceiro
                        >(
                          currentTable: table,
                          referencedTable: $$PacientesTableReferences
                              ._pacotesFinanceirosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacientesTableReferences(
                                db,
                                table,
                                p0,
                              ).pacotesFinanceirosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (agendamentosRefs)
                        await $_getPrefetchedData<
                          Paciente,
                          $PacientesTable,
                          Agendamento
                        >(
                          currentTable: table,
                          referencedTable: $$PacientesTableReferences
                              ._agendamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacientesTableReferences(
                                db,
                                table,
                                p0,
                              ).agendamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (anamnesesRefs)
                        await $_getPrefetchedData<
                          Paciente,
                          $PacientesTable,
                          Anamnese
                        >(
                          currentTable: table,
                          referencedTable: $$PacientesTableReferences
                              ._anamnesesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacientesTableReferences(
                                db,
                                table,
                                p0,
                              ).anamnesesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (evolucoesRefs)
                        await $_getPrefetchedData<
                          Paciente,
                          $PacientesTable,
                          Evolucoe
                        >(
                          currentTable: table,
                          referencedTable: $$PacientesTableReferences
                              ._evolucoesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacientesTableReferences(
                                db,
                                table,
                                p0,
                              ).evolucoesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagamentosRefs)
                        await $_getPrefetchedData<
                          Paciente,
                          $PacientesTable,
                          Pagamento
                        >(
                          currentTable: table,
                          referencedTable: $$PacientesTableReferences
                              ._pagamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacientesTableReferences(
                                db,
                                table,
                                p0,
                              ).pagamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacienteId == item.id,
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

typedef $$PacientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PacientesTable,
      Paciente,
      $$PacientesTableFilterComposer,
      $$PacientesTableOrderingComposer,
      $$PacientesTableAnnotationComposer,
      $$PacientesTableCreateCompanionBuilder,
      $$PacientesTableUpdateCompanionBuilder,
      (Paciente, $$PacientesTableReferences),
      Paciente,
      PrefetchHooks Function({
        bool profissionalId,
        bool pacotesFinanceirosRefs,
        bool agendamentosRefs,
        bool anamnesesRefs,
        bool evolucoesRefs,
        bool pagamentosRefs,
      })
    >;
typedef $$PacotesFinanceirosTableCreateCompanionBuilder =
    PacotesFinanceirosCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String pacienteId,
      required String descricao,
      required int qtdSessoesTotal,
      Value<int> qtdSessoesRealizadas,
      required double valorTotal,
      Value<String> status,
      Value<int> rowid,
    });
typedef $$PacotesFinanceirosTableUpdateCompanionBuilder =
    PacotesFinanceirosCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> pacienteId,
      Value<String> descricao,
      Value<int> qtdSessoesTotal,
      Value<int> qtdSessoesRealizadas,
      Value<double> valorTotal,
      Value<String> status,
      Value<int> rowid,
    });

final class $$PacotesFinanceirosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PacotesFinanceirosTable,
          PacotesFinanceiro
        > {
  $$PacotesFinanceirosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('pacotes_financeiros__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacientesTable _pacienteIdTable(_$AppDatabase db) => db.pacientes
      .createAlias('pacotes_financeiros__paciente_id__pacientes__id');

  $$PacientesTableProcessedTableManager get pacienteId {
    final $_column = $_itemColumn<String>('paciente_id')!;

    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AgendamentosTable, List<Agendamento>>
  _agendamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.agendamentos,
    aliasName: 'pacotes_financeiros__id__agendamentos__pacote_id',
  );

  $$AgendamentosTableProcessedTableManager get agendamentosRefs {
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.pacoteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_agendamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>>
  _pagamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagamentos,
    aliasName: 'pacotes_financeiros__id__pagamentos__pacote_id',
  );

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.pacoteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PacotesFinanceirosTableFilterComposer
    extends Composer<_$AppDatabase, $PacotesFinanceirosTable> {
  $$PacotesFinanceirosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtdSessoesTotal => $composableBuilder(
    column: $table.qtdSessoesTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtdSessoesRealizadas => $composableBuilder(
    column: $table.qtdSessoesRealizadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableFilterComposer get pacienteId {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> agendamentosRefs(
    Expression<bool> Function($$AgendamentosTableFilterComposer f) f,
  ) {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.pacoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(
    Expression<bool> Function($$PagamentosTableFilterComposer f) f,
  ) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.pacoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PacotesFinanceirosTableOrderingComposer
    extends Composer<_$AppDatabase, $PacotesFinanceirosTable> {
  $$PacotesFinanceirosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtdSessoesTotal => $composableBuilder(
    column: $table.qtdSessoesTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtdSessoesRealizadas => $composableBuilder(
    column: $table.qtdSessoesRealizadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableOrderingComposer get pacienteId {
    final $$PacientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableOrderingComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PacotesFinanceirosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PacotesFinanceirosTable> {
  $$PacotesFinanceirosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<int> get qtdSessoesTotal => $composableBuilder(
    column: $table.qtdSessoesTotal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get qtdSessoesRealizadas => $composableBuilder(
    column: $table.qtdSessoesRealizadas,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableAnnotationComposer get pacienteId {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> agendamentosRefs<T extends Object>(
    Expression<T> Function($$AgendamentosTableAnnotationComposer a) f,
  ) {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.pacoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(
    Expression<T> Function($$PagamentosTableAnnotationComposer a) f,
  ) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.pacoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PacotesFinanceirosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PacotesFinanceirosTable,
          PacotesFinanceiro,
          $$PacotesFinanceirosTableFilterComposer,
          $$PacotesFinanceirosTableOrderingComposer,
          $$PacotesFinanceirosTableAnnotationComposer,
          $$PacotesFinanceirosTableCreateCompanionBuilder,
          $$PacotesFinanceirosTableUpdateCompanionBuilder,
          (PacotesFinanceiro, $$PacotesFinanceirosTableReferences),
          PacotesFinanceiro,
          PrefetchHooks Function({
            bool profissionalId,
            bool pacienteId,
            bool agendamentosRefs,
            bool pagamentosRefs,
          })
        > {
  $$PacotesFinanceirosTableTableManager(
    _$AppDatabase db,
    $PacotesFinanceirosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PacotesFinanceirosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PacotesFinanceirosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PacotesFinanceirosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> pacienteId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<int> qtdSessoesTotal = const Value.absent(),
                Value<int> qtdSessoesRealizadas = const Value.absent(),
                Value<double> valorTotal = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PacotesFinanceirosCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                descricao: descricao,
                qtdSessoesTotal: qtdSessoesTotal,
                qtdSessoesRealizadas: qtdSessoesRealizadas,
                valorTotal: valorTotal,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String pacienteId,
                required String descricao,
                required int qtdSessoesTotal,
                Value<int> qtdSessoesRealizadas = const Value.absent(),
                required double valorTotal,
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PacotesFinanceirosCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                descricao: descricao,
                qtdSessoesTotal: qtdSessoesTotal,
                qtdSessoesRealizadas: qtdSessoesRealizadas,
                valorTotal: valorTotal,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PacotesFinanceirosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profissionalId = false,
                pacienteId = false,
                agendamentosRefs = false,
                pagamentosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (agendamentosRefs) db.agendamentos,
                    if (pagamentosRefs) db.pagamentos,
                  ],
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable:
                                        $$PacotesFinanceirosTableReferences
                                            ._profissionalIdTable(db),
                                    referencedColumn:
                                        $$PacotesFinanceirosTableReferences
                                            ._profissionalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (pacienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacienteId,
                                    referencedTable:
                                        $$PacotesFinanceirosTableReferences
                                            ._pacienteIdTable(db),
                                    referencedColumn:
                                        $$PacotesFinanceirosTableReferences
                                            ._pacienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (agendamentosRefs)
                        await $_getPrefetchedData<
                          PacotesFinanceiro,
                          $PacotesFinanceirosTable,
                          Agendamento
                        >(
                          currentTable: table,
                          referencedTable: $$PacotesFinanceirosTableReferences
                              ._agendamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacotesFinanceirosTableReferences(
                                db,
                                table,
                                p0,
                              ).agendamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacoteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagamentosRefs)
                        await $_getPrefetchedData<
                          PacotesFinanceiro,
                          $PacotesFinanceirosTable,
                          Pagamento
                        >(
                          currentTable: table,
                          referencedTable: $$PacotesFinanceirosTableReferences
                              ._pagamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PacotesFinanceirosTableReferences(
                                db,
                                table,
                                p0,
                              ).pagamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pacoteId == item.id,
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

typedef $$PacotesFinanceirosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PacotesFinanceirosTable,
      PacotesFinanceiro,
      $$PacotesFinanceirosTableFilterComposer,
      $$PacotesFinanceirosTableOrderingComposer,
      $$PacotesFinanceirosTableAnnotationComposer,
      $$PacotesFinanceirosTableCreateCompanionBuilder,
      $$PacotesFinanceirosTableUpdateCompanionBuilder,
      (PacotesFinanceiro, $$PacotesFinanceirosTableReferences),
      PacotesFinanceiro,
      PrefetchHooks Function({
        bool profissionalId,
        bool pacienteId,
        bool agendamentosRefs,
        bool pagamentosRefs,
      })
    >;
typedef $$AgendamentosTableCreateCompanionBuilder =
    AgendamentosCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String pacienteId,
      Value<String?> pacoteId,
      required DateTime dataHoraInicio,
      required DateTime dataHoraFim,
      Value<String> status,
      Value<String?> recorrenciaRegra,
      Value<int?> ordemRota,
      Value<String?> observacoesAgenda,
      Value<int> rowid,
    });
typedef $$AgendamentosTableUpdateCompanionBuilder =
    AgendamentosCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> pacienteId,
      Value<String?> pacoteId,
      Value<DateTime> dataHoraInicio,
      Value<DateTime> dataHoraFim,
      Value<String> status,
      Value<String?> recorrenciaRegra,
      Value<int?> ordemRota,
      Value<String?> observacoesAgenda,
      Value<int> rowid,
    });

final class $$AgendamentosTableReferences
    extends BaseReferences<_$AppDatabase, $AgendamentosTable, Agendamento> {
  $$AgendamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('agendamentos__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacientesTable _pacienteIdTable(_$AppDatabase db) =>
      db.pacientes.createAlias('agendamentos__paciente_id__pacientes__id');

  $$PacientesTableProcessedTableManager get pacienteId {
    final $_column = $_itemColumn<String>('paciente_id')!;

    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacotesFinanceirosTable _pacoteIdTable(_$AppDatabase db) => db
      .pacotesFinanceiros
      .createAlias('agendamentos__pacote_id__pacotes_financeiros__id');

  $$PacotesFinanceirosTableProcessedTableManager? get pacoteId {
    final $_column = $_itemColumn<String>('pacote_id');
    if ($_column == null) return null;
    final manager = $$PacotesFinanceirosTableTableManager(
      $_db,
      $_db.pacotesFinanceiros,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$EvolucoesTable, List<Evolucoe>>
  _evolucoesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.evolucoes,
    aliasName: 'agendamentos__id__evolucoes__agendamento_id',
  );

  $$EvolucoesTableProcessedTableManager get evolucoesRefs {
    final manager = $$EvolucoesTableTableManager(
      $_db,
      $_db.evolucoes,
    ).filter((f) => f.agendamentoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_evolucoesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>>
  _pagamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagamentos,
    aliasName: 'agendamentos__id__pagamentos__agendamento_id',
  );

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.agendamentoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AgendamentosTableFilterComposer
    extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataHoraInicio => $composableBuilder(
    column: $table.dataHoraInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataHoraFim => $composableBuilder(
    column: $table.dataHoraFim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recorrenciaRegra => $composableBuilder(
    column: $table.recorrenciaRegra,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordemRota => $composableBuilder(
    column: $table.ordemRota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoesAgenda => $composableBuilder(
    column: $table.observacoesAgenda,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableFilterComposer get pacienteId {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableFilterComposer get pacoteId {
    final $$PacotesFinanceirosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacoteId,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableFilterComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> evolucoesRefs(
    Expression<bool> Function($$EvolucoesTableFilterComposer f) f,
  ) {
    final $$EvolucoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableFilterComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(
    Expression<bool> Function($$PagamentosTableFilterComposer f) f,
  ) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AgendamentosTableOrderingComposer
    extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataHoraInicio => $composableBuilder(
    column: $table.dataHoraInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataHoraFim => $composableBuilder(
    column: $table.dataHoraFim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recorrenciaRegra => $composableBuilder(
    column: $table.recorrenciaRegra,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordemRota => $composableBuilder(
    column: $table.ordemRota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoesAgenda => $composableBuilder(
    column: $table.observacoesAgenda,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableOrderingComposer get pacienteId {
    final $$PacientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableOrderingComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableOrderingComposer get pacoteId {
    final $$PacotesFinanceirosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacoteId,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableOrderingComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgendamentosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataHoraInicio => $composableBuilder(
    column: $table.dataHoraInicio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataHoraFim => $composableBuilder(
    column: $table.dataHoraFim,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get recorrenciaRegra => $composableBuilder(
    column: $table.recorrenciaRegra,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ordemRota =>
      $composableBuilder(column: $table.ordemRota, builder: (column) => column);

  GeneratedColumn<String> get observacoesAgenda => $composableBuilder(
    column: $table.observacoesAgenda,
    builder: (column) => column,
  );

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableAnnotationComposer get pacienteId {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableAnnotationComposer get pacoteId {
    final $$PacotesFinanceirosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.pacoteId,
          referencedTable: $db.pacotesFinanceiros,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PacotesFinanceirosTableAnnotationComposer(
                $db: $db,
                $table: $db.pacotesFinanceiros,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> evolucoesRefs<T extends Object>(
    Expression<T> Function($$EvolucoesTableAnnotationComposer a) f,
  ) {
    final $$EvolucoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableAnnotationComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(
    Expression<T> Function($$PagamentosTableAnnotationComposer a) f,
  ) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AgendamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgendamentosTable,
          Agendamento,
          $$AgendamentosTableFilterComposer,
          $$AgendamentosTableOrderingComposer,
          $$AgendamentosTableAnnotationComposer,
          $$AgendamentosTableCreateCompanionBuilder,
          $$AgendamentosTableUpdateCompanionBuilder,
          (Agendamento, $$AgendamentosTableReferences),
          Agendamento,
          PrefetchHooks Function({
            bool profissionalId,
            bool pacienteId,
            bool pacoteId,
            bool evolucoesRefs,
            bool pagamentosRefs,
          })
        > {
  $$AgendamentosTableTableManager(_$AppDatabase db, $AgendamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgendamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgendamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgendamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> pacienteId = const Value.absent(),
                Value<String?> pacoteId = const Value.absent(),
                Value<DateTime> dataHoraInicio = const Value.absent(),
                Value<DateTime> dataHoraFim = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> recorrenciaRegra = const Value.absent(),
                Value<int?> ordemRota = const Value.absent(),
                Value<String?> observacoesAgenda = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgendamentosCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                pacoteId: pacoteId,
                dataHoraInicio: dataHoraInicio,
                dataHoraFim: dataHoraFim,
                status: status,
                recorrenciaRegra: recorrenciaRegra,
                ordemRota: ordemRota,
                observacoesAgenda: observacoesAgenda,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String pacienteId,
                Value<String?> pacoteId = const Value.absent(),
                required DateTime dataHoraInicio,
                required DateTime dataHoraFim,
                Value<String> status = const Value.absent(),
                Value<String?> recorrenciaRegra = const Value.absent(),
                Value<int?> ordemRota = const Value.absent(),
                Value<String?> observacoesAgenda = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgendamentosCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                pacoteId: pacoteId,
                dataHoraInicio: dataHoraInicio,
                dataHoraFim: dataHoraFim,
                status: status,
                recorrenciaRegra: recorrenciaRegra,
                ordemRota: ordemRota,
                observacoesAgenda: observacoesAgenda,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AgendamentosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profissionalId = false,
                pacienteId = false,
                pacoteId = false,
                evolucoesRefs = false,
                pagamentosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (evolucoesRefs) db.evolucoes,
                    if (pagamentosRefs) db.pagamentos,
                  ],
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable:
                                        $$AgendamentosTableReferences
                                            ._profissionalIdTable(db),
                                    referencedColumn:
                                        $$AgendamentosTableReferences
                                            ._profissionalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (pacienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacienteId,
                                    referencedTable:
                                        $$AgendamentosTableReferences
                                            ._pacienteIdTable(db),
                                    referencedColumn:
                                        $$AgendamentosTableReferences
                                            ._pacienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (pacoteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacoteId,
                                    referencedTable:
                                        $$AgendamentosTableReferences
                                            ._pacoteIdTable(db),
                                    referencedColumn:
                                        $$AgendamentosTableReferences
                                            ._pacoteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (evolucoesRefs)
                        await $_getPrefetchedData<
                          Agendamento,
                          $AgendamentosTable,
                          Evolucoe
                        >(
                          currentTable: table,
                          referencedTable: $$AgendamentosTableReferences
                              ._evolucoesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AgendamentosTableReferences(
                                db,
                                table,
                                p0,
                              ).evolucoesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.agendamentoId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagamentosRefs)
                        await $_getPrefetchedData<
                          Agendamento,
                          $AgendamentosTable,
                          Pagamento
                        >(
                          currentTable: table,
                          referencedTable: $$AgendamentosTableReferences
                              ._pagamentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AgendamentosTableReferences(
                                db,
                                table,
                                p0,
                              ).pagamentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.agendamentoId == item.id,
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

typedef $$AgendamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgendamentosTable,
      Agendamento,
      $$AgendamentosTableFilterComposer,
      $$AgendamentosTableOrderingComposer,
      $$AgendamentosTableAnnotationComposer,
      $$AgendamentosTableCreateCompanionBuilder,
      $$AgendamentosTableUpdateCompanionBuilder,
      (Agendamento, $$AgendamentosTableReferences),
      Agendamento,
      PrefetchHooks Function({
        bool profissionalId,
        bool pacienteId,
        bool pacoteId,
        bool evolucoesRefs,
        bool pagamentosRefs,
      })
    >;
typedef $$AnamnesesTableCreateCompanionBuilder =
    AnamnesesCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String pacienteId,
      required String queixaPrincipal,
      Value<String?> diagnosticoClinico,
      Value<String?> comorbidadesAlergias,
      Value<String> dadosEspecificosJson,
      Value<DateTime> dataAvaliacao,
      Value<int> rowid,
    });
typedef $$AnamnesesTableUpdateCompanionBuilder =
    AnamnesesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> pacienteId,
      Value<String> queixaPrincipal,
      Value<String?> diagnosticoClinico,
      Value<String?> comorbidadesAlergias,
      Value<String> dadosEspecificosJson,
      Value<DateTime> dataAvaliacao,
      Value<int> rowid,
    });

final class $$AnamnesesTableReferences
    extends BaseReferences<_$AppDatabase, $AnamnesesTable, Anamnese> {
  $$AnamnesesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('anamneses__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacientesTable _pacienteIdTable(_$AppDatabase db) =>
      db.pacientes.createAlias('anamneses__paciente_id__pacientes__id');

  $$PacientesTableProcessedTableManager get pacienteId {
    final $_column = $_itemColumn<String>('paciente_id')!;

    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnamnesesTableFilterComposer
    extends Composer<_$AppDatabase, $AnamnesesTable> {
  $$AnamnesesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diagnosticoClinico => $composableBuilder(
    column: $table.diagnosticoClinico,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comorbidadesAlergias => $composableBuilder(
    column: $table.comorbidadesAlergias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dadosEspecificosJson => $composableBuilder(
    column: $table.dadosEspecificosJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataAvaliacao => $composableBuilder(
    column: $table.dataAvaliacao,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableFilterComposer get pacienteId {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnamnesesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnamnesesTable> {
  $$AnamnesesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diagnosticoClinico => $composableBuilder(
    column: $table.diagnosticoClinico,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comorbidadesAlergias => $composableBuilder(
    column: $table.comorbidadesAlergias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dadosEspecificosJson => $composableBuilder(
    column: $table.dadosEspecificosJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataAvaliacao => $composableBuilder(
    column: $table.dataAvaliacao,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableOrderingComposer get pacienteId {
    final $$PacientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableOrderingComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnamnesesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnamnesesTable> {
  $$AnamnesesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diagnosticoClinico => $composableBuilder(
    column: $table.diagnosticoClinico,
    builder: (column) => column,
  );

  GeneratedColumn<String> get comorbidadesAlergias => $composableBuilder(
    column: $table.comorbidadesAlergias,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dadosEspecificosJson => $composableBuilder(
    column: $table.dadosEspecificosJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataAvaliacao => $composableBuilder(
    column: $table.dataAvaliacao,
    builder: (column) => column,
  );

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableAnnotationComposer get pacienteId {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnamnesesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnamnesesTable,
          Anamnese,
          $$AnamnesesTableFilterComposer,
          $$AnamnesesTableOrderingComposer,
          $$AnamnesesTableAnnotationComposer,
          $$AnamnesesTableCreateCompanionBuilder,
          $$AnamnesesTableUpdateCompanionBuilder,
          (Anamnese, $$AnamnesesTableReferences),
          Anamnese,
          PrefetchHooks Function({bool profissionalId, bool pacienteId})
        > {
  $$AnamnesesTableTableManager(_$AppDatabase db, $AnamnesesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnamnesesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnamnesesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnamnesesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> pacienteId = const Value.absent(),
                Value<String> queixaPrincipal = const Value.absent(),
                Value<String?> diagnosticoClinico = const Value.absent(),
                Value<String?> comorbidadesAlergias = const Value.absent(),
                Value<String> dadosEspecificosJson = const Value.absent(),
                Value<DateTime> dataAvaliacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnamnesesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                queixaPrincipal: queixaPrincipal,
                diagnosticoClinico: diagnosticoClinico,
                comorbidadesAlergias: comorbidadesAlergias,
                dadosEspecificosJson: dadosEspecificosJson,
                dataAvaliacao: dataAvaliacao,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String pacienteId,
                required String queixaPrincipal,
                Value<String?> diagnosticoClinico = const Value.absent(),
                Value<String?> comorbidadesAlergias = const Value.absent(),
                Value<String> dadosEspecificosJson = const Value.absent(),
                Value<DateTime> dataAvaliacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnamnesesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                queixaPrincipal: queixaPrincipal,
                diagnosticoClinico: diagnosticoClinico,
                comorbidadesAlergias: comorbidadesAlergias,
                dadosEspecificosJson: dadosEspecificosJson,
                dataAvaliacao: dataAvaliacao,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnamnesesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profissionalId = false, pacienteId = false}) {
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable: $$AnamnesesTableReferences
                                        ._profissionalIdTable(db),
                                    referencedColumn: $$AnamnesesTableReferences
                                        ._profissionalIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (pacienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacienteId,
                                    referencedTable: $$AnamnesesTableReferences
                                        ._pacienteIdTable(db),
                                    referencedColumn: $$AnamnesesTableReferences
                                        ._pacienteIdTable(db)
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

typedef $$AnamnesesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnamnesesTable,
      Anamnese,
      $$AnamnesesTableFilterComposer,
      $$AnamnesesTableOrderingComposer,
      $$AnamnesesTableAnnotationComposer,
      $$AnamnesesTableCreateCompanionBuilder,
      $$AnamnesesTableUpdateCompanionBuilder,
      (Anamnese, $$AnamnesesTableReferences),
      Anamnese,
      PrefetchHooks Function({bool profissionalId, bool pacienteId})
    >;
typedef $$EvolucoesTableCreateCompanionBuilder =
    EvolucoesCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String pacienteId,
      Value<String?> agendamentoId,
      Value<String?> evolucaoPaiId,
      Value<DateTime> dataAtendimento,
      required String descricaoClinica,
      Value<String> sinaisVitaisJson,
      Value<String?> assinaturaPacienteUrl,
      Value<bool> finalizado,
      Value<int> rowid,
    });
typedef $$EvolucoesTableUpdateCompanionBuilder =
    EvolucoesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> pacienteId,
      Value<String?> agendamentoId,
      Value<String?> evolucaoPaiId,
      Value<DateTime> dataAtendimento,
      Value<String> descricaoClinica,
      Value<String> sinaisVitaisJson,
      Value<String?> assinaturaPacienteUrl,
      Value<bool> finalizado,
      Value<int> rowid,
    });

final class $$EvolucoesTableReferences
    extends BaseReferences<_$AppDatabase, $EvolucoesTable, Evolucoe> {
  $$EvolucoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('evolucoes__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacientesTable _pacienteIdTable(_$AppDatabase db) =>
      db.pacientes.createAlias('evolucoes__paciente_id__pacientes__id');

  $$PacientesTableProcessedTableManager get pacienteId {
    final $_column = $_itemColumn<String>('paciente_id')!;

    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AgendamentosTable _agendamentoIdTable(_$AppDatabase db) => db
      .agendamentos
      .createAlias('evolucoes__agendamento_id__agendamentos__id');

  $$AgendamentosTableProcessedTableManager? get agendamentoId {
    final $_column = $_itemColumn<String>('agendamento_id');
    if ($_column == null) return null;
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_agendamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AnexosClinicosTable, List<AnexosClinico>>
  _anexosClinicosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anexosClinicos,
    aliasName: 'evolucoes__id__anexos_clinicos__evolucao_id',
  );

  $$AnexosClinicosTableProcessedTableManager get anexosClinicosRefs {
    final manager = $$AnexosClinicosTableTableManager(
      $_db,
      $_db.anexosClinicos,
    ).filter((f) => f.evolucaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_anexosClinicosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EvolucoesTableFilterComposer
    extends Composer<_$AppDatabase, $EvolucoesTable> {
  $$EvolucoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evolucaoPaiId => $composableBuilder(
    column: $table.evolucaoPaiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataAtendimento => $composableBuilder(
    column: $table.dataAtendimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricaoClinica => $composableBuilder(
    column: $table.descricaoClinica,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sinaisVitaisJson => $composableBuilder(
    column: $table.sinaisVitaisJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assinaturaPacienteUrl => $composableBuilder(
    column: $table.assinaturaPacienteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get finalizado => $composableBuilder(
    column: $table.finalizado,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableFilterComposer get pacienteId {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableFilterComposer get agendamentoId {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> anexosClinicosRefs(
    Expression<bool> Function($$AnexosClinicosTableFilterComposer f) f,
  ) {
    final $$AnexosClinicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anexosClinicos,
      getReferencedColumn: (t) => t.evolucaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnexosClinicosTableFilterComposer(
            $db: $db,
            $table: $db.anexosClinicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EvolucoesTableOrderingComposer
    extends Composer<_$AppDatabase, $EvolucoesTable> {
  $$EvolucoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evolucaoPaiId => $composableBuilder(
    column: $table.evolucaoPaiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataAtendimento => $composableBuilder(
    column: $table.dataAtendimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricaoClinica => $composableBuilder(
    column: $table.descricaoClinica,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sinaisVitaisJson => $composableBuilder(
    column: $table.sinaisVitaisJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assinaturaPacienteUrl => $composableBuilder(
    column: $table.assinaturaPacienteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get finalizado => $composableBuilder(
    column: $table.finalizado,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableOrderingComposer get pacienteId {
    final $$PacientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableOrderingComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableOrderingComposer get agendamentoId {
    final $$AgendamentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableOrderingComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolucoesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvolucoesTable> {
  $$EvolucoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evolucaoPaiId => $composableBuilder(
    column: $table.evolucaoPaiId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataAtendimento => $composableBuilder(
    column: $table.dataAtendimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricaoClinica => $composableBuilder(
    column: $table.descricaoClinica,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sinaisVitaisJson => $composableBuilder(
    column: $table.sinaisVitaisJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assinaturaPacienteUrl => $composableBuilder(
    column: $table.assinaturaPacienteUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get finalizado => $composableBuilder(
    column: $table.finalizado,
    builder: (column) => column,
  );

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableAnnotationComposer get pacienteId {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableAnnotationComposer get agendamentoId {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> anexosClinicosRefs<T extends Object>(
    Expression<T> Function($$AnexosClinicosTableAnnotationComposer a) f,
  ) {
    final $$AnexosClinicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anexosClinicos,
      getReferencedColumn: (t) => t.evolucaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnexosClinicosTableAnnotationComposer(
            $db: $db,
            $table: $db.anexosClinicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EvolucoesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EvolucoesTable,
          Evolucoe,
          $$EvolucoesTableFilterComposer,
          $$EvolucoesTableOrderingComposer,
          $$EvolucoesTableAnnotationComposer,
          $$EvolucoesTableCreateCompanionBuilder,
          $$EvolucoesTableUpdateCompanionBuilder,
          (Evolucoe, $$EvolucoesTableReferences),
          Evolucoe,
          PrefetchHooks Function({
            bool profissionalId,
            bool pacienteId,
            bool agendamentoId,
            bool anexosClinicosRefs,
          })
        > {
  $$EvolucoesTableTableManager(_$AppDatabase db, $EvolucoesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvolucoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvolucoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvolucoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> pacienteId = const Value.absent(),
                Value<String?> agendamentoId = const Value.absent(),
                Value<String?> evolucaoPaiId = const Value.absent(),
                Value<DateTime> dataAtendimento = const Value.absent(),
                Value<String> descricaoClinica = const Value.absent(),
                Value<String> sinaisVitaisJson = const Value.absent(),
                Value<String?> assinaturaPacienteUrl = const Value.absent(),
                Value<bool> finalizado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EvolucoesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                agendamentoId: agendamentoId,
                evolucaoPaiId: evolucaoPaiId,
                dataAtendimento: dataAtendimento,
                descricaoClinica: descricaoClinica,
                sinaisVitaisJson: sinaisVitaisJson,
                assinaturaPacienteUrl: assinaturaPacienteUrl,
                finalizado: finalizado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String pacienteId,
                Value<String?> agendamentoId = const Value.absent(),
                Value<String?> evolucaoPaiId = const Value.absent(),
                Value<DateTime> dataAtendimento = const Value.absent(),
                required String descricaoClinica,
                Value<String> sinaisVitaisJson = const Value.absent(),
                Value<String?> assinaturaPacienteUrl = const Value.absent(),
                Value<bool> finalizado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EvolucoesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                agendamentoId: agendamentoId,
                evolucaoPaiId: evolucaoPaiId,
                dataAtendimento: dataAtendimento,
                descricaoClinica: descricaoClinica,
                sinaisVitaisJson: sinaisVitaisJson,
                assinaturaPacienteUrl: assinaturaPacienteUrl,
                finalizado: finalizado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EvolucoesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profissionalId = false,
                pacienteId = false,
                agendamentoId = false,
                anexosClinicosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anexosClinicosRefs) db.anexosClinicos,
                  ],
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable: $$EvolucoesTableReferences
                                        ._profissionalIdTable(db),
                                    referencedColumn: $$EvolucoesTableReferences
                                        ._profissionalIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (pacienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacienteId,
                                    referencedTable: $$EvolucoesTableReferences
                                        ._pacienteIdTable(db),
                                    referencedColumn: $$EvolucoesTableReferences
                                        ._pacienteIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (agendamentoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.agendamentoId,
                                    referencedTable: $$EvolucoesTableReferences
                                        ._agendamentoIdTable(db),
                                    referencedColumn: $$EvolucoesTableReferences
                                        ._agendamentoIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anexosClinicosRefs)
                        await $_getPrefetchedData<
                          Evolucoe,
                          $EvolucoesTable,
                          AnexosClinico
                        >(
                          currentTable: table,
                          referencedTable: $$EvolucoesTableReferences
                              ._anexosClinicosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EvolucoesTableReferences(
                                db,
                                table,
                                p0,
                              ).anexosClinicosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.evolucaoId == item.id,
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

typedef $$EvolucoesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EvolucoesTable,
      Evolucoe,
      $$EvolucoesTableFilterComposer,
      $$EvolucoesTableOrderingComposer,
      $$EvolucoesTableAnnotationComposer,
      $$EvolucoesTableCreateCompanionBuilder,
      $$EvolucoesTableUpdateCompanionBuilder,
      (Evolucoe, $$EvolucoesTableReferences),
      Evolucoe,
      PrefetchHooks Function({
        bool profissionalId,
        bool pacienteId,
        bool agendamentoId,
        bool anexosClinicosRefs,
      })
    >;
typedef $$AnexosClinicosTableCreateCompanionBuilder =
    AnexosClinicosCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String evolucaoId,
      required String arquivoUrl,
      required String tipoArquivo,
      Value<String?> descricao,
      Value<int> rowid,
    });
typedef $$AnexosClinicosTableUpdateCompanionBuilder =
    AnexosClinicosCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> evolucaoId,
      Value<String> arquivoUrl,
      Value<String> tipoArquivo,
      Value<String?> descricao,
      Value<int> rowid,
    });

final class $$AnexosClinicosTableReferences
    extends BaseReferences<_$AppDatabase, $AnexosClinicosTable, AnexosClinico> {
  $$AnexosClinicosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('anexos_clinicos__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EvolucoesTable _evolucaoIdTable(_$AppDatabase db) =>
      db.evolucoes.createAlias('anexos_clinicos__evolucao_id__evolucoes__id');

  $$EvolucoesTableProcessedTableManager get evolucaoId {
    final $_column = $_itemColumn<String>('evolucao_id')!;

    final manager = $$EvolucoesTableTableManager(
      $_db,
      $_db.evolucoes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_evolucaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnexosClinicosTableFilterComposer
    extends Composer<_$AppDatabase, $AnexosClinicosTable> {
  $$AnexosClinicosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arquivoUrl => $composableBuilder(
    column: $table.arquivoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvolucoesTableFilterComposer get evolucaoId {
    final $$EvolucoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evolucaoId,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableFilterComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnexosClinicosTableOrderingComposer
    extends Composer<_$AppDatabase, $AnexosClinicosTable> {
  $$AnexosClinicosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arquivoUrl => $composableBuilder(
    column: $table.arquivoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvolucoesTableOrderingComposer get evolucaoId {
    final $$EvolucoesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evolucaoId,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableOrderingComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnexosClinicosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnexosClinicosTable> {
  $$AnexosClinicosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arquivoUrl => $composableBuilder(
    column: $table.arquivoUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvolucoesTableAnnotationComposer get evolucaoId {
    final $$EvolucoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evolucaoId,
      referencedTable: $db.evolucoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolucoesTableAnnotationComposer(
            $db: $db,
            $table: $db.evolucoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnexosClinicosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnexosClinicosTable,
          AnexosClinico,
          $$AnexosClinicosTableFilterComposer,
          $$AnexosClinicosTableOrderingComposer,
          $$AnexosClinicosTableAnnotationComposer,
          $$AnexosClinicosTableCreateCompanionBuilder,
          $$AnexosClinicosTableUpdateCompanionBuilder,
          (AnexosClinico, $$AnexosClinicosTableReferences),
          AnexosClinico,
          PrefetchHooks Function({bool profissionalId, bool evolucaoId})
        > {
  $$AnexosClinicosTableTableManager(
    _$AppDatabase db,
    $AnexosClinicosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnexosClinicosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnexosClinicosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnexosClinicosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> evolucaoId = const Value.absent(),
                Value<String> arquivoUrl = const Value.absent(),
                Value<String> tipoArquivo = const Value.absent(),
                Value<String?> descricao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnexosClinicosCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                evolucaoId: evolucaoId,
                arquivoUrl: arquivoUrl,
                tipoArquivo: tipoArquivo,
                descricao: descricao,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String evolucaoId,
                required String arquivoUrl,
                required String tipoArquivo,
                Value<String?> descricao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnexosClinicosCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                evolucaoId: evolucaoId,
                arquivoUrl: arquivoUrl,
                tipoArquivo: tipoArquivo,
                descricao: descricao,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnexosClinicosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profissionalId = false, evolucaoId = false}) {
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable:
                                        $$AnexosClinicosTableReferences
                                            ._profissionalIdTable(db),
                                    referencedColumn:
                                        $$AnexosClinicosTableReferences
                                            ._profissionalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (evolucaoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.evolucaoId,
                                    referencedTable:
                                        $$AnexosClinicosTableReferences
                                            ._evolucaoIdTable(db),
                                    referencedColumn:
                                        $$AnexosClinicosTableReferences
                                            ._evolucaoIdTable(db)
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

typedef $$AnexosClinicosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnexosClinicosTable,
      AnexosClinico,
      $$AnexosClinicosTableFilterComposer,
      $$AnexosClinicosTableOrderingComposer,
      $$AnexosClinicosTableAnnotationComposer,
      $$AnexosClinicosTableCreateCompanionBuilder,
      $$AnexosClinicosTableUpdateCompanionBuilder,
      (AnexosClinico, $$AnexosClinicosTableReferences),
      AnexosClinico,
      PrefetchHooks Function({bool profissionalId, bool evolucaoId})
    >;
typedef $$PagamentosTableCreateCompanionBuilder =
    PagamentosCompanion Function({
      required String id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      required String profissionalId,
      required String pacienteId,
      Value<String?> agendamentoId,
      Value<String?> pacoteId,
      required double valor,
      required DateTime dataVencimento,
      Value<DateTime?> dataPagamento,
      Value<String?> formaPagamento,
      Value<String> status,
      Value<bool> reciboGerado,
      Value<int> rowid,
    });
typedef $$PagamentosTableUpdateCompanionBuilder =
    PagamentosCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> syncStatus,
      Value<String> profissionalId,
      Value<String> pacienteId,
      Value<String?> agendamentoId,
      Value<String?> pacoteId,
      Value<double> valor,
      Value<DateTime> dataVencimento,
      Value<DateTime?> dataPagamento,
      Value<String?> formaPagamento,
      Value<String> status,
      Value<bool> reciboGerado,
      Value<int> rowid,
    });

final class $$PagamentosTableReferences
    extends BaseReferences<_$AppDatabase, $PagamentosTable, Pagamento> {
  $$PagamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfissionaisTable _profissionalIdTable(_$AppDatabase db) => db
      .profissionais
      .createAlias('pagamentos__profissional_id__profissionais__id');

  $$ProfissionaisTableProcessedTableManager get profissionalId {
    final $_column = $_itemColumn<String>('profissional_id')!;

    final manager = $$ProfissionaisTableTableManager(
      $_db,
      $_db.profissionais,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profissionalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacientesTable _pacienteIdTable(_$AppDatabase db) =>
      db.pacientes.createAlias('pagamentos__paciente_id__pacientes__id');

  $$PacientesTableProcessedTableManager get pacienteId {
    final $_column = $_itemColumn<String>('paciente_id')!;

    final manager = $$PacientesTableTableManager(
      $_db,
      $_db.pacientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AgendamentosTable _agendamentoIdTable(_$AppDatabase db) => db
      .agendamentos
      .createAlias('pagamentos__agendamento_id__agendamentos__id');

  $$AgendamentosTableProcessedTableManager? get agendamentoId {
    final $_column = $_itemColumn<String>('agendamento_id');
    if ($_column == null) return null;
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_agendamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PacotesFinanceirosTable _pacoteIdTable(_$AppDatabase db) => db
      .pacotesFinanceiros
      .createAlias('pagamentos__pacote_id__pacotes_financeiros__id');

  $$PacotesFinanceirosTableProcessedTableManager? get pacoteId {
    final $_column = $_itemColumn<String>('pacote_id');
    if ($_column == null) return null;
    final manager = $$PacotesFinanceirosTableTableManager(
      $_db,
      $_db.pacotesFinanceiros,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pacoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PagamentosTableFilterComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get formaPagamento => $composableBuilder(
    column: $table.formaPagamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reciboGerado => $composableBuilder(
    column: $table.reciboGerado,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfissionaisTableFilterComposer get profissionalId {
    final $$ProfissionaisTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableFilterComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableFilterComposer get pacienteId {
    final $$PacientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableFilterComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableFilterComposer get agendamentoId {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableFilterComposer get pacoteId {
    final $$PacotesFinanceirosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacoteId,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableFilterComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableOrderingComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get formaPagamento => $composableBuilder(
    column: $table.formaPagamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reciboGerado => $composableBuilder(
    column: $table.reciboGerado,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfissionaisTableOrderingComposer get profissionalId {
    final $$ProfissionaisTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableOrderingComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableOrderingComposer get pacienteId {
    final $$PacientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableOrderingComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableOrderingComposer get agendamentoId {
    final $$AgendamentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableOrderingComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableOrderingComposer get pacoteId {
    final $$PacotesFinanceirosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacoteId,
      referencedTable: $db.pacotesFinanceiros,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacotesFinanceirosTableOrderingComposer(
            $db: $db,
            $table: $db.pacotesFinanceiros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<DateTime> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get formaPagamento => $composableBuilder(
    column: $table.formaPagamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get reciboGerado => $composableBuilder(
    column: $table.reciboGerado,
    builder: (column) => column,
  );

  $$ProfissionaisTableAnnotationComposer get profissionalId {
    final $$ProfissionaisTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profissionalId,
      referencedTable: $db.profissionais,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfissionaisTableAnnotationComposer(
            $db: $db,
            $table: $db.profissionais,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacientesTableAnnotationComposer get pacienteId {
    final $$PacientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pacienteId,
      referencedTable: $db.pacientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PacientesTableAnnotationComposer(
            $db: $db,
            $table: $db.pacientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableAnnotationComposer get agendamentoId {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PacotesFinanceirosTableAnnotationComposer get pacoteId {
    final $$PacotesFinanceirosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.pacoteId,
          referencedTable: $db.pacotesFinanceiros,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PacotesFinanceirosTableAnnotationComposer(
                $db: $db,
                $table: $db.pacotesFinanceiros,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PagamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PagamentosTable,
          Pagamento,
          $$PagamentosTableFilterComposer,
          $$PagamentosTableOrderingComposer,
          $$PagamentosTableAnnotationComposer,
          $$PagamentosTableCreateCompanionBuilder,
          $$PagamentosTableUpdateCompanionBuilder,
          (Pagamento, $$PagamentosTableReferences),
          Pagamento,
          PrefetchHooks Function({
            bool profissionalId,
            bool pacienteId,
            bool agendamentoId,
            bool pacoteId,
          })
        > {
  $$PagamentosTableTableManager(_$AppDatabase db, $PagamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PagamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PagamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PagamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> profissionalId = const Value.absent(),
                Value<String> pacienteId = const Value.absent(),
                Value<String?> agendamentoId = const Value.absent(),
                Value<String?> pacoteId = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<DateTime> dataVencimento = const Value.absent(),
                Value<DateTime?> dataPagamento = const Value.absent(),
                Value<String?> formaPagamento = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> reciboGerado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PagamentosCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                agendamentoId: agendamentoId,
                pacoteId: pacoteId,
                valor: valor,
                dataVencimento: dataVencimento,
                dataPagamento: dataPagamento,
                formaPagamento: formaPagamento,
                status: status,
                reciboGerado: reciboGerado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                required String profissionalId,
                required String pacienteId,
                Value<String?> agendamentoId = const Value.absent(),
                Value<String?> pacoteId = const Value.absent(),
                required double valor,
                required DateTime dataVencimento,
                Value<DateTime?> dataPagamento = const Value.absent(),
                Value<String?> formaPagamento = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> reciboGerado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PagamentosCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                profissionalId: profissionalId,
                pacienteId: pacienteId,
                agendamentoId: agendamentoId,
                pacoteId: pacoteId,
                valor: valor,
                dataVencimento: dataVencimento,
                dataPagamento: dataPagamento,
                formaPagamento: formaPagamento,
                status: status,
                reciboGerado: reciboGerado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PagamentosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profissionalId = false,
                pacienteId = false,
                agendamentoId = false,
                pacoteId = false,
              }) {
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
                        if (profissionalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profissionalId,
                                    referencedTable: $$PagamentosTableReferences
                                        ._profissionalIdTable(db),
                                    referencedColumn:
                                        $$PagamentosTableReferences
                                            ._profissionalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (pacienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacienteId,
                                    referencedTable: $$PagamentosTableReferences
                                        ._pacienteIdTable(db),
                                    referencedColumn:
                                        $$PagamentosTableReferences
                                            ._pacienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (agendamentoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.agendamentoId,
                                    referencedTable: $$PagamentosTableReferences
                                        ._agendamentoIdTable(db),
                                    referencedColumn:
                                        $$PagamentosTableReferences
                                            ._agendamentoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (pacoteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pacoteId,
                                    referencedTable: $$PagamentosTableReferences
                                        ._pacoteIdTable(db),
                                    referencedColumn:
                                        $$PagamentosTableReferences
                                            ._pacoteIdTable(db)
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

typedef $$PagamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PagamentosTable,
      Pagamento,
      $$PagamentosTableFilterComposer,
      $$PagamentosTableOrderingComposer,
      $$PagamentosTableAnnotationComposer,
      $$PagamentosTableCreateCompanionBuilder,
      $$PagamentosTableUpdateCompanionBuilder,
      (Pagamento, $$PagamentosTableReferences),
      Pagamento,
      PrefetchHooks Function({
        bool profissionalId,
        bool pacienteId,
        bool agendamentoId,
        bool pacoteId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfissionaisTableTableManager get profissionais =>
      $$ProfissionaisTableTableManager(_db, _db.profissionais);
  $$PacientesTableTableManager get pacientes =>
      $$PacientesTableTableManager(_db, _db.pacientes);
  $$PacotesFinanceirosTableTableManager get pacotesFinanceiros =>
      $$PacotesFinanceirosTableTableManager(_db, _db.pacotesFinanceiros);
  $$AgendamentosTableTableManager get agendamentos =>
      $$AgendamentosTableTableManager(_db, _db.agendamentos);
  $$AnamnesesTableTableManager get anamneses =>
      $$AnamnesesTableTableManager(_db, _db.anamneses);
  $$EvolucoesTableTableManager get evolucoes =>
      $$EvolucoesTableTableManager(_db, _db.evolucoes);
  $$AnexosClinicosTableTableManager get anexosClinicos =>
      $$AnexosClinicosTableTableManager(_db, _db.anexosClinicos);
  $$PagamentosTableTableManager get pagamentos =>
      $$PagamentosTableTableManager(_db, _db.pagamentos);
}
