// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base.dart';

// ignore_for_file: type=lint
class $JournalPrieresTable extends JournalPrieres
    with TableInfo<$JournalPrieresTable, JournalPriere> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalPrieresTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clePriereMeta = const VerificationMeta(
    'clePriere',
  );
  @override
  late final GeneratedColumn<String> clePriere = GeneratedColumn<String>(
    'prayer_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accomplieMeta = const VerificationMeta(
    'accomplie',
  );
  @override
  late final GeneratedColumn<bool> accomplie = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _valideeAMeta = const VerificationMeta(
    'valideeA',
  );
  @override
  late final GeneratedColumn<DateTime> valideeA = GeneratedColumn<DateTime>(
    'validated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    clePriere,
    accomplie,
    valideeA,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_prieres';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalPriere> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('prayer_key')) {
      context.handle(
        _clePriereMeta,
        clePriere.isAcceptableOrUnknown(data['prayer_key']!, _clePriereMeta),
      );
    } else if (isInserting) {
      context.missing(_clePriereMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _accomplieMeta,
        accomplie.isAcceptableOrUnknown(data['completed']!, _accomplieMeta),
      );
    }
    if (data.containsKey('validated_at')) {
      context.handle(
        _valideeAMeta,
        valideeA.isAcceptableOrUnknown(data['validated_at']!, _valideeAMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalPriere map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalPriere(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      clePriere: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prayer_key'],
      )!,
      accomplie: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      valideeA: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}validated_at'],
      ),
    );
  }

  @override
  $JournalPrieresTable createAlias(String alias) {
    return $JournalPrieresTable(attachedDatabase, alias);
  }
}

class JournalPriere extends DataClass implements Insertable<JournalPriere> {
  final int id;
  final DateTime date;
  final String clePriere;
  final bool accomplie;
  final DateTime? valideeA;
  const JournalPriere({
    required this.id,
    required this.date,
    required this.clePriere,
    required this.accomplie,
    this.valideeA,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['prayer_key'] = Variable<String>(clePriere);
    map['completed'] = Variable<bool>(accomplie);
    if (!nullToAbsent || valideeA != null) {
      map['validated_at'] = Variable<DateTime>(valideeA);
    }
    return map;
  }

  JournalPrieresCompanion toCompanion(bool nullToAbsent) {
    return JournalPrieresCompanion(
      id: Value(id),
      date: Value(date),
      clePriere: Value(clePriere),
      accomplie: Value(accomplie),
      valideeA: valideeA == null && nullToAbsent
          ? const Value.absent()
          : Value(valideeA),
    );
  }

  factory JournalPriere.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalPriere(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      clePriere: serializer.fromJson<String>(json['clePriere']),
      accomplie: serializer.fromJson<bool>(json['accomplie']),
      valideeA: serializer.fromJson<DateTime?>(json['valideeA']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'clePriere': serializer.toJson<String>(clePriere),
      'accomplie': serializer.toJson<bool>(accomplie),
      'valideeA': serializer.toJson<DateTime?>(valideeA),
    };
  }

  JournalPriere copyWith({
    int? id,
    DateTime? date,
    String? clePriere,
    bool? accomplie,
    Value<DateTime?> valideeA = const Value.absent(),
  }) => JournalPriere(
    id: id ?? this.id,
    date: date ?? this.date,
    clePriere: clePriere ?? this.clePriere,
    accomplie: accomplie ?? this.accomplie,
    valideeA: valideeA.present ? valideeA.value : this.valideeA,
  );
  JournalPriere copyWithCompanion(JournalPrieresCompanion data) {
    return JournalPriere(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      clePriere: data.clePriere.present ? data.clePriere.value : this.clePriere,
      accomplie: data.accomplie.present ? data.accomplie.value : this.accomplie,
      valideeA: data.valideeA.present ? data.valideeA.value : this.valideeA,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalPriere(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('clePriere: $clePriere, ')
          ..write('accomplie: $accomplie, ')
          ..write('valideeA: $valideeA')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, clePriere, accomplie, valideeA);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalPriere &&
          other.id == this.id &&
          other.date == this.date &&
          other.clePriere == this.clePriere &&
          other.accomplie == this.accomplie &&
          other.valideeA == this.valideeA);
}

class JournalPrieresCompanion extends UpdateCompanion<JournalPriere> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> clePriere;
  final Value<bool> accomplie;
  final Value<DateTime?> valideeA;
  const JournalPrieresCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.clePriere = const Value.absent(),
    this.accomplie = const Value.absent(),
    this.valideeA = const Value.absent(),
  });
  JournalPrieresCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String clePriere,
    this.accomplie = const Value.absent(),
    this.valideeA = const Value.absent(),
  }) : date = Value(date),
       clePriere = Value(clePriere);
  static Insertable<JournalPriere> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? clePriere,
    Expression<bool>? accomplie,
    Expression<DateTime>? valideeA,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (clePriere != null) 'prayer_key': clePriere,
      if (accomplie != null) 'completed': accomplie,
      if (valideeA != null) 'validated_at': valideeA,
    });
  }

  JournalPrieresCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? clePriere,
    Value<bool>? accomplie,
    Value<DateTime?>? valideeA,
  }) {
    return JournalPrieresCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      clePriere: clePriere ?? this.clePriere,
      accomplie: accomplie ?? this.accomplie,
      valideeA: valideeA ?? this.valideeA,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (clePriere.present) {
      map['prayer_key'] = Variable<String>(clePriere.value);
    }
    if (accomplie.present) {
      map['completed'] = Variable<bool>(accomplie.value);
    }
    if (valideeA.present) {
      map['validated_at'] = Variable<DateTime>(valideeA.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalPrieresCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('clePriere: $clePriere, ')
          ..write('accomplie: $accomplie, ')
          ..write('valideeA: $valideeA')
          ..write(')'))
        .toString();
  }
}

class $JournalJeunesTable extends JournalJeunes
    with TableInfo<$JournalJeunesTable, JournalJeune> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalJeunesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_jeunes';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalJeune> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalJeune map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalJeune(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $JournalJeunesTable createAlias(String alias) {
    return $JournalJeunesTable(attachedDatabase, alias);
  }
}

class JournalJeune extends DataClass implements Insertable<JournalJeune> {
  final int id;
  final DateTime date;
  final String type;
  const JournalJeune({
    required this.id,
    required this.date,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['type'] = Variable<String>(type);
    return map;
  }

  JournalJeunesCompanion toCompanion(bool nullToAbsent) {
    return JournalJeunesCompanion(
      id: Value(id),
      date: Value(date),
      type: Value(type),
    );
  }

  factory JournalJeune.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalJeune(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'type': serializer.toJson<String>(type),
    };
  }

  JournalJeune copyWith({int? id, DateTime? date, String? type}) =>
      JournalJeune(
        id: id ?? this.id,
        date: date ?? this.date,
        type: type ?? this.type,
      );
  JournalJeune copyWithCompanion(JournalJeunesCompanion data) {
    return JournalJeune(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalJeune(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalJeune &&
          other.id == this.id &&
          other.date == this.date &&
          other.type == this.type);
}

class JournalJeunesCompanion extends UpdateCompanion<JournalJeune> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> type;
  const JournalJeunesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.type = const Value.absent(),
  });
  JournalJeunesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String type,
  }) : date = Value(date),
       type = Value(type);
  static Insertable<JournalJeune> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? type,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (type != null) 'type': type,
    });
  }

  JournalJeunesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? type,
  }) {
    return JournalJeunesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      type: type ?? this.type,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalJeunesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }
}

class $ReglagesTable extends Reglages with TableInfo<$ReglagesTable, Reglage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReglagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cleMeta = const VerificationMeta('cle');
  @override
  late final GeneratedColumn<String> cle = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valeurMeta = const VerificationMeta('valeur');
  @override
  late final GeneratedColumn<String> valeur = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cle, valeur];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reglages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reglage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _cleMeta,
        cle.isAcceptableOrUnknown(data['key']!, _cleMeta),
      );
    } else if (isInserting) {
      context.missing(_cleMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valeurMeta,
        valeur.isAcceptableOrUnknown(data['value']!, _valeurMeta),
      );
    } else if (isInserting) {
      context.missing(_valeurMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cle};
  @override
  Reglage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reglage(
      cle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      valeur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $ReglagesTable createAlias(String alias) {
    return $ReglagesTable(attachedDatabase, alias);
  }
}

class Reglage extends DataClass implements Insertable<Reglage> {
  final String cle;
  final String valeur;
  const Reglage({required this.cle, required this.valeur});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(cle);
    map['value'] = Variable<String>(valeur);
    return map;
  }

  ReglagesCompanion toCompanion(bool nullToAbsent) {
    return ReglagesCompanion(cle: Value(cle), valeur: Value(valeur));
  }

  factory Reglage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reglage(
      cle: serializer.fromJson<String>(json['cle']),
      valeur: serializer.fromJson<String>(json['valeur']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cle': serializer.toJson<String>(cle),
      'valeur': serializer.toJson<String>(valeur),
    };
  }

  Reglage copyWith({String? cle, String? valeur}) =>
      Reglage(cle: cle ?? this.cle, valeur: valeur ?? this.valeur);
  Reglage copyWithCompanion(ReglagesCompanion data) {
    return Reglage(
      cle: data.cle.present ? data.cle.value : this.cle,
      valeur: data.valeur.present ? data.valeur.value : this.valeur,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reglage(')
          ..write('cle: $cle, ')
          ..write('valeur: $valeur')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cle, valeur);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reglage &&
          other.cle == this.cle &&
          other.valeur == this.valeur);
}

class ReglagesCompanion extends UpdateCompanion<Reglage> {
  final Value<String> cle;
  final Value<String> valeur;
  final Value<int> rowid;
  const ReglagesCompanion({
    this.cle = const Value.absent(),
    this.valeur = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReglagesCompanion.insert({
    required String cle,
    required String valeur,
    this.rowid = const Value.absent(),
  }) : cle = Value(cle),
       valeur = Value(valeur);
  static Insertable<Reglage> custom({
    Expression<String>? cle,
    Expression<String>? valeur,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cle != null) 'key': cle,
      if (valeur != null) 'value': valeur,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReglagesCompanion copyWith({
    Value<String>? cle,
    Value<String>? valeur,
    Value<int>? rowid,
  }) {
    return ReglagesCompanion(
      cle: cle ?? this.cle,
      valeur: valeur ?? this.valeur,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cle.present) {
      map['key'] = Variable<String>(cle.value);
    }
    if (valeur.present) {
      map['value'] = Variable<String>(valeur.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReglagesCompanion(')
          ..write('cle: $cle, ')
          ..write('valeur: $valeur, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalTasbihTable extends JournalTasbih
    with TableInfo<$JournalTasbihTable, JournalTasbihData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalTasbihTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phraseIdMeta = const VerificationMeta(
    'phraseId',
  );
  @override
  late final GeneratedColumn<String> phraseId = GeneratedColumn<String>(
    'phrase_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<int> nombre = GeneratedColumn<int>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, phraseId, nombre];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_tasbih';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalTasbihData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('phrase_id')) {
      context.handle(
        _phraseIdMeta,
        phraseId.isAcceptableOrUnknown(data['phrase_id']!, _phraseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_phraseIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {date, phraseId},
  ];
  @override
  JournalTasbihData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalTasbihData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      phraseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phrase_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nombre'],
      )!,
    );
  }

  @override
  $JournalTasbihTable createAlias(String alias) {
    return $JournalTasbihTable(attachedDatabase, alias);
  }
}

class JournalTasbihData extends DataClass
    implements Insertable<JournalTasbihData> {
  final int id;
  final DateTime date;
  final String phraseId;
  final int nombre;
  const JournalTasbihData({
    required this.id,
    required this.date,
    required this.phraseId,
    required this.nombre,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['phrase_id'] = Variable<String>(phraseId);
    map['nombre'] = Variable<int>(nombre);
    return map;
  }

  JournalTasbihCompanion toCompanion(bool nullToAbsent) {
    return JournalTasbihCompanion(
      id: Value(id),
      date: Value(date),
      phraseId: Value(phraseId),
      nombre: Value(nombre),
    );
  }

  factory JournalTasbihData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalTasbihData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      phraseId: serializer.fromJson<String>(json['phraseId']),
      nombre: serializer.fromJson<int>(json['nombre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'phraseId': serializer.toJson<String>(phraseId),
      'nombre': serializer.toJson<int>(nombre),
    };
  }

  JournalTasbihData copyWith({
    int? id,
    DateTime? date,
    String? phraseId,
    int? nombre,
  }) => JournalTasbihData(
    id: id ?? this.id,
    date: date ?? this.date,
    phraseId: phraseId ?? this.phraseId,
    nombre: nombre ?? this.nombre,
  );
  JournalTasbihData copyWithCompanion(JournalTasbihCompanion data) {
    return JournalTasbihData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      phraseId: data.phraseId.present ? data.phraseId.value : this.phraseId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalTasbihData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('phraseId: $phraseId, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, phraseId, nombre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalTasbihData &&
          other.id == this.id &&
          other.date == this.date &&
          other.phraseId == this.phraseId &&
          other.nombre == this.nombre);
}

class JournalTasbihCompanion extends UpdateCompanion<JournalTasbihData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> phraseId;
  final Value<int> nombre;
  const JournalTasbihCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.phraseId = const Value.absent(),
    this.nombre = const Value.absent(),
  });
  JournalTasbihCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String phraseId,
    this.nombre = const Value.absent(),
  }) : date = Value(date),
       phraseId = Value(phraseId);
  static Insertable<JournalTasbihData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? phraseId,
    Expression<int>? nombre,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (phraseId != null) 'phrase_id': phraseId,
      if (nombre != null) 'nombre': nombre,
    });
  }

  JournalTasbihCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? phraseId,
    Value<int>? nombre,
  }) {
    return JournalTasbihCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      phraseId: phraseId ?? this.phraseId,
      nombre: nombre ?? this.nombre,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (phraseId.present) {
      map['phrase_id'] = Variable<String>(phraseId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<int>(nombre.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalTasbihCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('phraseId: $phraseId, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDonnees extends GeneratedDatabase {
  _$BaseDonnees(QueryExecutor e) : super(e);
  $BaseDonneesManager get managers => $BaseDonneesManager(this);
  late final $JournalPrieresTable journalPrieres = $JournalPrieresTable(this);
  late final $JournalJeunesTable journalJeunes = $JournalJeunesTable(this);
  late final $ReglagesTable reglages = $ReglagesTable(this);
  late final $JournalTasbihTable journalTasbih = $JournalTasbihTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    journalPrieres,
    journalJeunes,
    reglages,
    journalTasbih,
  ];
}

typedef $$JournalPrieresTableCreateCompanionBuilder =
    JournalPrieresCompanion Function({
      Value<int> id,
      required DateTime date,
      required String clePriere,
      Value<bool> accomplie,
      Value<DateTime?> valideeA,
    });
typedef $$JournalPrieresTableUpdateCompanionBuilder =
    JournalPrieresCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> clePriere,
      Value<bool> accomplie,
      Value<DateTime?> valideeA,
    });

class $$JournalPrieresTableFilterComposer
    extends Composer<_$BaseDonnees, $JournalPrieresTable> {
  $$JournalPrieresTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clePriere => $composableBuilder(
    column: $table.clePriere,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get accomplie => $composableBuilder(
    column: $table.accomplie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get valideeA => $composableBuilder(
    column: $table.valideeA,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalPrieresTableOrderingComposer
    extends Composer<_$BaseDonnees, $JournalPrieresTable> {
  $$JournalPrieresTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clePriere => $composableBuilder(
    column: $table.clePriere,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get accomplie => $composableBuilder(
    column: $table.accomplie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get valideeA => $composableBuilder(
    column: $table.valideeA,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalPrieresTableAnnotationComposer
    extends Composer<_$BaseDonnees, $JournalPrieresTable> {
  $$JournalPrieresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get clePriere =>
      $composableBuilder(column: $table.clePriere, builder: (column) => column);

  GeneratedColumn<bool> get accomplie =>
      $composableBuilder(column: $table.accomplie, builder: (column) => column);

  GeneratedColumn<DateTime> get valideeA =>
      $composableBuilder(column: $table.valideeA, builder: (column) => column);
}

class $$JournalPrieresTableTableManager
    extends
        RootTableManager<
          _$BaseDonnees,
          $JournalPrieresTable,
          JournalPriere,
          $$JournalPrieresTableFilterComposer,
          $$JournalPrieresTableOrderingComposer,
          $$JournalPrieresTableAnnotationComposer,
          $$JournalPrieresTableCreateCompanionBuilder,
          $$JournalPrieresTableUpdateCompanionBuilder,
          (
            JournalPriere,
            BaseReferences<_$BaseDonnees, $JournalPrieresTable, JournalPriere>,
          ),
          JournalPriere,
          PrefetchHooks Function()
        > {
  $$JournalPrieresTableTableManager(
    _$BaseDonnees db,
    $JournalPrieresTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalPrieresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalPrieresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalPrieresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> clePriere = const Value.absent(),
                Value<bool> accomplie = const Value.absent(),
                Value<DateTime?> valideeA = const Value.absent(),
              }) => JournalPrieresCompanion(
                id: id,
                date: date,
                clePriere: clePriere,
                accomplie: accomplie,
                valideeA: valideeA,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String clePriere,
                Value<bool> accomplie = const Value.absent(),
                Value<DateTime?> valideeA = const Value.absent(),
              }) => JournalPrieresCompanion.insert(
                id: id,
                date: date,
                clePriere: clePriere,
                accomplie: accomplie,
                valideeA: valideeA,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalPrieresTable, JournalPriere>(table),
                  BaseReferences<
                    _$BaseDonnees,
                    $JournalPrieresTable,
                    JournalPriere
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalPrieresTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDonnees,
      $JournalPrieresTable,
      JournalPriere,
      $$JournalPrieresTableFilterComposer,
      $$JournalPrieresTableOrderingComposer,
      $$JournalPrieresTableAnnotationComposer,
      $$JournalPrieresTableCreateCompanionBuilder,
      $$JournalPrieresTableUpdateCompanionBuilder,
      (
        JournalPriere,
        BaseReferences<_$BaseDonnees, $JournalPrieresTable, JournalPriere>,
      ),
      JournalPriere,
      PrefetchHooks Function()
    >;
typedef $$JournalJeunesTableCreateCompanionBuilder =
    JournalJeunesCompanion Function({
      Value<int> id,
      required DateTime date,
      required String type,
    });
typedef $$JournalJeunesTableUpdateCompanionBuilder =
    JournalJeunesCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> type,
    });

class $$JournalJeunesTableFilterComposer
    extends Composer<_$BaseDonnees, $JournalJeunesTable> {
  $$JournalJeunesTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalJeunesTableOrderingComposer
    extends Composer<_$BaseDonnees, $JournalJeunesTable> {
  $$JournalJeunesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalJeunesTableAnnotationComposer
    extends Composer<_$BaseDonnees, $JournalJeunesTable> {
  $$JournalJeunesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$JournalJeunesTableTableManager
    extends
        RootTableManager<
          _$BaseDonnees,
          $JournalJeunesTable,
          JournalJeune,
          $$JournalJeunesTableFilterComposer,
          $$JournalJeunesTableOrderingComposer,
          $$JournalJeunesTableAnnotationComposer,
          $$JournalJeunesTableCreateCompanionBuilder,
          $$JournalJeunesTableUpdateCompanionBuilder,
          (
            JournalJeune,
            BaseReferences<_$BaseDonnees, $JournalJeunesTable, JournalJeune>,
          ),
          JournalJeune,
          PrefetchHooks Function()
        > {
  $$JournalJeunesTableTableManager(_$BaseDonnees db, $JournalJeunesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalJeunesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalJeunesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalJeunesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> type = const Value.absent(),
          }) => JournalJeunesCompanion(id: id, date: date, type: type),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime date,
            required String type,
          }) => JournalJeunesCompanion.insert(id: id, date: date, type: type),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalJeunesTable, JournalJeune>(table),
                  BaseReferences<
                    _$BaseDonnees,
                    $JournalJeunesTable,
                    JournalJeune
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalJeunesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDonnees,
      $JournalJeunesTable,
      JournalJeune,
      $$JournalJeunesTableFilterComposer,
      $$JournalJeunesTableOrderingComposer,
      $$JournalJeunesTableAnnotationComposer,
      $$JournalJeunesTableCreateCompanionBuilder,
      $$JournalJeunesTableUpdateCompanionBuilder,
      (
        JournalJeune,
        BaseReferences<_$BaseDonnees, $JournalJeunesTable, JournalJeune>,
      ),
      JournalJeune,
      PrefetchHooks Function()
    >;
typedef $$ReglagesTableCreateCompanionBuilder = ReglagesCompanion Function({
  required String cle,
  required String valeur,
  Value<int> rowid,
});
typedef $$ReglagesTableUpdateCompanionBuilder = ReglagesCompanion Function({
  Value<String> cle,
  Value<String> valeur,
  Value<int> rowid,
});

class $$ReglagesTableFilterComposer
    extends Composer<_$BaseDonnees, $ReglagesTable> {
  $$ReglagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cle => $composableBuilder(
    column: $table.cle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valeur => $composableBuilder(
    column: $table.valeur,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReglagesTableOrderingComposer
    extends Composer<_$BaseDonnees, $ReglagesTable> {
  $$ReglagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cle => $composableBuilder(
    column: $table.cle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valeur => $composableBuilder(
    column: $table.valeur,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReglagesTableAnnotationComposer
    extends Composer<_$BaseDonnees, $ReglagesTable> {
  $$ReglagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cle =>
      $composableBuilder(column: $table.cle, builder: (column) => column);

  GeneratedColumn<String> get valeur =>
      $composableBuilder(column: $table.valeur, builder: (column) => column);
}

class $$ReglagesTableTableManager
    extends
        RootTableManager<
          _$BaseDonnees,
          $ReglagesTable,
          Reglage,
          $$ReglagesTableFilterComposer,
          $$ReglagesTableOrderingComposer,
          $$ReglagesTableAnnotationComposer,
          $$ReglagesTableCreateCompanionBuilder,
          $$ReglagesTableUpdateCompanionBuilder,
          (Reglage, BaseReferences<_$BaseDonnees, $ReglagesTable, Reglage>),
          Reglage,
          PrefetchHooks Function()
        > {
  $$ReglagesTableTableManager(_$BaseDonnees db, $ReglagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReglagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReglagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReglagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cle = const Value.absent(),
            Value<String> valeur = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => ReglagesCompanion(cle: cle, valeur: valeur, rowid: rowid),
          createCompanionCallback:
              ({
                required String cle,
                required String valeur,
                Value<int> rowid = const Value.absent(),
              }) => ReglagesCompanion.insert(
                cle: cle,
                valeur: valeur,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReglagesTable, Reglage>(table),
                  BaseReferences<_$BaseDonnees, $ReglagesTable, Reglage>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReglagesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDonnees,
      $ReglagesTable,
      Reglage,
      $$ReglagesTableFilterComposer,
      $$ReglagesTableOrderingComposer,
      $$ReglagesTableAnnotationComposer,
      $$ReglagesTableCreateCompanionBuilder,
      $$ReglagesTableUpdateCompanionBuilder,
      (Reglage, BaseReferences<_$BaseDonnees, $ReglagesTable, Reglage>),
      Reglage,
      PrefetchHooks Function()
    >;
typedef $$JournalTasbihTableCreateCompanionBuilder =
    JournalTasbihCompanion Function({
      Value<int> id,
      required DateTime date,
      required String phraseId,
      Value<int> nombre,
    });
typedef $$JournalTasbihTableUpdateCompanionBuilder =
    JournalTasbihCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> phraseId,
      Value<int> nombre,
    });

class $$JournalTasbihTableFilterComposer
    extends Composer<_$BaseDonnees, $JournalTasbihTable> {
  $$JournalTasbihTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phraseId => $composableBuilder(
    column: $table.phraseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalTasbihTableOrderingComposer
    extends Composer<_$BaseDonnees, $JournalTasbihTable> {
  $$JournalTasbihTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phraseId => $composableBuilder(
    column: $table.phraseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalTasbihTableAnnotationComposer
    extends Composer<_$BaseDonnees, $JournalTasbihTable> {
  $$JournalTasbihTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get phraseId =>
      $composableBuilder(column: $table.phraseId, builder: (column) => column);

  GeneratedColumn<int> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);
}

class $$JournalTasbihTableTableManager
    extends
        RootTableManager<
          _$BaseDonnees,
          $JournalTasbihTable,
          JournalTasbihData,
          $$JournalTasbihTableFilterComposer,
          $$JournalTasbihTableOrderingComposer,
          $$JournalTasbihTableAnnotationComposer,
          $$JournalTasbihTableCreateCompanionBuilder,
          $$JournalTasbihTableUpdateCompanionBuilder,
          (
            JournalTasbihData,
            BaseReferences<
              _$BaseDonnees,
              $JournalTasbihTable,
              JournalTasbihData
            >,
          ),
          JournalTasbihData,
          PrefetchHooks Function()
        > {
  $$JournalTasbihTableTableManager(_$BaseDonnees db, $JournalTasbihTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalTasbihTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalTasbihTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalTasbihTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> phraseId = const Value.absent(),
                Value<int> nombre = const Value.absent(),
              }) => JournalTasbihCompanion(
                id: id,
                date: date,
                phraseId: phraseId,
                nombre: nombre,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String phraseId,
                Value<int> nombre = const Value.absent(),
              }) => JournalTasbihCompanion.insert(
                id: id,
                date: date,
                phraseId: phraseId,
                nombre: nombre,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalTasbihTable, JournalTasbihData>(table),
                  BaseReferences<
                    _$BaseDonnees,
                    $JournalTasbihTable,
                    JournalTasbihData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalTasbihTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDonnees,
      $JournalTasbihTable,
      JournalTasbihData,
      $$JournalTasbihTableFilterComposer,
      $$JournalTasbihTableOrderingComposer,
      $$JournalTasbihTableAnnotationComposer,
      $$JournalTasbihTableCreateCompanionBuilder,
      $$JournalTasbihTableUpdateCompanionBuilder,
      (
        JournalTasbihData,
        BaseReferences<_$BaseDonnees, $JournalTasbihTable, JournalTasbihData>,
      ),
      JournalTasbihData,
      PrefetchHooks Function()
    >;

class $BaseDonneesManager {
  final _$BaseDonnees _db;
  $BaseDonneesManager(this._db);
  $$JournalPrieresTableTableManager get journalPrieres =>
      $$JournalPrieresTableTableManager(_db, _db.journalPrieres);
  $$JournalJeunesTableTableManager get journalJeunes =>
      $$JournalJeunesTableTableManager(_db, _db.journalJeunes);
  $$ReglagesTableTableManager get reglages =>
      $$ReglagesTableTableManager(_db, _db.reglages);
  $$JournalTasbihTableTableManager get journalTasbih =>
      $$JournalTasbihTableTableManager(_db, _db.journalTasbih);
}
