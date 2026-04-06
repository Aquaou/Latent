// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VocabularyClustersTableTable extends VocabularyClustersTable
    with TableInfo<$VocabularyClustersTableTable, VocabularyClustersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VocabularyClustersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameKeyMeta =
      const VerificationMeta('nameKey');
  @override
  late final GeneratedColumn<String> nameKey = GeneratedColumn<String>(
      'name_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
      'theme', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imageAssetMeta =
      const VerificationMeta('imageAsset');
  @override
  late final GeneratedColumn<String> imageAsset = GeneratedColumn<String>(
      'image_asset', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _displayOrderMeta =
      const VerificationMeta('displayOrder');
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
      'display_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, nameKey, theme, imageAsset, displayOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vocabulary_clusters';
  @override
  VerificationContext validateIntegrity(
      Insertable<VocabularyClustersTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_key')) {
      context.handle(_nameKeyMeta,
          nameKey.isAcceptableOrUnknown(data['name_key']!, _nameKeyMeta));
    } else if (isInserting) {
      context.missing(_nameKeyMeta);
    }
    if (data.containsKey('theme')) {
      context.handle(
          _themeMeta, theme.isAcceptableOrUnknown(data['theme']!, _themeMeta));
    } else if (isInserting) {
      context.missing(_themeMeta);
    }
    if (data.containsKey('image_asset')) {
      context.handle(
          _imageAssetMeta,
          imageAsset.isAcceptableOrUnknown(
              data['image_asset']!, _imageAssetMeta));
    }
    if (data.containsKey('display_order')) {
      context.handle(
          _displayOrderMeta,
          displayOrder.isAcceptableOrUnknown(
              data['display_order']!, _displayOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VocabularyClustersTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VocabularyClustersTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nameKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_key'])!,
      theme: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme'])!,
      imageAsset: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_asset']),
      displayOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}display_order'])!,
    );
  }

  @override
  $VocabularyClustersTableTable createAlias(String alias) {
    return $VocabularyClustersTableTable(attachedDatabase, alias);
  }
}

class VocabularyClustersTableData extends DataClass
    implements Insertable<VocabularyClustersTableData> {
  final int id;
  final String nameKey;
  final String theme;
  final String? imageAsset;
  final int displayOrder;
  const VocabularyClustersTableData(
      {required this.id,
      required this.nameKey,
      required this.theme,
      this.imageAsset,
      required this.displayOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_key'] = Variable<String>(nameKey);
    map['theme'] = Variable<String>(theme);
    if (!nullToAbsent || imageAsset != null) {
      map['image_asset'] = Variable<String>(imageAsset);
    }
    map['display_order'] = Variable<int>(displayOrder);
    return map;
  }

  VocabularyClustersTableCompanion toCompanion(bool nullToAbsent) {
    return VocabularyClustersTableCompanion(
      id: Value(id),
      nameKey: Value(nameKey),
      theme: Value(theme),
      imageAsset: imageAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(imageAsset),
      displayOrder: Value(displayOrder),
    );
  }

  factory VocabularyClustersTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VocabularyClustersTableData(
      id: serializer.fromJson<int>(json['id']),
      nameKey: serializer.fromJson<String>(json['nameKey']),
      theme: serializer.fromJson<String>(json['theme']),
      imageAsset: serializer.fromJson<String?>(json['imageAsset']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameKey': serializer.toJson<String>(nameKey),
      'theme': serializer.toJson<String>(theme),
      'imageAsset': serializer.toJson<String?>(imageAsset),
      'displayOrder': serializer.toJson<int>(displayOrder),
    };
  }

  VocabularyClustersTableData copyWith(
          {int? id,
          String? nameKey,
          String? theme,
          Value<String?> imageAsset = const Value.absent(),
          int? displayOrder}) =>
      VocabularyClustersTableData(
        id: id ?? this.id,
        nameKey: nameKey ?? this.nameKey,
        theme: theme ?? this.theme,
        imageAsset: imageAsset.present ? imageAsset.value : this.imageAsset,
        displayOrder: displayOrder ?? this.displayOrder,
      );
  VocabularyClustersTableData copyWithCompanion(
      VocabularyClustersTableCompanion data) {
    return VocabularyClustersTableData(
      id: data.id.present ? data.id.value : this.id,
      nameKey: data.nameKey.present ? data.nameKey.value : this.nameKey,
      theme: data.theme.present ? data.theme.value : this.theme,
      imageAsset:
          data.imageAsset.present ? data.imageAsset.value : this.imageAsset,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VocabularyClustersTableData(')
          ..write('id: $id, ')
          ..write('nameKey: $nameKey, ')
          ..write('theme: $theme, ')
          ..write('imageAsset: $imageAsset, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nameKey, theme, imageAsset, displayOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VocabularyClustersTableData &&
          other.id == this.id &&
          other.nameKey == this.nameKey &&
          other.theme == this.theme &&
          other.imageAsset == this.imageAsset &&
          other.displayOrder == this.displayOrder);
}

class VocabularyClustersTableCompanion
    extends UpdateCompanion<VocabularyClustersTableData> {
  final Value<int> id;
  final Value<String> nameKey;
  final Value<String> theme;
  final Value<String?> imageAsset;
  final Value<int> displayOrder;
  const VocabularyClustersTableCompanion({
    this.id = const Value.absent(),
    this.nameKey = const Value.absent(),
    this.theme = const Value.absent(),
    this.imageAsset = const Value.absent(),
    this.displayOrder = const Value.absent(),
  });
  VocabularyClustersTableCompanion.insert({
    this.id = const Value.absent(),
    required String nameKey,
    required String theme,
    this.imageAsset = const Value.absent(),
    this.displayOrder = const Value.absent(),
  })  : nameKey = Value(nameKey),
        theme = Value(theme);
  static Insertable<VocabularyClustersTableData> custom({
    Expression<int>? id,
    Expression<String>? nameKey,
    Expression<String>? theme,
    Expression<String>? imageAsset,
    Expression<int>? displayOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameKey != null) 'name_key': nameKey,
      if (theme != null) 'theme': theme,
      if (imageAsset != null) 'image_asset': imageAsset,
      if (displayOrder != null) 'display_order': displayOrder,
    });
  }

  VocabularyClustersTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? nameKey,
      Value<String>? theme,
      Value<String?>? imageAsset,
      Value<int>? displayOrder}) {
    return VocabularyClustersTableCompanion(
      id: id ?? this.id,
      nameKey: nameKey ?? this.nameKey,
      theme: theme ?? this.theme,
      imageAsset: imageAsset ?? this.imageAsset,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameKey.present) {
      map['name_key'] = Variable<String>(nameKey.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (imageAsset.present) {
      map['image_asset'] = Variable<String>(imageAsset.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VocabularyClustersTableCompanion(')
          ..write('id: $id, ')
          ..write('nameKey: $nameKey, ')
          ..write('theme: $theme, ')
          ..write('imageAsset: $imageAsset, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }
}

class $CardsTableTable extends CardsTable
    with TableInfo<$CardsTableTable, CardsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _targetLangMeta =
      const VerificationMeta('targetLang');
  @override
  late final GeneratedColumn<String> targetLang = GeneratedColumn<String>(
      'target_lang', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nativeLangMeta =
      const VerificationMeta('nativeLang');
  @override
  late final GeneratedColumn<String> nativeLang = GeneratedColumn<String>(
      'native_lang', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _audioPathMeta =
      const VerificationMeta('audioPath');
  @override
  late final GeneratedColumn<String> audioPath = GeneratedColumn<String>(
      'audio_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _clusterIdMeta =
      const VerificationMeta('clusterId');
  @override
  late final GeneratedColumn<int> clusterId = GeneratedColumn<int>(
      'cluster_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES vocabulary_clusters (id)'));
  static const VerificationMeta _cardTypeMeta =
      const VerificationMeta('cardType');
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
      'card_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('sentence'));
  static const VerificationMeta _narrativeSceneIdMeta =
      const VerificationMeta('narrativeSceneId');
  @override
  late final GeneratedColumn<int> narrativeSceneId = GeneratedColumn<int>(
      'narrative_scene_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _metadataJsonMeta =
      const VerificationMeta('metadataJson');
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
      'metadata_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        targetLang,
        nativeLang,
        audioPath,
        clusterId,
        cardType,
        narrativeSceneId,
        createdAt,
        metadataJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(Insertable<CardsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('target_lang')) {
      context.handle(
          _targetLangMeta,
          targetLang.isAcceptableOrUnknown(
              data['target_lang']!, _targetLangMeta));
    } else if (isInserting) {
      context.missing(_targetLangMeta);
    }
    if (data.containsKey('native_lang')) {
      context.handle(
          _nativeLangMeta,
          nativeLang.isAcceptableOrUnknown(
              data['native_lang']!, _nativeLangMeta));
    } else if (isInserting) {
      context.missing(_nativeLangMeta);
    }
    if (data.containsKey('audio_path')) {
      context.handle(_audioPathMeta,
          audioPath.isAcceptableOrUnknown(data['audio_path']!, _audioPathMeta));
    }
    if (data.containsKey('cluster_id')) {
      context.handle(_clusterIdMeta,
          clusterId.isAcceptableOrUnknown(data['cluster_id']!, _clusterIdMeta));
    }
    if (data.containsKey('card_type')) {
      context.handle(_cardTypeMeta,
          cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta));
    }
    if (data.containsKey('narrative_scene_id')) {
      context.handle(
          _narrativeSceneIdMeta,
          narrativeSceneId.isAcceptableOrUnknown(
              data['narrative_scene_id']!, _narrativeSceneIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
          _metadataJsonMeta,
          metadataJson.isAcceptableOrUnknown(
              data['metadata_json']!, _metadataJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CardsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      targetLang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_lang'])!,
      nativeLang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}native_lang'])!,
      audioPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_path']),
      clusterId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cluster_id']),
      cardType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_type'])!,
      narrativeSceneId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}narrative_scene_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      metadataJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metadata_json']),
    );
  }

  @override
  $CardsTableTable createAlias(String alias) {
    return $CardsTableTable(attachedDatabase, alias);
  }
}

class CardsTableData extends DataClass implements Insertable<CardsTableData> {
  final int id;
  final String targetLang;
  final String nativeLang;
  final String? audioPath;
  final int? clusterId;
  final String cardType;
  final int? narrativeSceneId;
  final int createdAt;
  final String? metadataJson;
  const CardsTableData(
      {required this.id,
      required this.targetLang,
      required this.nativeLang,
      this.audioPath,
      this.clusterId,
      required this.cardType,
      this.narrativeSceneId,
      required this.createdAt,
      this.metadataJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['target_lang'] = Variable<String>(targetLang);
    map['native_lang'] = Variable<String>(nativeLang);
    if (!nullToAbsent || audioPath != null) {
      map['audio_path'] = Variable<String>(audioPath);
    }
    if (!nullToAbsent || clusterId != null) {
      map['cluster_id'] = Variable<int>(clusterId);
    }
    map['card_type'] = Variable<String>(cardType);
    if (!nullToAbsent || narrativeSceneId != null) {
      map['narrative_scene_id'] = Variable<int>(narrativeSceneId);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    return map;
  }

  CardsTableCompanion toCompanion(bool nullToAbsent) {
    return CardsTableCompanion(
      id: Value(id),
      targetLang: Value(targetLang),
      nativeLang: Value(nativeLang),
      audioPath: audioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioPath),
      clusterId: clusterId == null && nullToAbsent
          ? const Value.absent()
          : Value(clusterId),
      cardType: Value(cardType),
      narrativeSceneId: narrativeSceneId == null && nullToAbsent
          ? const Value.absent()
          : Value(narrativeSceneId),
      createdAt: Value(createdAt),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
    );
  }

  factory CardsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardsTableData(
      id: serializer.fromJson<int>(json['id']),
      targetLang: serializer.fromJson<String>(json['targetLang']),
      nativeLang: serializer.fromJson<String>(json['nativeLang']),
      audioPath: serializer.fromJson<String?>(json['audioPath']),
      clusterId: serializer.fromJson<int?>(json['clusterId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      narrativeSceneId: serializer.fromJson<int?>(json['narrativeSceneId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      metadataJson: serializer.fromJson<String?>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'targetLang': serializer.toJson<String>(targetLang),
      'nativeLang': serializer.toJson<String>(nativeLang),
      'audioPath': serializer.toJson<String?>(audioPath),
      'clusterId': serializer.toJson<int?>(clusterId),
      'cardType': serializer.toJson<String>(cardType),
      'narrativeSceneId': serializer.toJson<int?>(narrativeSceneId),
      'createdAt': serializer.toJson<int>(createdAt),
      'metadataJson': serializer.toJson<String?>(metadataJson),
    };
  }

  CardsTableData copyWith(
          {int? id,
          String? targetLang,
          String? nativeLang,
          Value<String?> audioPath = const Value.absent(),
          Value<int?> clusterId = const Value.absent(),
          String? cardType,
          Value<int?> narrativeSceneId = const Value.absent(),
          int? createdAt,
          Value<String?> metadataJson = const Value.absent()}) =>
      CardsTableData(
        id: id ?? this.id,
        targetLang: targetLang ?? this.targetLang,
        nativeLang: nativeLang ?? this.nativeLang,
        audioPath: audioPath.present ? audioPath.value : this.audioPath,
        clusterId: clusterId.present ? clusterId.value : this.clusterId,
        cardType: cardType ?? this.cardType,
        narrativeSceneId: narrativeSceneId.present
            ? narrativeSceneId.value
            : this.narrativeSceneId,
        createdAt: createdAt ?? this.createdAt,
        metadataJson:
            metadataJson.present ? metadataJson.value : this.metadataJson,
      );
  CardsTableData copyWithCompanion(CardsTableCompanion data) {
    return CardsTableData(
      id: data.id.present ? data.id.value : this.id,
      targetLang:
          data.targetLang.present ? data.targetLang.value : this.targetLang,
      nativeLang:
          data.nativeLang.present ? data.nativeLang.value : this.nativeLang,
      audioPath: data.audioPath.present ? data.audioPath.value : this.audioPath,
      clusterId: data.clusterId.present ? data.clusterId.value : this.clusterId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      narrativeSceneId: data.narrativeSceneId.present
          ? data.narrativeSceneId.value
          : this.narrativeSceneId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardsTableData(')
          ..write('id: $id, ')
          ..write('targetLang: $targetLang, ')
          ..write('nativeLang: $nativeLang, ')
          ..write('audioPath: $audioPath, ')
          ..write('clusterId: $clusterId, ')
          ..write('cardType: $cardType, ')
          ..write('narrativeSceneId: $narrativeSceneId, ')
          ..write('createdAt: $createdAt, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, targetLang, nativeLang, audioPath,
      clusterId, cardType, narrativeSceneId, createdAt, metadataJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardsTableData &&
          other.id == this.id &&
          other.targetLang == this.targetLang &&
          other.nativeLang == this.nativeLang &&
          other.audioPath == this.audioPath &&
          other.clusterId == this.clusterId &&
          other.cardType == this.cardType &&
          other.narrativeSceneId == this.narrativeSceneId &&
          other.createdAt == this.createdAt &&
          other.metadataJson == this.metadataJson);
}

class CardsTableCompanion extends UpdateCompanion<CardsTableData> {
  final Value<int> id;
  final Value<String> targetLang;
  final Value<String> nativeLang;
  final Value<String?> audioPath;
  final Value<int?> clusterId;
  final Value<String> cardType;
  final Value<int?> narrativeSceneId;
  final Value<int> createdAt;
  final Value<String?> metadataJson;
  const CardsTableCompanion({
    this.id = const Value.absent(),
    this.targetLang = const Value.absent(),
    this.nativeLang = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.clusterId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.narrativeSceneId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.metadataJson = const Value.absent(),
  });
  CardsTableCompanion.insert({
    this.id = const Value.absent(),
    required String targetLang,
    required String nativeLang,
    this.audioPath = const Value.absent(),
    this.clusterId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.narrativeSceneId = const Value.absent(),
    required int createdAt,
    this.metadataJson = const Value.absent(),
  })  : targetLang = Value(targetLang),
        nativeLang = Value(nativeLang),
        createdAt = Value(createdAt);
  static Insertable<CardsTableData> custom({
    Expression<int>? id,
    Expression<String>? targetLang,
    Expression<String>? nativeLang,
    Expression<String>? audioPath,
    Expression<int>? clusterId,
    Expression<String>? cardType,
    Expression<int>? narrativeSceneId,
    Expression<int>? createdAt,
    Expression<String>? metadataJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetLang != null) 'target_lang': targetLang,
      if (nativeLang != null) 'native_lang': nativeLang,
      if (audioPath != null) 'audio_path': audioPath,
      if (clusterId != null) 'cluster_id': clusterId,
      if (cardType != null) 'card_type': cardType,
      if (narrativeSceneId != null) 'narrative_scene_id': narrativeSceneId,
      if (createdAt != null) 'created_at': createdAt,
      if (metadataJson != null) 'metadata_json': metadataJson,
    });
  }

  CardsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? targetLang,
      Value<String>? nativeLang,
      Value<String?>? audioPath,
      Value<int?>? clusterId,
      Value<String>? cardType,
      Value<int?>? narrativeSceneId,
      Value<int>? createdAt,
      Value<String?>? metadataJson}) {
    return CardsTableCompanion(
      id: id ?? this.id,
      targetLang: targetLang ?? this.targetLang,
      nativeLang: nativeLang ?? this.nativeLang,
      audioPath: audioPath ?? this.audioPath,
      clusterId: clusterId ?? this.clusterId,
      cardType: cardType ?? this.cardType,
      narrativeSceneId: narrativeSceneId ?? this.narrativeSceneId,
      createdAt: createdAt ?? this.createdAt,
      metadataJson: metadataJson ?? this.metadataJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (targetLang.present) {
      map['target_lang'] = Variable<String>(targetLang.value);
    }
    if (nativeLang.present) {
      map['native_lang'] = Variable<String>(nativeLang.value);
    }
    if (audioPath.present) {
      map['audio_path'] = Variable<String>(audioPath.value);
    }
    if (clusterId.present) {
      map['cluster_id'] = Variable<int>(clusterId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (narrativeSceneId.present) {
      map['narrative_scene_id'] = Variable<int>(narrativeSceneId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsTableCompanion(')
          ..write('id: $id, ')
          ..write('targetLang: $targetLang, ')
          ..write('nativeLang: $nativeLang, ')
          ..write('audioPath: $audioPath, ')
          ..write('clusterId: $clusterId, ')
          ..write('cardType: $cardType, ')
          ..write('narrativeSceneId: $narrativeSceneId, ')
          ..write('createdAt: $createdAt, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }
}

class $SrsCardStateTableTable extends SrsCardStateTable
    with TableInfo<$SrsCardStateTableTable, SrsCardStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsCardStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
      'card_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cards (id)'));
  static const VerificationMeta _stabilityMeta =
      const VerificationMeta('stability');
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
      'stability', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.3));
  static const VerificationMeta _elapsedDaysMeta =
      const VerificationMeta('elapsedDays');
  @override
  late final GeneratedColumn<int> elapsedDays = GeneratedColumn<int>(
      'elapsed_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _scheduledDaysMeta =
      const VerificationMeta('scheduledDays');
  @override
  late final GeneratedColumn<int> scheduledDays = GeneratedColumn<int>(
      'scheduled_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
      'reps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
      'lapses', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('new'));
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<int> due = GeneratedColumn<int>(
      'due', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastReviewMeta =
      const VerificationMeta('lastReview');
  @override
  late final GeneratedColumn<int> lastReview = GeneratedColumn<int>(
      'last_review', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        cardId,
        stability,
        difficulty,
        elapsedDays,
        scheduledDays,
        reps,
        lapses,
        state,
        due,
        lastReview
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_card_state';
  @override
  VerificationContext validateIntegrity(
      Insertable<SrsCardStateTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    }
    if (data.containsKey('stability')) {
      context.handle(_stabilityMeta,
          stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    }
    if (data.containsKey('elapsed_days')) {
      context.handle(
          _elapsedDaysMeta,
          elapsedDays.isAcceptableOrUnknown(
              data['elapsed_days']!, _elapsedDaysMeta));
    }
    if (data.containsKey('scheduled_days')) {
      context.handle(
          _scheduledDaysMeta,
          scheduledDays.isAcceptableOrUnknown(
              data['scheduled_days']!, _scheduledDaysMeta));
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('lapses')) {
      context.handle(_lapsesMeta,
          lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta));
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('due')) {
      context.handle(
          _dueMeta, due.isAcceptableOrUnknown(data['due']!, _dueMeta));
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    if (data.containsKey('last_review')) {
      context.handle(
          _lastReviewMeta,
          lastReview.isAcceptableOrUnknown(
              data['last_review']!, _lastReviewMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardId};
  @override
  SrsCardStateTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsCardStateTableData(
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}card_id'])!,
      stability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stability'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}difficulty'])!,
      elapsedDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}elapsed_days'])!,
      scheduledDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}scheduled_days'])!,
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps'])!,
      lapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!,
      due: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}due'])!,
      lastReview: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_review']),
    );
  }

  @override
  $SrsCardStateTableTable createAlias(String alias) {
    return $SrsCardStateTableTable(attachedDatabase, alias);
  }
}

class SrsCardStateTableData extends DataClass
    implements Insertable<SrsCardStateTableData> {
  final int cardId;
  final double stability;
  final double difficulty;
  final int elapsedDays;
  final int scheduledDays;
  final int reps;
  final int lapses;
  final String state;
  final int due;
  final int? lastReview;
  const SrsCardStateTableData(
      {required this.cardId,
      required this.stability,
      required this.difficulty,
      required this.elapsedDays,
      required this.scheduledDays,
      required this.reps,
      required this.lapses,
      required this.state,
      required this.due,
      this.lastReview});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<int>(cardId);
    map['stability'] = Variable<double>(stability);
    map['difficulty'] = Variable<double>(difficulty);
    map['elapsed_days'] = Variable<int>(elapsedDays);
    map['scheduled_days'] = Variable<int>(scheduledDays);
    map['reps'] = Variable<int>(reps);
    map['lapses'] = Variable<int>(lapses);
    map['state'] = Variable<String>(state);
    map['due'] = Variable<int>(due);
    if (!nullToAbsent || lastReview != null) {
      map['last_review'] = Variable<int>(lastReview);
    }
    return map;
  }

  SrsCardStateTableCompanion toCompanion(bool nullToAbsent) {
    return SrsCardStateTableCompanion(
      cardId: Value(cardId),
      stability: Value(stability),
      difficulty: Value(difficulty),
      elapsedDays: Value(elapsedDays),
      scheduledDays: Value(scheduledDays),
      reps: Value(reps),
      lapses: Value(lapses),
      state: Value(state),
      due: Value(due),
      lastReview: lastReview == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReview),
    );
  }

  factory SrsCardStateTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsCardStateTableData(
      cardId: serializer.fromJson<int>(json['cardId']),
      stability: serializer.fromJson<double>(json['stability']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      elapsedDays: serializer.fromJson<int>(json['elapsedDays']),
      scheduledDays: serializer.fromJson<int>(json['scheduledDays']),
      reps: serializer.fromJson<int>(json['reps']),
      lapses: serializer.fromJson<int>(json['lapses']),
      state: serializer.fromJson<String>(json['state']),
      due: serializer.fromJson<int>(json['due']),
      lastReview: serializer.fromJson<int?>(json['lastReview']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<int>(cardId),
      'stability': serializer.toJson<double>(stability),
      'difficulty': serializer.toJson<double>(difficulty),
      'elapsedDays': serializer.toJson<int>(elapsedDays),
      'scheduledDays': serializer.toJson<int>(scheduledDays),
      'reps': serializer.toJson<int>(reps),
      'lapses': serializer.toJson<int>(lapses),
      'state': serializer.toJson<String>(state),
      'due': serializer.toJson<int>(due),
      'lastReview': serializer.toJson<int?>(lastReview),
    };
  }

  SrsCardStateTableData copyWith(
          {int? cardId,
          double? stability,
          double? difficulty,
          int? elapsedDays,
          int? scheduledDays,
          int? reps,
          int? lapses,
          String? state,
          int? due,
          Value<int?> lastReview = const Value.absent()}) =>
      SrsCardStateTableData(
        cardId: cardId ?? this.cardId,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        state: state ?? this.state,
        due: due ?? this.due,
        lastReview: lastReview.present ? lastReview.value : this.lastReview,
      );
  SrsCardStateTableData copyWithCompanion(SrsCardStateTableCompanion data) {
    return SrsCardStateTableData(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      elapsedDays:
          data.elapsedDays.present ? data.elapsedDays.value : this.elapsedDays,
      scheduledDays: data.scheduledDays.present
          ? data.scheduledDays.value
          : this.scheduledDays,
      reps: data.reps.present ? data.reps.value : this.reps,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      state: data.state.present ? data.state.value : this.state,
      due: data.due.present ? data.due.value : this.due,
      lastReview:
          data.lastReview.present ? data.lastReview.value : this.lastReview,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsCardStateTableData(')
          ..write('cardId: $cardId, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('state: $state, ')
          ..write('due: $due, ')
          ..write('lastReview: $lastReview')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, stability, difficulty, elapsedDays,
      scheduledDays, reps, lapses, state, due, lastReview);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsCardStateTableData &&
          other.cardId == this.cardId &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.elapsedDays == this.elapsedDays &&
          other.scheduledDays == this.scheduledDays &&
          other.reps == this.reps &&
          other.lapses == this.lapses &&
          other.state == this.state &&
          other.due == this.due &&
          other.lastReview == this.lastReview);
}

class SrsCardStateTableCompanion
    extends UpdateCompanion<SrsCardStateTableData> {
  final Value<int> cardId;
  final Value<double> stability;
  final Value<double> difficulty;
  final Value<int> elapsedDays;
  final Value<int> scheduledDays;
  final Value<int> reps;
  final Value<int> lapses;
  final Value<String> state;
  final Value<int> due;
  final Value<int?> lastReview;
  const SrsCardStateTableCompanion({
    this.cardId = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.state = const Value.absent(),
    this.due = const Value.absent(),
    this.lastReview = const Value.absent(),
  });
  SrsCardStateTableCompanion.insert({
    this.cardId = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.state = const Value.absent(),
    required int due,
    this.lastReview = const Value.absent(),
  }) : due = Value(due);
  static Insertable<SrsCardStateTableData> custom({
    Expression<int>? cardId,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<int>? elapsedDays,
    Expression<int>? scheduledDays,
    Expression<int>? reps,
    Expression<int>? lapses,
    Expression<String>? state,
    Expression<int>? due,
    Expression<int>? lastReview,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (elapsedDays != null) 'elapsed_days': elapsedDays,
      if (scheduledDays != null) 'scheduled_days': scheduledDays,
      if (reps != null) 'reps': reps,
      if (lapses != null) 'lapses': lapses,
      if (state != null) 'state': state,
      if (due != null) 'due': due,
      if (lastReview != null) 'last_review': lastReview,
    });
  }

  SrsCardStateTableCompanion copyWith(
      {Value<int>? cardId,
      Value<double>? stability,
      Value<double>? difficulty,
      Value<int>? elapsedDays,
      Value<int>? scheduledDays,
      Value<int>? reps,
      Value<int>? lapses,
      Value<String>? state,
      Value<int>? due,
      Value<int?>? lastReview}) {
    return SrsCardStateTableCompanion(
      cardId: cardId ?? this.cardId,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      elapsedDays: elapsedDays ?? this.elapsedDays,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      reps: reps ?? this.reps,
      lapses: lapses ?? this.lapses,
      state: state ?? this.state,
      due: due ?? this.due,
      lastReview: lastReview ?? this.lastReview,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (elapsedDays.present) {
      map['elapsed_days'] = Variable<int>(elapsedDays.value);
    }
    if (scheduledDays.present) {
      map['scheduled_days'] = Variable<int>(scheduledDays.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (due.present) {
      map['due'] = Variable<int>(due.value);
    }
    if (lastReview.present) {
      map['last_review'] = Variable<int>(lastReview.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsCardStateTableCompanion(')
          ..write('cardId: $cardId, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('state: $state, ')
          ..write('due: $due, ')
          ..write('lastReview: $lastReview')
          ..write(')'))
        .toString();
  }
}

class $SrsReviewLogTableTable extends SrsReviewLogTable
    with TableInfo<$SrsReviewLogTableTable, SrsReviewLogTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsReviewLogTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
      'card_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cards (id)'));
  static const VerificationMeta _reviewedAtMeta =
      const VerificationMeta('reviewedAt');
  @override
  late final GeneratedColumn<int> reviewedAt = GeneratedColumn<int>(
      'reviewed_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
      'rating', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scheduledDaysMeta =
      const VerificationMeta('scheduledDays');
  @override
  late final GeneratedColumn<int> scheduledDays = GeneratedColumn<int>(
      'scheduled_days', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _elapsedDaysMeta =
      const VerificationMeta('elapsedDays');
  @override
  late final GeneratedColumn<int> elapsedDays = GeneratedColumn<int>(
      'elapsed_days', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _stateBeforeMeta =
      const VerificationMeta('stateBefore');
  @override
  late final GeneratedColumn<String> stateBefore = GeneratedColumn<String>(
      'state_before', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateAfterMeta =
      const VerificationMeta('stateAfter');
  @override
  late final GeneratedColumn<String> stateAfter = GeneratedColumn<String>(
      'state_after', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cardId,
        reviewedAt,
        rating,
        scheduledDays,
        elapsedDays,
        stateBefore,
        stateAfter
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_review_log';
  @override
  VerificationContext validateIntegrity(
      Insertable<SrsReviewLogTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
          _reviewedAtMeta,
          reviewedAt.isAcceptableOrUnknown(
              data['reviewed_at']!, _reviewedAtMeta));
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('scheduled_days')) {
      context.handle(
          _scheduledDaysMeta,
          scheduledDays.isAcceptableOrUnknown(
              data['scheduled_days']!, _scheduledDaysMeta));
    } else if (isInserting) {
      context.missing(_scheduledDaysMeta);
    }
    if (data.containsKey('elapsed_days')) {
      context.handle(
          _elapsedDaysMeta,
          elapsedDays.isAcceptableOrUnknown(
              data['elapsed_days']!, _elapsedDaysMeta));
    } else if (isInserting) {
      context.missing(_elapsedDaysMeta);
    }
    if (data.containsKey('state_before')) {
      context.handle(
          _stateBeforeMeta,
          stateBefore.isAcceptableOrUnknown(
              data['state_before']!, _stateBeforeMeta));
    } else if (isInserting) {
      context.missing(_stateBeforeMeta);
    }
    if (data.containsKey('state_after')) {
      context.handle(
          _stateAfterMeta,
          stateAfter.isAcceptableOrUnknown(
              data['state_after']!, _stateAfterMeta));
    } else if (isInserting) {
      context.missing(_stateAfterMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SrsReviewLogTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsReviewLogTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}card_id'])!,
      reviewedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reviewed_at'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating'])!,
      scheduledDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}scheduled_days'])!,
      elapsedDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}elapsed_days'])!,
      stateBefore: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state_before'])!,
      stateAfter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state_after'])!,
    );
  }

  @override
  $SrsReviewLogTableTable createAlias(String alias) {
    return $SrsReviewLogTableTable(attachedDatabase, alias);
  }
}

class SrsReviewLogTableData extends DataClass
    implements Insertable<SrsReviewLogTableData> {
  final int id;
  final int cardId;
  final int reviewedAt;
  final int rating;
  final int scheduledDays;
  final int elapsedDays;
  final String stateBefore;
  final String stateAfter;
  const SrsReviewLogTableData(
      {required this.id,
      required this.cardId,
      required this.reviewedAt,
      required this.rating,
      required this.scheduledDays,
      required this.elapsedDays,
      required this.stateBefore,
      required this.stateAfter});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card_id'] = Variable<int>(cardId);
    map['reviewed_at'] = Variable<int>(reviewedAt);
    map['rating'] = Variable<int>(rating);
    map['scheduled_days'] = Variable<int>(scheduledDays);
    map['elapsed_days'] = Variable<int>(elapsedDays);
    map['state_before'] = Variable<String>(stateBefore);
    map['state_after'] = Variable<String>(stateAfter);
    return map;
  }

  SrsReviewLogTableCompanion toCompanion(bool nullToAbsent) {
    return SrsReviewLogTableCompanion(
      id: Value(id),
      cardId: Value(cardId),
      reviewedAt: Value(reviewedAt),
      rating: Value(rating),
      scheduledDays: Value(scheduledDays),
      elapsedDays: Value(elapsedDays),
      stateBefore: Value(stateBefore),
      stateAfter: Value(stateAfter),
    );
  }

  factory SrsReviewLogTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsReviewLogTableData(
      id: serializer.fromJson<int>(json['id']),
      cardId: serializer.fromJson<int>(json['cardId']),
      reviewedAt: serializer.fromJson<int>(json['reviewedAt']),
      rating: serializer.fromJson<int>(json['rating']),
      scheduledDays: serializer.fromJson<int>(json['scheduledDays']),
      elapsedDays: serializer.fromJson<int>(json['elapsedDays']),
      stateBefore: serializer.fromJson<String>(json['stateBefore']),
      stateAfter: serializer.fromJson<String>(json['stateAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cardId': serializer.toJson<int>(cardId),
      'reviewedAt': serializer.toJson<int>(reviewedAt),
      'rating': serializer.toJson<int>(rating),
      'scheduledDays': serializer.toJson<int>(scheduledDays),
      'elapsedDays': serializer.toJson<int>(elapsedDays),
      'stateBefore': serializer.toJson<String>(stateBefore),
      'stateAfter': serializer.toJson<String>(stateAfter),
    };
  }

  SrsReviewLogTableData copyWith(
          {int? id,
          int? cardId,
          int? reviewedAt,
          int? rating,
          int? scheduledDays,
          int? elapsedDays,
          String? stateBefore,
          String? stateAfter}) =>
      SrsReviewLogTableData(
        id: id ?? this.id,
        cardId: cardId ?? this.cardId,
        reviewedAt: reviewedAt ?? this.reviewedAt,
        rating: rating ?? this.rating,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        stateBefore: stateBefore ?? this.stateBefore,
        stateAfter: stateAfter ?? this.stateAfter,
      );
  SrsReviewLogTableData copyWithCompanion(SrsReviewLogTableCompanion data) {
    return SrsReviewLogTableData(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      reviewedAt:
          data.reviewedAt.present ? data.reviewedAt.value : this.reviewedAt,
      rating: data.rating.present ? data.rating.value : this.rating,
      scheduledDays: data.scheduledDays.present
          ? data.scheduledDays.value
          : this.scheduledDays,
      elapsedDays:
          data.elapsedDays.present ? data.elapsedDays.value : this.elapsedDays,
      stateBefore:
          data.stateBefore.present ? data.stateBefore.value : this.stateBefore,
      stateAfter:
          data.stateAfter.present ? data.stateAfter.value : this.stateAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsReviewLogTableData(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('stateBefore: $stateBefore, ')
          ..write('stateAfter: $stateAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cardId, reviewedAt, rating, scheduledDays,
      elapsedDays, stateBefore, stateAfter);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsReviewLogTableData &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.reviewedAt == this.reviewedAt &&
          other.rating == this.rating &&
          other.scheduledDays == this.scheduledDays &&
          other.elapsedDays == this.elapsedDays &&
          other.stateBefore == this.stateBefore &&
          other.stateAfter == this.stateAfter);
}

class SrsReviewLogTableCompanion
    extends UpdateCompanion<SrsReviewLogTableData> {
  final Value<int> id;
  final Value<int> cardId;
  final Value<int> reviewedAt;
  final Value<int> rating;
  final Value<int> scheduledDays;
  final Value<int> elapsedDays;
  final Value<String> stateBefore;
  final Value<String> stateAfter;
  const SrsReviewLogTableCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rating = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.stateBefore = const Value.absent(),
    this.stateAfter = const Value.absent(),
  });
  SrsReviewLogTableCompanion.insert({
    this.id = const Value.absent(),
    required int cardId,
    required int reviewedAt,
    required int rating,
    required int scheduledDays,
    required int elapsedDays,
    required String stateBefore,
    required String stateAfter,
  })  : cardId = Value(cardId),
        reviewedAt = Value(reviewedAt),
        rating = Value(rating),
        scheduledDays = Value(scheduledDays),
        elapsedDays = Value(elapsedDays),
        stateBefore = Value(stateBefore),
        stateAfter = Value(stateAfter);
  static Insertable<SrsReviewLogTableData> custom({
    Expression<int>? id,
    Expression<int>? cardId,
    Expression<int>? reviewedAt,
    Expression<int>? rating,
    Expression<int>? scheduledDays,
    Expression<int>? elapsedDays,
    Expression<String>? stateBefore,
    Expression<String>? stateAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rating != null) 'rating': rating,
      if (scheduledDays != null) 'scheduled_days': scheduledDays,
      if (elapsedDays != null) 'elapsed_days': elapsedDays,
      if (stateBefore != null) 'state_before': stateBefore,
      if (stateAfter != null) 'state_after': stateAfter,
    });
  }

  SrsReviewLogTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? cardId,
      Value<int>? reviewedAt,
      Value<int>? rating,
      Value<int>? scheduledDays,
      Value<int>? elapsedDays,
      Value<String>? stateBefore,
      Value<String>? stateAfter}) {
    return SrsReviewLogTableCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rating: rating ?? this.rating,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      elapsedDays: elapsedDays ?? this.elapsedDays,
      stateBefore: stateBefore ?? this.stateBefore,
      stateAfter: stateAfter ?? this.stateAfter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<int>(reviewedAt.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (scheduledDays.present) {
      map['scheduled_days'] = Variable<int>(scheduledDays.value);
    }
    if (elapsedDays.present) {
      map['elapsed_days'] = Variable<int>(elapsedDays.value);
    }
    if (stateBefore.present) {
      map['state_before'] = Variable<String>(stateBefore.value);
    }
    if (stateAfter.present) {
      map['state_after'] = Variable<String>(stateAfter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsReviewLogTableCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('stateBefore: $stateBefore, ')
          ..write('stateAfter: $stateAfter')
          ..write(')'))
        .toString();
  }
}

class $FsrsGlobalParamsTableTable extends FsrsGlobalParamsTable
    with TableInfo<$FsrsGlobalParamsTableTable, FsrsGlobalParamsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FsrsGlobalParamsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _w0Meta = const VerificationMeta('w0');
  @override
  late final GeneratedColumn<double> w0 = GeneratedColumn<double>(
      'w0', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.4072));
  static const VerificationMeta _w1Meta = const VerificationMeta('w1');
  @override
  late final GeneratedColumn<double> w1 = GeneratedColumn<double>(
      'w1', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.1829));
  static const VerificationMeta _w2Meta = const VerificationMeta('w2');
  @override
  late final GeneratedColumn<double> w2 = GeneratedColumn<double>(
      'w2', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(3.1262));
  static const VerificationMeta _w3Meta = const VerificationMeta('w3');
  @override
  late final GeneratedColumn<double> w3 = GeneratedColumn<double>(
      'w3', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(15.4722));
  static const VerificationMeta _w4Meta = const VerificationMeta('w4');
  @override
  late final GeneratedColumn<double> w4 = GeneratedColumn<double>(
      'w4', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(7.2102));
  static const VerificationMeta _w5Meta = const VerificationMeta('w5');
  @override
  late final GeneratedColumn<double> w5 = GeneratedColumn<double>(
      'w5', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.5316));
  static const VerificationMeta _w6Meta = const VerificationMeta('w6');
  @override
  late final GeneratedColumn<double> w6 = GeneratedColumn<double>(
      'w6', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.0651));
  static const VerificationMeta _w7Meta = const VerificationMeta('w7');
  @override
  late final GeneratedColumn<double> w7 = GeneratedColumn<double>(
      'w7', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0589));
  static const VerificationMeta _w8Meta = const VerificationMeta('w8');
  @override
  late final GeneratedColumn<double> w8 = GeneratedColumn<double>(
      'w8', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.5330));
  static const VerificationMeta _w9Meta = const VerificationMeta('w9');
  @override
  late final GeneratedColumn<double> w9 = GeneratedColumn<double>(
      'w9', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.1544));
  static const VerificationMeta _w10Meta = const VerificationMeta('w10');
  @override
  late final GeneratedColumn<double> w10 = GeneratedColumn<double>(
      'w10', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.0071));
  static const VerificationMeta _w11Meta = const VerificationMeta('w11');
  @override
  late final GeneratedColumn<double> w11 = GeneratedColumn<double>(
      'w11', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.9395));
  static const VerificationMeta _w12Meta = const VerificationMeta('w12');
  @override
  late final GeneratedColumn<double> w12 = GeneratedColumn<double>(
      'w12', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.1100));
  static const VerificationMeta _w13Meta = const VerificationMeta('w13');
  @override
  late final GeneratedColumn<double> w13 = GeneratedColumn<double>(
      'w13', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.2900));
  static const VerificationMeta _w14Meta = const VerificationMeta('w14');
  @override
  late final GeneratedColumn<double> w14 = GeneratedColumn<double>(
      'w14', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(2.2700));
  static const VerificationMeta _w15Meta = const VerificationMeta('w15');
  @override
  late final GeneratedColumn<double> w15 = GeneratedColumn<double>(
      'w15', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0000));
  static const VerificationMeta _w16Meta = const VerificationMeta('w16');
  @override
  late final GeneratedColumn<double> w16 = GeneratedColumn<double>(
      'w16', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(2.9898));
  static const VerificationMeta _w17Meta = const VerificationMeta('w17');
  @override
  late final GeneratedColumn<double> w17 = GeneratedColumn<double>(
      'w17', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.5100));
  static const VerificationMeta _w18Meta = const VerificationMeta('w18');
  @override
  late final GeneratedColumn<double> w18 = GeneratedColumn<double>(
      'w18', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.4300));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        w0,
        w1,
        w2,
        w3,
        w4,
        w5,
        w6,
        w7,
        w8,
        w9,
        w10,
        w11,
        w12,
        w13,
        w14,
        w15,
        w16,
        w17,
        w18,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fsrs_global_params';
  @override
  VerificationContext validateIntegrity(
      Insertable<FsrsGlobalParamsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('w0')) {
      context.handle(_w0Meta, w0.isAcceptableOrUnknown(data['w0']!, _w0Meta));
    }
    if (data.containsKey('w1')) {
      context.handle(_w1Meta, w1.isAcceptableOrUnknown(data['w1']!, _w1Meta));
    }
    if (data.containsKey('w2')) {
      context.handle(_w2Meta, w2.isAcceptableOrUnknown(data['w2']!, _w2Meta));
    }
    if (data.containsKey('w3')) {
      context.handle(_w3Meta, w3.isAcceptableOrUnknown(data['w3']!, _w3Meta));
    }
    if (data.containsKey('w4')) {
      context.handle(_w4Meta, w4.isAcceptableOrUnknown(data['w4']!, _w4Meta));
    }
    if (data.containsKey('w5')) {
      context.handle(_w5Meta, w5.isAcceptableOrUnknown(data['w5']!, _w5Meta));
    }
    if (data.containsKey('w6')) {
      context.handle(_w6Meta, w6.isAcceptableOrUnknown(data['w6']!, _w6Meta));
    }
    if (data.containsKey('w7')) {
      context.handle(_w7Meta, w7.isAcceptableOrUnknown(data['w7']!, _w7Meta));
    }
    if (data.containsKey('w8')) {
      context.handle(_w8Meta, w8.isAcceptableOrUnknown(data['w8']!, _w8Meta));
    }
    if (data.containsKey('w9')) {
      context.handle(_w9Meta, w9.isAcceptableOrUnknown(data['w9']!, _w9Meta));
    }
    if (data.containsKey('w10')) {
      context.handle(
          _w10Meta, w10.isAcceptableOrUnknown(data['w10']!, _w10Meta));
    }
    if (data.containsKey('w11')) {
      context.handle(
          _w11Meta, w11.isAcceptableOrUnknown(data['w11']!, _w11Meta));
    }
    if (data.containsKey('w12')) {
      context.handle(
          _w12Meta, w12.isAcceptableOrUnknown(data['w12']!, _w12Meta));
    }
    if (data.containsKey('w13')) {
      context.handle(
          _w13Meta, w13.isAcceptableOrUnknown(data['w13']!, _w13Meta));
    }
    if (data.containsKey('w14')) {
      context.handle(
          _w14Meta, w14.isAcceptableOrUnknown(data['w14']!, _w14Meta));
    }
    if (data.containsKey('w15')) {
      context.handle(
          _w15Meta, w15.isAcceptableOrUnknown(data['w15']!, _w15Meta));
    }
    if (data.containsKey('w16')) {
      context.handle(
          _w16Meta, w16.isAcceptableOrUnknown(data['w16']!, _w16Meta));
    }
    if (data.containsKey('w17')) {
      context.handle(
          _w17Meta, w17.isAcceptableOrUnknown(data['w17']!, _w17Meta));
    }
    if (data.containsKey('w18')) {
      context.handle(
          _w18Meta, w18.isAcceptableOrUnknown(data['w18']!, _w18Meta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FsrsGlobalParamsTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FsrsGlobalParamsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      w0: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w0'])!,
      w1: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w1'])!,
      w2: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w2'])!,
      w3: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w3'])!,
      w4: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w4'])!,
      w5: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w5'])!,
      w6: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w6'])!,
      w7: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w7'])!,
      w8: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w8'])!,
      w9: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w9'])!,
      w10: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w10'])!,
      w11: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w11'])!,
      w12: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w12'])!,
      w13: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w13'])!,
      w14: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w14'])!,
      w15: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w15'])!,
      w16: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w16'])!,
      w17: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w17'])!,
      w18: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}w18'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $FsrsGlobalParamsTableTable createAlias(String alias) {
    return $FsrsGlobalParamsTableTable(attachedDatabase, alias);
  }
}

class FsrsGlobalParamsTableData extends DataClass
    implements Insertable<FsrsGlobalParamsTableData> {
  final int id;
  final double w0;
  final double w1;
  final double w2;
  final double w3;
  final double w4;
  final double w5;
  final double w6;
  final double w7;
  final double w8;
  final double w9;
  final double w10;
  final double w11;
  final double w12;
  final double w13;
  final double w14;
  final double w15;
  final double w16;
  final double w17;
  final double w18;
  final int updatedAt;
  const FsrsGlobalParamsTableData(
      {required this.id,
      required this.w0,
      required this.w1,
      required this.w2,
      required this.w3,
      required this.w4,
      required this.w5,
      required this.w6,
      required this.w7,
      required this.w8,
      required this.w9,
      required this.w10,
      required this.w11,
      required this.w12,
      required this.w13,
      required this.w14,
      required this.w15,
      required this.w16,
      required this.w17,
      required this.w18,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['w0'] = Variable<double>(w0);
    map['w1'] = Variable<double>(w1);
    map['w2'] = Variable<double>(w2);
    map['w3'] = Variable<double>(w3);
    map['w4'] = Variable<double>(w4);
    map['w5'] = Variable<double>(w5);
    map['w6'] = Variable<double>(w6);
    map['w7'] = Variable<double>(w7);
    map['w8'] = Variable<double>(w8);
    map['w9'] = Variable<double>(w9);
    map['w10'] = Variable<double>(w10);
    map['w11'] = Variable<double>(w11);
    map['w12'] = Variable<double>(w12);
    map['w13'] = Variable<double>(w13);
    map['w14'] = Variable<double>(w14);
    map['w15'] = Variable<double>(w15);
    map['w16'] = Variable<double>(w16);
    map['w17'] = Variable<double>(w17);
    map['w18'] = Variable<double>(w18);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FsrsGlobalParamsTableCompanion toCompanion(bool nullToAbsent) {
    return FsrsGlobalParamsTableCompanion(
      id: Value(id),
      w0: Value(w0),
      w1: Value(w1),
      w2: Value(w2),
      w3: Value(w3),
      w4: Value(w4),
      w5: Value(w5),
      w6: Value(w6),
      w7: Value(w7),
      w8: Value(w8),
      w9: Value(w9),
      w10: Value(w10),
      w11: Value(w11),
      w12: Value(w12),
      w13: Value(w13),
      w14: Value(w14),
      w15: Value(w15),
      w16: Value(w16),
      w17: Value(w17),
      w18: Value(w18),
      updatedAt: Value(updatedAt),
    );
  }

  factory FsrsGlobalParamsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FsrsGlobalParamsTableData(
      id: serializer.fromJson<int>(json['id']),
      w0: serializer.fromJson<double>(json['w0']),
      w1: serializer.fromJson<double>(json['w1']),
      w2: serializer.fromJson<double>(json['w2']),
      w3: serializer.fromJson<double>(json['w3']),
      w4: serializer.fromJson<double>(json['w4']),
      w5: serializer.fromJson<double>(json['w5']),
      w6: serializer.fromJson<double>(json['w6']),
      w7: serializer.fromJson<double>(json['w7']),
      w8: serializer.fromJson<double>(json['w8']),
      w9: serializer.fromJson<double>(json['w9']),
      w10: serializer.fromJson<double>(json['w10']),
      w11: serializer.fromJson<double>(json['w11']),
      w12: serializer.fromJson<double>(json['w12']),
      w13: serializer.fromJson<double>(json['w13']),
      w14: serializer.fromJson<double>(json['w14']),
      w15: serializer.fromJson<double>(json['w15']),
      w16: serializer.fromJson<double>(json['w16']),
      w17: serializer.fromJson<double>(json['w17']),
      w18: serializer.fromJson<double>(json['w18']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'w0': serializer.toJson<double>(w0),
      'w1': serializer.toJson<double>(w1),
      'w2': serializer.toJson<double>(w2),
      'w3': serializer.toJson<double>(w3),
      'w4': serializer.toJson<double>(w4),
      'w5': serializer.toJson<double>(w5),
      'w6': serializer.toJson<double>(w6),
      'w7': serializer.toJson<double>(w7),
      'w8': serializer.toJson<double>(w8),
      'w9': serializer.toJson<double>(w9),
      'w10': serializer.toJson<double>(w10),
      'w11': serializer.toJson<double>(w11),
      'w12': serializer.toJson<double>(w12),
      'w13': serializer.toJson<double>(w13),
      'w14': serializer.toJson<double>(w14),
      'w15': serializer.toJson<double>(w15),
      'w16': serializer.toJson<double>(w16),
      'w17': serializer.toJson<double>(w17),
      'w18': serializer.toJson<double>(w18),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  FsrsGlobalParamsTableData copyWith(
          {int? id,
          double? w0,
          double? w1,
          double? w2,
          double? w3,
          double? w4,
          double? w5,
          double? w6,
          double? w7,
          double? w8,
          double? w9,
          double? w10,
          double? w11,
          double? w12,
          double? w13,
          double? w14,
          double? w15,
          double? w16,
          double? w17,
          double? w18,
          int? updatedAt}) =>
      FsrsGlobalParamsTableData(
        id: id ?? this.id,
        w0: w0 ?? this.w0,
        w1: w1 ?? this.w1,
        w2: w2 ?? this.w2,
        w3: w3 ?? this.w3,
        w4: w4 ?? this.w4,
        w5: w5 ?? this.w5,
        w6: w6 ?? this.w6,
        w7: w7 ?? this.w7,
        w8: w8 ?? this.w8,
        w9: w9 ?? this.w9,
        w10: w10 ?? this.w10,
        w11: w11 ?? this.w11,
        w12: w12 ?? this.w12,
        w13: w13 ?? this.w13,
        w14: w14 ?? this.w14,
        w15: w15 ?? this.w15,
        w16: w16 ?? this.w16,
        w17: w17 ?? this.w17,
        w18: w18 ?? this.w18,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  FsrsGlobalParamsTableData copyWithCompanion(
      FsrsGlobalParamsTableCompanion data) {
    return FsrsGlobalParamsTableData(
      id: data.id.present ? data.id.value : this.id,
      w0: data.w0.present ? data.w0.value : this.w0,
      w1: data.w1.present ? data.w1.value : this.w1,
      w2: data.w2.present ? data.w2.value : this.w2,
      w3: data.w3.present ? data.w3.value : this.w3,
      w4: data.w4.present ? data.w4.value : this.w4,
      w5: data.w5.present ? data.w5.value : this.w5,
      w6: data.w6.present ? data.w6.value : this.w6,
      w7: data.w7.present ? data.w7.value : this.w7,
      w8: data.w8.present ? data.w8.value : this.w8,
      w9: data.w9.present ? data.w9.value : this.w9,
      w10: data.w10.present ? data.w10.value : this.w10,
      w11: data.w11.present ? data.w11.value : this.w11,
      w12: data.w12.present ? data.w12.value : this.w12,
      w13: data.w13.present ? data.w13.value : this.w13,
      w14: data.w14.present ? data.w14.value : this.w14,
      w15: data.w15.present ? data.w15.value : this.w15,
      w16: data.w16.present ? data.w16.value : this.w16,
      w17: data.w17.present ? data.w17.value : this.w17,
      w18: data.w18.present ? data.w18.value : this.w18,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FsrsGlobalParamsTableData(')
          ..write('id: $id, ')
          ..write('w0: $w0, ')
          ..write('w1: $w1, ')
          ..write('w2: $w2, ')
          ..write('w3: $w3, ')
          ..write('w4: $w4, ')
          ..write('w5: $w5, ')
          ..write('w6: $w6, ')
          ..write('w7: $w7, ')
          ..write('w8: $w8, ')
          ..write('w9: $w9, ')
          ..write('w10: $w10, ')
          ..write('w11: $w11, ')
          ..write('w12: $w12, ')
          ..write('w13: $w13, ')
          ..write('w14: $w14, ')
          ..write('w15: $w15, ')
          ..write('w16: $w16, ')
          ..write('w17: $w17, ')
          ..write('w18: $w18, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        w0,
        w1,
        w2,
        w3,
        w4,
        w5,
        w6,
        w7,
        w8,
        w9,
        w10,
        w11,
        w12,
        w13,
        w14,
        w15,
        w16,
        w17,
        w18,
        updatedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FsrsGlobalParamsTableData &&
          other.id == this.id &&
          other.w0 == this.w0 &&
          other.w1 == this.w1 &&
          other.w2 == this.w2 &&
          other.w3 == this.w3 &&
          other.w4 == this.w4 &&
          other.w5 == this.w5 &&
          other.w6 == this.w6 &&
          other.w7 == this.w7 &&
          other.w8 == this.w8 &&
          other.w9 == this.w9 &&
          other.w10 == this.w10 &&
          other.w11 == this.w11 &&
          other.w12 == this.w12 &&
          other.w13 == this.w13 &&
          other.w14 == this.w14 &&
          other.w15 == this.w15 &&
          other.w16 == this.w16 &&
          other.w17 == this.w17 &&
          other.w18 == this.w18 &&
          other.updatedAt == this.updatedAt);
}

class FsrsGlobalParamsTableCompanion
    extends UpdateCompanion<FsrsGlobalParamsTableData> {
  final Value<int> id;
  final Value<double> w0;
  final Value<double> w1;
  final Value<double> w2;
  final Value<double> w3;
  final Value<double> w4;
  final Value<double> w5;
  final Value<double> w6;
  final Value<double> w7;
  final Value<double> w8;
  final Value<double> w9;
  final Value<double> w10;
  final Value<double> w11;
  final Value<double> w12;
  final Value<double> w13;
  final Value<double> w14;
  final Value<double> w15;
  final Value<double> w16;
  final Value<double> w17;
  final Value<double> w18;
  final Value<int> updatedAt;
  const FsrsGlobalParamsTableCompanion({
    this.id = const Value.absent(),
    this.w0 = const Value.absent(),
    this.w1 = const Value.absent(),
    this.w2 = const Value.absent(),
    this.w3 = const Value.absent(),
    this.w4 = const Value.absent(),
    this.w5 = const Value.absent(),
    this.w6 = const Value.absent(),
    this.w7 = const Value.absent(),
    this.w8 = const Value.absent(),
    this.w9 = const Value.absent(),
    this.w10 = const Value.absent(),
    this.w11 = const Value.absent(),
    this.w12 = const Value.absent(),
    this.w13 = const Value.absent(),
    this.w14 = const Value.absent(),
    this.w15 = const Value.absent(),
    this.w16 = const Value.absent(),
    this.w17 = const Value.absent(),
    this.w18 = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FsrsGlobalParamsTableCompanion.insert({
    this.id = const Value.absent(),
    this.w0 = const Value.absent(),
    this.w1 = const Value.absent(),
    this.w2 = const Value.absent(),
    this.w3 = const Value.absent(),
    this.w4 = const Value.absent(),
    this.w5 = const Value.absent(),
    this.w6 = const Value.absent(),
    this.w7 = const Value.absent(),
    this.w8 = const Value.absent(),
    this.w9 = const Value.absent(),
    this.w10 = const Value.absent(),
    this.w11 = const Value.absent(),
    this.w12 = const Value.absent(),
    this.w13 = const Value.absent(),
    this.w14 = const Value.absent(),
    this.w15 = const Value.absent(),
    this.w16 = const Value.absent(),
    this.w17 = const Value.absent(),
    this.w18 = const Value.absent(),
    required int updatedAt,
  }) : updatedAt = Value(updatedAt);
  static Insertable<FsrsGlobalParamsTableData> custom({
    Expression<int>? id,
    Expression<double>? w0,
    Expression<double>? w1,
    Expression<double>? w2,
    Expression<double>? w3,
    Expression<double>? w4,
    Expression<double>? w5,
    Expression<double>? w6,
    Expression<double>? w7,
    Expression<double>? w8,
    Expression<double>? w9,
    Expression<double>? w10,
    Expression<double>? w11,
    Expression<double>? w12,
    Expression<double>? w13,
    Expression<double>? w14,
    Expression<double>? w15,
    Expression<double>? w16,
    Expression<double>? w17,
    Expression<double>? w18,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (w0 != null) 'w0': w0,
      if (w1 != null) 'w1': w1,
      if (w2 != null) 'w2': w2,
      if (w3 != null) 'w3': w3,
      if (w4 != null) 'w4': w4,
      if (w5 != null) 'w5': w5,
      if (w6 != null) 'w6': w6,
      if (w7 != null) 'w7': w7,
      if (w8 != null) 'w8': w8,
      if (w9 != null) 'w9': w9,
      if (w10 != null) 'w10': w10,
      if (w11 != null) 'w11': w11,
      if (w12 != null) 'w12': w12,
      if (w13 != null) 'w13': w13,
      if (w14 != null) 'w14': w14,
      if (w15 != null) 'w15': w15,
      if (w16 != null) 'w16': w16,
      if (w17 != null) 'w17': w17,
      if (w18 != null) 'w18': w18,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FsrsGlobalParamsTableCompanion copyWith(
      {Value<int>? id,
      Value<double>? w0,
      Value<double>? w1,
      Value<double>? w2,
      Value<double>? w3,
      Value<double>? w4,
      Value<double>? w5,
      Value<double>? w6,
      Value<double>? w7,
      Value<double>? w8,
      Value<double>? w9,
      Value<double>? w10,
      Value<double>? w11,
      Value<double>? w12,
      Value<double>? w13,
      Value<double>? w14,
      Value<double>? w15,
      Value<double>? w16,
      Value<double>? w17,
      Value<double>? w18,
      Value<int>? updatedAt}) {
    return FsrsGlobalParamsTableCompanion(
      id: id ?? this.id,
      w0: w0 ?? this.w0,
      w1: w1 ?? this.w1,
      w2: w2 ?? this.w2,
      w3: w3 ?? this.w3,
      w4: w4 ?? this.w4,
      w5: w5 ?? this.w5,
      w6: w6 ?? this.w6,
      w7: w7 ?? this.w7,
      w8: w8 ?? this.w8,
      w9: w9 ?? this.w9,
      w10: w10 ?? this.w10,
      w11: w11 ?? this.w11,
      w12: w12 ?? this.w12,
      w13: w13 ?? this.w13,
      w14: w14 ?? this.w14,
      w15: w15 ?? this.w15,
      w16: w16 ?? this.w16,
      w17: w17 ?? this.w17,
      w18: w18 ?? this.w18,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (w0.present) {
      map['w0'] = Variable<double>(w0.value);
    }
    if (w1.present) {
      map['w1'] = Variable<double>(w1.value);
    }
    if (w2.present) {
      map['w2'] = Variable<double>(w2.value);
    }
    if (w3.present) {
      map['w3'] = Variable<double>(w3.value);
    }
    if (w4.present) {
      map['w4'] = Variable<double>(w4.value);
    }
    if (w5.present) {
      map['w5'] = Variable<double>(w5.value);
    }
    if (w6.present) {
      map['w6'] = Variable<double>(w6.value);
    }
    if (w7.present) {
      map['w7'] = Variable<double>(w7.value);
    }
    if (w8.present) {
      map['w8'] = Variable<double>(w8.value);
    }
    if (w9.present) {
      map['w9'] = Variable<double>(w9.value);
    }
    if (w10.present) {
      map['w10'] = Variable<double>(w10.value);
    }
    if (w11.present) {
      map['w11'] = Variable<double>(w11.value);
    }
    if (w12.present) {
      map['w12'] = Variable<double>(w12.value);
    }
    if (w13.present) {
      map['w13'] = Variable<double>(w13.value);
    }
    if (w14.present) {
      map['w14'] = Variable<double>(w14.value);
    }
    if (w15.present) {
      map['w15'] = Variable<double>(w15.value);
    }
    if (w16.present) {
      map['w16'] = Variable<double>(w16.value);
    }
    if (w17.present) {
      map['w17'] = Variable<double>(w17.value);
    }
    if (w18.present) {
      map['w18'] = Variable<double>(w18.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FsrsGlobalParamsTableCompanion(')
          ..write('id: $id, ')
          ..write('w0: $w0, ')
          ..write('w1: $w1, ')
          ..write('w2: $w2, ')
          ..write('w3: $w3, ')
          ..write('w4: $w4, ')
          ..write('w5: $w5, ')
          ..write('w6: $w6, ')
          ..write('w7: $w7, ')
          ..write('w8: $w8, ')
          ..write('w9: $w9, ')
          ..write('w10: $w10, ')
          ..write('w11: $w11, ')
          ..write('w12: $w12, ')
          ..write('w13: $w13, ')
          ..write('w14: $w14, ')
          ..write('w15: $w15, ')
          ..write('w16: $w16, ')
          ..write('w17: $w17, ')
          ..write('w18: $w18, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $KgNodesTableTable extends KgNodesTable
    with TableInfo<$KgNodesTableTable, KgNodesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KgNodesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _conceptTypeMeta =
      const VerificationMeta('conceptType');
  @override
  late final GeneratedColumn<String> conceptType = GeneratedColumn<String>(
      'concept_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conceptKeyMeta =
      const VerificationMeta('conceptKey');
  @override
  late final GeneratedColumn<String> conceptKey = GeneratedColumn<String>(
      'concept_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _proficiencyMeta =
      const VerificationMeta('proficiency');
  @override
  late final GeneratedColumn<double> proficiency = GeneratedColumn<double>(
      'proficiency', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _lastPracticedMeta =
      const VerificationMeta('lastPracticed');
  @override
  late final GeneratedColumn<int> lastPracticed = GeneratedColumn<int>(
      'last_practiced', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, conceptType, conceptKey, label, proficiency, lastPracticed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kg_nodes';
  @override
  VerificationContext validateIntegrity(Insertable<KgNodesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('concept_type')) {
      context.handle(
          _conceptTypeMeta,
          conceptType.isAcceptableOrUnknown(
              data['concept_type']!, _conceptTypeMeta));
    } else if (isInserting) {
      context.missing(_conceptTypeMeta);
    }
    if (data.containsKey('concept_key')) {
      context.handle(
          _conceptKeyMeta,
          conceptKey.isAcceptableOrUnknown(
              data['concept_key']!, _conceptKeyMeta));
    } else if (isInserting) {
      context.missing(_conceptKeyMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('proficiency')) {
      context.handle(
          _proficiencyMeta,
          proficiency.isAcceptableOrUnknown(
              data['proficiency']!, _proficiencyMeta));
    }
    if (data.containsKey('last_practiced')) {
      context.handle(
          _lastPracticedMeta,
          lastPracticed.isAcceptableOrUnknown(
              data['last_practiced']!, _lastPracticedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KgNodesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KgNodesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      conceptType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_type'])!,
      conceptKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_key'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      proficiency: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}proficiency'])!,
      lastPracticed: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_practiced']),
    );
  }

  @override
  $KgNodesTableTable createAlias(String alias) {
    return $KgNodesTableTable(attachedDatabase, alias);
  }
}

class KgNodesTableData extends DataClass
    implements Insertable<KgNodesTableData> {
  final int id;
  final String conceptType;
  final String conceptKey;
  final String label;
  final double proficiency;
  final int? lastPracticed;
  const KgNodesTableData(
      {required this.id,
      required this.conceptType,
      required this.conceptKey,
      required this.label,
      required this.proficiency,
      this.lastPracticed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['concept_type'] = Variable<String>(conceptType);
    map['concept_key'] = Variable<String>(conceptKey);
    map['label'] = Variable<String>(label);
    map['proficiency'] = Variable<double>(proficiency);
    if (!nullToAbsent || lastPracticed != null) {
      map['last_practiced'] = Variable<int>(lastPracticed);
    }
    return map;
  }

  KgNodesTableCompanion toCompanion(bool nullToAbsent) {
    return KgNodesTableCompanion(
      id: Value(id),
      conceptType: Value(conceptType),
      conceptKey: Value(conceptKey),
      label: Value(label),
      proficiency: Value(proficiency),
      lastPracticed: lastPracticed == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPracticed),
    );
  }

  factory KgNodesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KgNodesTableData(
      id: serializer.fromJson<int>(json['id']),
      conceptType: serializer.fromJson<String>(json['conceptType']),
      conceptKey: serializer.fromJson<String>(json['conceptKey']),
      label: serializer.fromJson<String>(json['label']),
      proficiency: serializer.fromJson<double>(json['proficiency']),
      lastPracticed: serializer.fromJson<int?>(json['lastPracticed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conceptType': serializer.toJson<String>(conceptType),
      'conceptKey': serializer.toJson<String>(conceptKey),
      'label': serializer.toJson<String>(label),
      'proficiency': serializer.toJson<double>(proficiency),
      'lastPracticed': serializer.toJson<int?>(lastPracticed),
    };
  }

  KgNodesTableData copyWith(
          {int? id,
          String? conceptType,
          String? conceptKey,
          String? label,
          double? proficiency,
          Value<int?> lastPracticed = const Value.absent()}) =>
      KgNodesTableData(
        id: id ?? this.id,
        conceptType: conceptType ?? this.conceptType,
        conceptKey: conceptKey ?? this.conceptKey,
        label: label ?? this.label,
        proficiency: proficiency ?? this.proficiency,
        lastPracticed:
            lastPracticed.present ? lastPracticed.value : this.lastPracticed,
      );
  KgNodesTableData copyWithCompanion(KgNodesTableCompanion data) {
    return KgNodesTableData(
      id: data.id.present ? data.id.value : this.id,
      conceptType:
          data.conceptType.present ? data.conceptType.value : this.conceptType,
      conceptKey:
          data.conceptKey.present ? data.conceptKey.value : this.conceptKey,
      label: data.label.present ? data.label.value : this.label,
      proficiency:
          data.proficiency.present ? data.proficiency.value : this.proficiency,
      lastPracticed: data.lastPracticed.present
          ? data.lastPracticed.value
          : this.lastPracticed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KgNodesTableData(')
          ..write('id: $id, ')
          ..write('conceptType: $conceptType, ')
          ..write('conceptKey: $conceptKey, ')
          ..write('label: $label, ')
          ..write('proficiency: $proficiency, ')
          ..write('lastPracticed: $lastPracticed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, conceptType, conceptKey, label, proficiency, lastPracticed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KgNodesTableData &&
          other.id == this.id &&
          other.conceptType == this.conceptType &&
          other.conceptKey == this.conceptKey &&
          other.label == this.label &&
          other.proficiency == this.proficiency &&
          other.lastPracticed == this.lastPracticed);
}

class KgNodesTableCompanion extends UpdateCompanion<KgNodesTableData> {
  final Value<int> id;
  final Value<String> conceptType;
  final Value<String> conceptKey;
  final Value<String> label;
  final Value<double> proficiency;
  final Value<int?> lastPracticed;
  const KgNodesTableCompanion({
    this.id = const Value.absent(),
    this.conceptType = const Value.absent(),
    this.conceptKey = const Value.absent(),
    this.label = const Value.absent(),
    this.proficiency = const Value.absent(),
    this.lastPracticed = const Value.absent(),
  });
  KgNodesTableCompanion.insert({
    this.id = const Value.absent(),
    required String conceptType,
    required String conceptKey,
    required String label,
    this.proficiency = const Value.absent(),
    this.lastPracticed = const Value.absent(),
  })  : conceptType = Value(conceptType),
        conceptKey = Value(conceptKey),
        label = Value(label);
  static Insertable<KgNodesTableData> custom({
    Expression<int>? id,
    Expression<String>? conceptType,
    Expression<String>? conceptKey,
    Expression<String>? label,
    Expression<double>? proficiency,
    Expression<int>? lastPracticed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conceptType != null) 'concept_type': conceptType,
      if (conceptKey != null) 'concept_key': conceptKey,
      if (label != null) 'label': label,
      if (proficiency != null) 'proficiency': proficiency,
      if (lastPracticed != null) 'last_practiced': lastPracticed,
    });
  }

  KgNodesTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? conceptType,
      Value<String>? conceptKey,
      Value<String>? label,
      Value<double>? proficiency,
      Value<int?>? lastPracticed}) {
    return KgNodesTableCompanion(
      id: id ?? this.id,
      conceptType: conceptType ?? this.conceptType,
      conceptKey: conceptKey ?? this.conceptKey,
      label: label ?? this.label,
      proficiency: proficiency ?? this.proficiency,
      lastPracticed: lastPracticed ?? this.lastPracticed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conceptType.present) {
      map['concept_type'] = Variable<String>(conceptType.value);
    }
    if (conceptKey.present) {
      map['concept_key'] = Variable<String>(conceptKey.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (proficiency.present) {
      map['proficiency'] = Variable<double>(proficiency.value);
    }
    if (lastPracticed.present) {
      map['last_practiced'] = Variable<int>(lastPracticed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KgNodesTableCompanion(')
          ..write('id: $id, ')
          ..write('conceptType: $conceptType, ')
          ..write('conceptKey: $conceptKey, ')
          ..write('label: $label, ')
          ..write('proficiency: $proficiency, ')
          ..write('lastPracticed: $lastPracticed')
          ..write(')'))
        .toString();
  }
}

class $KgEdgesTableTable extends KgEdgesTable
    with TableInfo<$KgEdgesTableTable, KgEdgesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KgEdgesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sourceIdMeta =
      const VerificationMeta('sourceId');
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
      'source_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES kg_nodes (id)'));
  static const VerificationMeta _targetIdMeta =
      const VerificationMeta('targetId');
  @override
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
      'target_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES kg_nodes (id)'));
  static const VerificationMeta _edgeTypeMeta =
      const VerificationMeta('edgeType');
  @override
  late final GeneratedColumn<String> edgeType = GeneratedColumn<String>(
      'edge_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
      'weight', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, sourceId, targetId, edgeType, weight];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kg_edges';
  @override
  VerificationContext validateIntegrity(Insertable<KgEdgesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_id')) {
      context.handle(_sourceIdMeta,
          sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta));
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(_targetIdMeta,
          targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta));
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('edge_type')) {
      context.handle(_edgeTypeMeta,
          edgeType.isAcceptableOrUnknown(data['edge_type']!, _edgeTypeMeta));
    } else if (isInserting) {
      context.missing(_edgeTypeMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(_weightMeta,
          weight.isAcceptableOrUnknown(data['weight']!, _weightMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KgEdgesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KgEdgesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sourceId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}source_id'])!,
      targetId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_id'])!,
      edgeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}edge_type'])!,
      weight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight'])!,
    );
  }

  @override
  $KgEdgesTableTable createAlias(String alias) {
    return $KgEdgesTableTable(attachedDatabase, alias);
  }
}

class KgEdgesTableData extends DataClass
    implements Insertable<KgEdgesTableData> {
  final int id;
  final int sourceId;
  final int targetId;
  final String edgeType;
  final double weight;
  const KgEdgesTableData(
      {required this.id,
      required this.sourceId,
      required this.targetId,
      required this.edgeType,
      required this.weight});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_id'] = Variable<int>(sourceId);
    map['target_id'] = Variable<int>(targetId);
    map['edge_type'] = Variable<String>(edgeType);
    map['weight'] = Variable<double>(weight);
    return map;
  }

  KgEdgesTableCompanion toCompanion(bool nullToAbsent) {
    return KgEdgesTableCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      targetId: Value(targetId),
      edgeType: Value(edgeType),
      weight: Value(weight),
    );
  }

  factory KgEdgesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KgEdgesTableData(
      id: serializer.fromJson<int>(json['id']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      targetId: serializer.fromJson<int>(json['targetId']),
      edgeType: serializer.fromJson<String>(json['edgeType']),
      weight: serializer.fromJson<double>(json['weight']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceId': serializer.toJson<int>(sourceId),
      'targetId': serializer.toJson<int>(targetId),
      'edgeType': serializer.toJson<String>(edgeType),
      'weight': serializer.toJson<double>(weight),
    };
  }

  KgEdgesTableData copyWith(
          {int? id,
          int? sourceId,
          int? targetId,
          String? edgeType,
          double? weight}) =>
      KgEdgesTableData(
        id: id ?? this.id,
        sourceId: sourceId ?? this.sourceId,
        targetId: targetId ?? this.targetId,
        edgeType: edgeType ?? this.edgeType,
        weight: weight ?? this.weight,
      );
  KgEdgesTableData copyWithCompanion(KgEdgesTableCompanion data) {
    return KgEdgesTableData(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      edgeType: data.edgeType.present ? data.edgeType.value : this.edgeType,
      weight: data.weight.present ? data.weight.value : this.weight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KgEdgesTableData(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId, ')
          ..write('edgeType: $edgeType, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sourceId, targetId, edgeType, weight);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KgEdgesTableData &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.targetId == this.targetId &&
          other.edgeType == this.edgeType &&
          other.weight == this.weight);
}

class KgEdgesTableCompanion extends UpdateCompanion<KgEdgesTableData> {
  final Value<int> id;
  final Value<int> sourceId;
  final Value<int> targetId;
  final Value<String> edgeType;
  final Value<double> weight;
  const KgEdgesTableCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.targetId = const Value.absent(),
    this.edgeType = const Value.absent(),
    this.weight = const Value.absent(),
  });
  KgEdgesTableCompanion.insert({
    this.id = const Value.absent(),
    required int sourceId,
    required int targetId,
    required String edgeType,
    this.weight = const Value.absent(),
  })  : sourceId = Value(sourceId),
        targetId = Value(targetId),
        edgeType = Value(edgeType);
  static Insertable<KgEdgesTableData> custom({
    Expression<int>? id,
    Expression<int>? sourceId,
    Expression<int>? targetId,
    Expression<String>? edgeType,
    Expression<double>? weight,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (targetId != null) 'target_id': targetId,
      if (edgeType != null) 'edge_type': edgeType,
      if (weight != null) 'weight': weight,
    });
  }

  KgEdgesTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? sourceId,
      Value<int>? targetId,
      Value<String>? edgeType,
      Value<double>? weight}) {
    return KgEdgesTableCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      targetId: targetId ?? this.targetId,
      edgeType: edgeType ?? this.edgeType,
      weight: weight ?? this.weight,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    if (edgeType.present) {
      map['edge_type'] = Variable<String>(edgeType.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KgEdgesTableCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId, ')
          ..write('edgeType: $edgeType, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }
}

class $NarrativeStateTableTable extends NarrativeStateTable
    with TableInfo<$NarrativeStateTableTable, NarrativeStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NarrativeStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _currentChapterMeta =
      const VerificationMeta('currentChapter');
  @override
  late final GeneratedColumn<int> currentChapter = GeneratedColumn<int>(
      'current_chapter', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _currentSceneMeta =
      const VerificationMeta('currentScene');
  @override
  late final GeneratedColumn<int> currentScene = GeneratedColumn<int>(
      'current_scene', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _sceneFlagsJsonMeta =
      const VerificationMeta('sceneFlagsJson');
  @override
  late final GeneratedColumn<String> sceneFlagsJson = GeneratedColumn<String>(
      'scene_flags_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _npcRelationshipJsonMeta =
      const VerificationMeta('npcRelationshipJson');
  @override
  late final GeneratedColumn<String> npcRelationshipJson =
      GeneratedColumn<String>('npc_relationship_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('{}'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, currentChapter, currentScene, sceneFlagsJson, npcRelationshipJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'narrative_state';
  @override
  VerificationContext validateIntegrity(
      Insertable<NarrativeStateTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current_chapter')) {
      context.handle(
          _currentChapterMeta,
          currentChapter.isAcceptableOrUnknown(
              data['current_chapter']!, _currentChapterMeta));
    }
    if (data.containsKey('current_scene')) {
      context.handle(
          _currentSceneMeta,
          currentScene.isAcceptableOrUnknown(
              data['current_scene']!, _currentSceneMeta));
    }
    if (data.containsKey('scene_flags_json')) {
      context.handle(
          _sceneFlagsJsonMeta,
          sceneFlagsJson.isAcceptableOrUnknown(
              data['scene_flags_json']!, _sceneFlagsJsonMeta));
    }
    if (data.containsKey('npc_relationship_json')) {
      context.handle(
          _npcRelationshipJsonMeta,
          npcRelationshipJson.isAcceptableOrUnknown(
              data['npc_relationship_json']!, _npcRelationshipJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NarrativeStateTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NarrativeStateTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      currentChapter: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_chapter'])!,
      currentScene: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_scene'])!,
      sceneFlagsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}scene_flags_json'])!,
      npcRelationshipJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}npc_relationship_json'])!,
    );
  }

  @override
  $NarrativeStateTableTable createAlias(String alias) {
    return $NarrativeStateTableTable(attachedDatabase, alias);
  }
}

class NarrativeStateTableData extends DataClass
    implements Insertable<NarrativeStateTableData> {
  final int id;
  final int currentChapter;
  final int currentScene;
  final String sceneFlagsJson;
  final String npcRelationshipJson;
  const NarrativeStateTableData(
      {required this.id,
      required this.currentChapter,
      required this.currentScene,
      required this.sceneFlagsJson,
      required this.npcRelationshipJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['current_chapter'] = Variable<int>(currentChapter);
    map['current_scene'] = Variable<int>(currentScene);
    map['scene_flags_json'] = Variable<String>(sceneFlagsJson);
    map['npc_relationship_json'] = Variable<String>(npcRelationshipJson);
    return map;
  }

  NarrativeStateTableCompanion toCompanion(bool nullToAbsent) {
    return NarrativeStateTableCompanion(
      id: Value(id),
      currentChapter: Value(currentChapter),
      currentScene: Value(currentScene),
      sceneFlagsJson: Value(sceneFlagsJson),
      npcRelationshipJson: Value(npcRelationshipJson),
    );
  }

  factory NarrativeStateTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NarrativeStateTableData(
      id: serializer.fromJson<int>(json['id']),
      currentChapter: serializer.fromJson<int>(json['currentChapter']),
      currentScene: serializer.fromJson<int>(json['currentScene']),
      sceneFlagsJson: serializer.fromJson<String>(json['sceneFlagsJson']),
      npcRelationshipJson:
          serializer.fromJson<String>(json['npcRelationshipJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'currentChapter': serializer.toJson<int>(currentChapter),
      'currentScene': serializer.toJson<int>(currentScene),
      'sceneFlagsJson': serializer.toJson<String>(sceneFlagsJson),
      'npcRelationshipJson': serializer.toJson<String>(npcRelationshipJson),
    };
  }

  NarrativeStateTableData copyWith(
          {int? id,
          int? currentChapter,
          int? currentScene,
          String? sceneFlagsJson,
          String? npcRelationshipJson}) =>
      NarrativeStateTableData(
        id: id ?? this.id,
        currentChapter: currentChapter ?? this.currentChapter,
        currentScene: currentScene ?? this.currentScene,
        sceneFlagsJson: sceneFlagsJson ?? this.sceneFlagsJson,
        npcRelationshipJson: npcRelationshipJson ?? this.npcRelationshipJson,
      );
  NarrativeStateTableData copyWithCompanion(NarrativeStateTableCompanion data) {
    return NarrativeStateTableData(
      id: data.id.present ? data.id.value : this.id,
      currentChapter: data.currentChapter.present
          ? data.currentChapter.value
          : this.currentChapter,
      currentScene: data.currentScene.present
          ? data.currentScene.value
          : this.currentScene,
      sceneFlagsJson: data.sceneFlagsJson.present
          ? data.sceneFlagsJson.value
          : this.sceneFlagsJson,
      npcRelationshipJson: data.npcRelationshipJson.present
          ? data.npcRelationshipJson.value
          : this.npcRelationshipJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeStateTableData(')
          ..write('id: $id, ')
          ..write('currentChapter: $currentChapter, ')
          ..write('currentScene: $currentScene, ')
          ..write('sceneFlagsJson: $sceneFlagsJson, ')
          ..write('npcRelationshipJson: $npcRelationshipJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, currentChapter, currentScene, sceneFlagsJson, npcRelationshipJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NarrativeStateTableData &&
          other.id == this.id &&
          other.currentChapter == this.currentChapter &&
          other.currentScene == this.currentScene &&
          other.sceneFlagsJson == this.sceneFlagsJson &&
          other.npcRelationshipJson == this.npcRelationshipJson);
}

class NarrativeStateTableCompanion
    extends UpdateCompanion<NarrativeStateTableData> {
  final Value<int> id;
  final Value<int> currentChapter;
  final Value<int> currentScene;
  final Value<String> sceneFlagsJson;
  final Value<String> npcRelationshipJson;
  const NarrativeStateTableCompanion({
    this.id = const Value.absent(),
    this.currentChapter = const Value.absent(),
    this.currentScene = const Value.absent(),
    this.sceneFlagsJson = const Value.absent(),
    this.npcRelationshipJson = const Value.absent(),
  });
  NarrativeStateTableCompanion.insert({
    this.id = const Value.absent(),
    this.currentChapter = const Value.absent(),
    this.currentScene = const Value.absent(),
    this.sceneFlagsJson = const Value.absent(),
    this.npcRelationshipJson = const Value.absent(),
  });
  static Insertable<NarrativeStateTableData> custom({
    Expression<int>? id,
    Expression<int>? currentChapter,
    Expression<int>? currentScene,
    Expression<String>? sceneFlagsJson,
    Expression<String>? npcRelationshipJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currentChapter != null) 'current_chapter': currentChapter,
      if (currentScene != null) 'current_scene': currentScene,
      if (sceneFlagsJson != null) 'scene_flags_json': sceneFlagsJson,
      if (npcRelationshipJson != null)
        'npc_relationship_json': npcRelationshipJson,
    });
  }

  NarrativeStateTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? currentChapter,
      Value<int>? currentScene,
      Value<String>? sceneFlagsJson,
      Value<String>? npcRelationshipJson}) {
    return NarrativeStateTableCompanion(
      id: id ?? this.id,
      currentChapter: currentChapter ?? this.currentChapter,
      currentScene: currentScene ?? this.currentScene,
      sceneFlagsJson: sceneFlagsJson ?? this.sceneFlagsJson,
      npcRelationshipJson: npcRelationshipJson ?? this.npcRelationshipJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currentChapter.present) {
      map['current_chapter'] = Variable<int>(currentChapter.value);
    }
    if (currentScene.present) {
      map['current_scene'] = Variable<int>(currentScene.value);
    }
    if (sceneFlagsJson.present) {
      map['scene_flags_json'] = Variable<String>(sceneFlagsJson.value);
    }
    if (npcRelationshipJson.present) {
      map['npc_relationship_json'] =
          Variable<String>(npcRelationshipJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeStateTableCompanion(')
          ..write('id: $id, ')
          ..write('currentChapter: $currentChapter, ')
          ..write('currentScene: $currentScene, ')
          ..write('sceneFlagsJson: $sceneFlagsJson, ')
          ..write('npcRelationshipJson: $npcRelationshipJson')
          ..write(')'))
        .toString();
  }
}

class $NarrativeScenesTableTable extends NarrativeScenesTable
    with TableInfo<$NarrativeScenesTableTable, NarrativeScenesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NarrativeScenesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _chapterMeta =
      const VerificationMeta('chapter');
  @override
  late final GeneratedColumn<int> chapter = GeneratedColumn<int>(
      'chapter', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sceneNumberMeta =
      const VerificationMeta('sceneNumber');
  @override
  late final GeneratedColumn<int> sceneNumber = GeneratedColumn<int>(
      'scene_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _requiredCardsJsonMeta =
      const VerificationMeta('requiredCardsJson');
  @override
  late final GeneratedColumn<String> requiredCardsJson =
      GeneratedColumn<String>('required_cards_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _requiredSkillsJsonMeta =
      const VerificationMeta('requiredSkillsJson');
  @override
  late final GeneratedColumn<String> requiredSkillsJson =
      GeneratedColumn<String>('required_skills_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _dialogueAssetMeta =
      const VerificationMeta('dialogueAsset');
  @override
  late final GeneratedColumn<String> dialogueAsset = GeneratedColumn<String>(
      'dialogue_asset', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        chapter,
        sceneNumber,
        requiredCardsJson,
        requiredSkillsJson,
        dialogueAsset
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'narrative_scenes';
  @override
  VerificationContext validateIntegrity(
      Insertable<NarrativeScenesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chapter')) {
      context.handle(_chapterMeta,
          chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta));
    } else if (isInserting) {
      context.missing(_chapterMeta);
    }
    if (data.containsKey('scene_number')) {
      context.handle(
          _sceneNumberMeta,
          sceneNumber.isAcceptableOrUnknown(
              data['scene_number']!, _sceneNumberMeta));
    } else if (isInserting) {
      context.missing(_sceneNumberMeta);
    }
    if (data.containsKey('required_cards_json')) {
      context.handle(
          _requiredCardsJsonMeta,
          requiredCardsJson.isAcceptableOrUnknown(
              data['required_cards_json']!, _requiredCardsJsonMeta));
    }
    if (data.containsKey('required_skills_json')) {
      context.handle(
          _requiredSkillsJsonMeta,
          requiredSkillsJson.isAcceptableOrUnknown(
              data['required_skills_json']!, _requiredSkillsJsonMeta));
    }
    if (data.containsKey('dialogue_asset')) {
      context.handle(
          _dialogueAssetMeta,
          dialogueAsset.isAcceptableOrUnknown(
              data['dialogue_asset']!, _dialogueAssetMeta));
    } else if (isInserting) {
      context.missing(_dialogueAssetMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NarrativeScenesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NarrativeScenesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      chapter: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}chapter'])!,
      sceneNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}scene_number'])!,
      requiredCardsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}required_cards_json'])!,
      requiredSkillsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}required_skills_json'])!,
      dialogueAsset: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dialogue_asset'])!,
    );
  }

  @override
  $NarrativeScenesTableTable createAlias(String alias) {
    return $NarrativeScenesTableTable(attachedDatabase, alias);
  }
}

class NarrativeScenesTableData extends DataClass
    implements Insertable<NarrativeScenesTableData> {
  final int id;
  final int chapter;
  final int sceneNumber;
  final String requiredCardsJson;
  final String requiredSkillsJson;
  final String dialogueAsset;
  const NarrativeScenesTableData(
      {required this.id,
      required this.chapter,
      required this.sceneNumber,
      required this.requiredCardsJson,
      required this.requiredSkillsJson,
      required this.dialogueAsset});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chapter'] = Variable<int>(chapter);
    map['scene_number'] = Variable<int>(sceneNumber);
    map['required_cards_json'] = Variable<String>(requiredCardsJson);
    map['required_skills_json'] = Variable<String>(requiredSkillsJson);
    map['dialogue_asset'] = Variable<String>(dialogueAsset);
    return map;
  }

  NarrativeScenesTableCompanion toCompanion(bool nullToAbsent) {
    return NarrativeScenesTableCompanion(
      id: Value(id),
      chapter: Value(chapter),
      sceneNumber: Value(sceneNumber),
      requiredCardsJson: Value(requiredCardsJson),
      requiredSkillsJson: Value(requiredSkillsJson),
      dialogueAsset: Value(dialogueAsset),
    );
  }

  factory NarrativeScenesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NarrativeScenesTableData(
      id: serializer.fromJson<int>(json['id']),
      chapter: serializer.fromJson<int>(json['chapter']),
      sceneNumber: serializer.fromJson<int>(json['sceneNumber']),
      requiredCardsJson: serializer.fromJson<String>(json['requiredCardsJson']),
      requiredSkillsJson:
          serializer.fromJson<String>(json['requiredSkillsJson']),
      dialogueAsset: serializer.fromJson<String>(json['dialogueAsset']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chapter': serializer.toJson<int>(chapter),
      'sceneNumber': serializer.toJson<int>(sceneNumber),
      'requiredCardsJson': serializer.toJson<String>(requiredCardsJson),
      'requiredSkillsJson': serializer.toJson<String>(requiredSkillsJson),
      'dialogueAsset': serializer.toJson<String>(dialogueAsset),
    };
  }

  NarrativeScenesTableData copyWith(
          {int? id,
          int? chapter,
          int? sceneNumber,
          String? requiredCardsJson,
          String? requiredSkillsJson,
          String? dialogueAsset}) =>
      NarrativeScenesTableData(
        id: id ?? this.id,
        chapter: chapter ?? this.chapter,
        sceneNumber: sceneNumber ?? this.sceneNumber,
        requiredCardsJson: requiredCardsJson ?? this.requiredCardsJson,
        requiredSkillsJson: requiredSkillsJson ?? this.requiredSkillsJson,
        dialogueAsset: dialogueAsset ?? this.dialogueAsset,
      );
  NarrativeScenesTableData copyWithCompanion(
      NarrativeScenesTableCompanion data) {
    return NarrativeScenesTableData(
      id: data.id.present ? data.id.value : this.id,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      sceneNumber:
          data.sceneNumber.present ? data.sceneNumber.value : this.sceneNumber,
      requiredCardsJson: data.requiredCardsJson.present
          ? data.requiredCardsJson.value
          : this.requiredCardsJson,
      requiredSkillsJson: data.requiredSkillsJson.present
          ? data.requiredSkillsJson.value
          : this.requiredSkillsJson,
      dialogueAsset: data.dialogueAsset.present
          ? data.dialogueAsset.value
          : this.dialogueAsset,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeScenesTableData(')
          ..write('id: $id, ')
          ..write('chapter: $chapter, ')
          ..write('sceneNumber: $sceneNumber, ')
          ..write('requiredCardsJson: $requiredCardsJson, ')
          ..write('requiredSkillsJson: $requiredSkillsJson, ')
          ..write('dialogueAsset: $dialogueAsset')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, chapter, sceneNumber, requiredCardsJson,
      requiredSkillsJson, dialogueAsset);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NarrativeScenesTableData &&
          other.id == this.id &&
          other.chapter == this.chapter &&
          other.sceneNumber == this.sceneNumber &&
          other.requiredCardsJson == this.requiredCardsJson &&
          other.requiredSkillsJson == this.requiredSkillsJson &&
          other.dialogueAsset == this.dialogueAsset);
}

class NarrativeScenesTableCompanion
    extends UpdateCompanion<NarrativeScenesTableData> {
  final Value<int> id;
  final Value<int> chapter;
  final Value<int> sceneNumber;
  final Value<String> requiredCardsJson;
  final Value<String> requiredSkillsJson;
  final Value<String> dialogueAsset;
  const NarrativeScenesTableCompanion({
    this.id = const Value.absent(),
    this.chapter = const Value.absent(),
    this.sceneNumber = const Value.absent(),
    this.requiredCardsJson = const Value.absent(),
    this.requiredSkillsJson = const Value.absent(),
    this.dialogueAsset = const Value.absent(),
  });
  NarrativeScenesTableCompanion.insert({
    this.id = const Value.absent(),
    required int chapter,
    required int sceneNumber,
    this.requiredCardsJson = const Value.absent(),
    this.requiredSkillsJson = const Value.absent(),
    required String dialogueAsset,
  })  : chapter = Value(chapter),
        sceneNumber = Value(sceneNumber),
        dialogueAsset = Value(dialogueAsset);
  static Insertable<NarrativeScenesTableData> custom({
    Expression<int>? id,
    Expression<int>? chapter,
    Expression<int>? sceneNumber,
    Expression<String>? requiredCardsJson,
    Expression<String>? requiredSkillsJson,
    Expression<String>? dialogueAsset,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chapter != null) 'chapter': chapter,
      if (sceneNumber != null) 'scene_number': sceneNumber,
      if (requiredCardsJson != null) 'required_cards_json': requiredCardsJson,
      if (requiredSkillsJson != null)
        'required_skills_json': requiredSkillsJson,
      if (dialogueAsset != null) 'dialogue_asset': dialogueAsset,
    });
  }

  NarrativeScenesTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? chapter,
      Value<int>? sceneNumber,
      Value<String>? requiredCardsJson,
      Value<String>? requiredSkillsJson,
      Value<String>? dialogueAsset}) {
    return NarrativeScenesTableCompanion(
      id: id ?? this.id,
      chapter: chapter ?? this.chapter,
      sceneNumber: sceneNumber ?? this.sceneNumber,
      requiredCardsJson: requiredCardsJson ?? this.requiredCardsJson,
      requiredSkillsJson: requiredSkillsJson ?? this.requiredSkillsJson,
      dialogueAsset: dialogueAsset ?? this.dialogueAsset,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<int>(chapter.value);
    }
    if (sceneNumber.present) {
      map['scene_number'] = Variable<int>(sceneNumber.value);
    }
    if (requiredCardsJson.present) {
      map['required_cards_json'] = Variable<String>(requiredCardsJson.value);
    }
    if (requiredSkillsJson.present) {
      map['required_skills_json'] = Variable<String>(requiredSkillsJson.value);
    }
    if (dialogueAsset.present) {
      map['dialogue_asset'] = Variable<String>(dialogueAsset.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NarrativeScenesTableCompanion(')
          ..write('id: $id, ')
          ..write('chapter: $chapter, ')
          ..write('sceneNumber: $sceneNumber, ')
          ..write('requiredCardsJson: $requiredCardsJson, ')
          ..write('requiredSkillsJson: $requiredSkillsJson, ')
          ..write('dialogueAsset: $dialogueAsset')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTableTable extends UserProfileTable
    with TableInfo<$UserProfileTableTable, UserProfileTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _nativeLangMeta =
      const VerificationMeta('nativeLang');
  @override
  late final GeneratedColumn<String> nativeLang = GeneratedColumn<String>(
      'native_lang', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _targetLangMeta =
      const VerificationMeta('targetLang');
  @override
  late final GeneratedColumn<String> targetLang = GeneratedColumn<String>(
      'target_lang', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('es'));
  static const VerificationMeta _proficiencyBandMeta =
      const VerificationMeta('proficiencyBand');
  @override
  late final GeneratedColumn<String> proficiencyBand = GeneratedColumn<String>(
      'proficiency_band', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('A1'));
  static const VerificationMeta _totalXpMeta =
      const VerificationMeta('totalXp');
  @override
  late final GeneratedColumn<int> totalXp = GeneratedColumn<int>(
      'total_xp', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _dailyNewCardCapMeta =
      const VerificationMeta('dailyNewCardCap');
  @override
  late final GeneratedColumn<int> dailyNewCardCap = GeneratedColumn<int>(
      'daily_new_card_cap', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(20));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nativeLang,
        targetLang,
        proficiencyBand,
        totalXp,
        dailyNewCardCap,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
      Insertable<UserProfileTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('native_lang')) {
      context.handle(
          _nativeLangMeta,
          nativeLang.isAcceptableOrUnknown(
              data['native_lang']!, _nativeLangMeta));
    }
    if (data.containsKey('target_lang')) {
      context.handle(
          _targetLangMeta,
          targetLang.isAcceptableOrUnknown(
              data['target_lang']!, _targetLangMeta));
    }
    if (data.containsKey('proficiency_band')) {
      context.handle(
          _proficiencyBandMeta,
          proficiencyBand.isAcceptableOrUnknown(
              data['proficiency_band']!, _proficiencyBandMeta));
    }
    if (data.containsKey('total_xp')) {
      context.handle(_totalXpMeta,
          totalXp.isAcceptableOrUnknown(data['total_xp']!, _totalXpMeta));
    }
    if (data.containsKey('daily_new_card_cap')) {
      context.handle(
          _dailyNewCardCapMeta,
          dailyNewCardCap.isAcceptableOrUnknown(
              data['daily_new_card_cap']!, _dailyNewCardCapMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nativeLang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}native_lang'])!,
      targetLang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_lang'])!,
      proficiencyBand: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}proficiency_band'])!,
      totalXp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_xp'])!,
      dailyNewCardCap: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}daily_new_card_cap'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $UserProfileTableTable createAlias(String alias) {
    return $UserProfileTableTable(attachedDatabase, alias);
  }
}

class UserProfileTableData extends DataClass
    implements Insertable<UserProfileTableData> {
  final int id;
  final String nativeLang;
  final String targetLang;
  final String proficiencyBand;
  final int totalXp;
  final int dailyNewCardCap;
  final int createdAt;
  const UserProfileTableData(
      {required this.id,
      required this.nativeLang,
      required this.targetLang,
      required this.proficiencyBand,
      required this.totalXp,
      required this.dailyNewCardCap,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['native_lang'] = Variable<String>(nativeLang);
    map['target_lang'] = Variable<String>(targetLang);
    map['proficiency_band'] = Variable<String>(proficiencyBand);
    map['total_xp'] = Variable<int>(totalXp);
    map['daily_new_card_cap'] = Variable<int>(dailyNewCardCap);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  UserProfileTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfileTableCompanion(
      id: Value(id),
      nativeLang: Value(nativeLang),
      targetLang: Value(targetLang),
      proficiencyBand: Value(proficiencyBand),
      totalXp: Value(totalXp),
      dailyNewCardCap: Value(dailyNewCardCap),
      createdAt: Value(createdAt),
    );
  }

  factory UserProfileTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileTableData(
      id: serializer.fromJson<int>(json['id']),
      nativeLang: serializer.fromJson<String>(json['nativeLang']),
      targetLang: serializer.fromJson<String>(json['targetLang']),
      proficiencyBand: serializer.fromJson<String>(json['proficiencyBand']),
      totalXp: serializer.fromJson<int>(json['totalXp']),
      dailyNewCardCap: serializer.fromJson<int>(json['dailyNewCardCap']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nativeLang': serializer.toJson<String>(nativeLang),
      'targetLang': serializer.toJson<String>(targetLang),
      'proficiencyBand': serializer.toJson<String>(proficiencyBand),
      'totalXp': serializer.toJson<int>(totalXp),
      'dailyNewCardCap': serializer.toJson<int>(dailyNewCardCap),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  UserProfileTableData copyWith(
          {int? id,
          String? nativeLang,
          String? targetLang,
          String? proficiencyBand,
          int? totalXp,
          int? dailyNewCardCap,
          int? createdAt}) =>
      UserProfileTableData(
        id: id ?? this.id,
        nativeLang: nativeLang ?? this.nativeLang,
        targetLang: targetLang ?? this.targetLang,
        proficiencyBand: proficiencyBand ?? this.proficiencyBand,
        totalXp: totalXp ?? this.totalXp,
        dailyNewCardCap: dailyNewCardCap ?? this.dailyNewCardCap,
        createdAt: createdAt ?? this.createdAt,
      );
  UserProfileTableData copyWithCompanion(UserProfileTableCompanion data) {
    return UserProfileTableData(
      id: data.id.present ? data.id.value : this.id,
      nativeLang:
          data.nativeLang.present ? data.nativeLang.value : this.nativeLang,
      targetLang:
          data.targetLang.present ? data.targetLang.value : this.targetLang,
      proficiencyBand: data.proficiencyBand.present
          ? data.proficiencyBand.value
          : this.proficiencyBand,
      totalXp: data.totalXp.present ? data.totalXp.value : this.totalXp,
      dailyNewCardCap: data.dailyNewCardCap.present
          ? data.dailyNewCardCap.value
          : this.dailyNewCardCap,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableData(')
          ..write('id: $id, ')
          ..write('nativeLang: $nativeLang, ')
          ..write('targetLang: $targetLang, ')
          ..write('proficiencyBand: $proficiencyBand, ')
          ..write('totalXp: $totalXp, ')
          ..write('dailyNewCardCap: $dailyNewCardCap, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nativeLang, targetLang, proficiencyBand,
      totalXp, dailyNewCardCap, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileTableData &&
          other.id == this.id &&
          other.nativeLang == this.nativeLang &&
          other.targetLang == this.targetLang &&
          other.proficiencyBand == this.proficiencyBand &&
          other.totalXp == this.totalXp &&
          other.dailyNewCardCap == this.dailyNewCardCap &&
          other.createdAt == this.createdAt);
}

class UserProfileTableCompanion extends UpdateCompanion<UserProfileTableData> {
  final Value<int> id;
  final Value<String> nativeLang;
  final Value<String> targetLang;
  final Value<String> proficiencyBand;
  final Value<int> totalXp;
  final Value<int> dailyNewCardCap;
  final Value<int> createdAt;
  const UserProfileTableCompanion({
    this.id = const Value.absent(),
    this.nativeLang = const Value.absent(),
    this.targetLang = const Value.absent(),
    this.proficiencyBand = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.dailyNewCardCap = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserProfileTableCompanion.insert({
    this.id = const Value.absent(),
    this.nativeLang = const Value.absent(),
    this.targetLang = const Value.absent(),
    this.proficiencyBand = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.dailyNewCardCap = const Value.absent(),
    required int createdAt,
  }) : createdAt = Value(createdAt);
  static Insertable<UserProfileTableData> custom({
    Expression<int>? id,
    Expression<String>? nativeLang,
    Expression<String>? targetLang,
    Expression<String>? proficiencyBand,
    Expression<int>? totalXp,
    Expression<int>? dailyNewCardCap,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nativeLang != null) 'native_lang': nativeLang,
      if (targetLang != null) 'target_lang': targetLang,
      if (proficiencyBand != null) 'proficiency_band': proficiencyBand,
      if (totalXp != null) 'total_xp': totalXp,
      if (dailyNewCardCap != null) 'daily_new_card_cap': dailyNewCardCap,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserProfileTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? nativeLang,
      Value<String>? targetLang,
      Value<String>? proficiencyBand,
      Value<int>? totalXp,
      Value<int>? dailyNewCardCap,
      Value<int>? createdAt}) {
    return UserProfileTableCompanion(
      id: id ?? this.id,
      nativeLang: nativeLang ?? this.nativeLang,
      targetLang: targetLang ?? this.targetLang,
      proficiencyBand: proficiencyBand ?? this.proficiencyBand,
      totalXp: totalXp ?? this.totalXp,
      dailyNewCardCap: dailyNewCardCap ?? this.dailyNewCardCap,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nativeLang.present) {
      map['native_lang'] = Variable<String>(nativeLang.value);
    }
    if (targetLang.present) {
      map['target_lang'] = Variable<String>(targetLang.value);
    }
    if (proficiencyBand.present) {
      map['proficiency_band'] = Variable<String>(proficiencyBand.value);
    }
    if (totalXp.present) {
      map['total_xp'] = Variable<int>(totalXp.value);
    }
    if (dailyNewCardCap.present) {
      map['daily_new_card_cap'] = Variable<int>(dailyNewCardCap.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableCompanion(')
          ..write('id: $id, ')
          ..write('nativeLang: $nativeLang, ')
          ..write('targetLang: $targetLang, ')
          ..write('proficiencyBand: $proficiencyBand, ')
          ..write('totalXp: $totalXp, ')
          ..write('dailyNewCardCap: $dailyNewCardCap, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $StreakStateTableTable extends StreakStateTable
    with TableInfo<$StreakStateTableTable, StreakStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _currentStreakMeta =
      const VerificationMeta('currentStreak');
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
      'current_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _longestStreakMeta =
      const VerificationMeta('longestStreak');
  @override
  late final GeneratedColumn<int> longestStreak = GeneratedColumn<int>(
      'longest_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastActiveDateMeta =
      const VerificationMeta('lastActiveDate');
  @override
  late final GeneratedColumn<String> lastActiveDate = GeneratedColumn<String>(
      'last_active_date', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('2000-01-01'));
  static const VerificationMeta _freezeCountMeta =
      const VerificationMeta('freezeCount');
  @override
  late final GeneratedColumn<int> freezeCount = GeneratedColumn<int>(
      'freeze_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalDaysPracticedMeta =
      const VerificationMeta('totalDaysPracticed');
  @override
  late final GeneratedColumn<int> totalDaysPracticed = GeneratedColumn<int>(
      'total_days_practiced', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        currentStreak,
        longestStreak,
        lastActiveDate,
        freezeCount,
        totalDaysPracticed
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_state';
  @override
  VerificationContext validateIntegrity(
      Insertable<StreakStateTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current_streak')) {
      context.handle(
          _currentStreakMeta,
          currentStreak.isAcceptableOrUnknown(
              data['current_streak']!, _currentStreakMeta));
    }
    if (data.containsKey('longest_streak')) {
      context.handle(
          _longestStreakMeta,
          longestStreak.isAcceptableOrUnknown(
              data['longest_streak']!, _longestStreakMeta));
    }
    if (data.containsKey('last_active_date')) {
      context.handle(
          _lastActiveDateMeta,
          lastActiveDate.isAcceptableOrUnknown(
              data['last_active_date']!, _lastActiveDateMeta));
    }
    if (data.containsKey('freeze_count')) {
      context.handle(
          _freezeCountMeta,
          freezeCount.isAcceptableOrUnknown(
              data['freeze_count']!, _freezeCountMeta));
    }
    if (data.containsKey('total_days_practiced')) {
      context.handle(
          _totalDaysPracticedMeta,
          totalDaysPracticed.isAcceptableOrUnknown(
              data['total_days_practiced']!, _totalDaysPracticedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreakStateTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakStateTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      currentStreak: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_streak'])!,
      longestStreak: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}longest_streak'])!,
      lastActiveDate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_active_date'])!,
      freezeCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}freeze_count'])!,
      totalDaysPracticed: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_days_practiced'])!,
    );
  }

  @override
  $StreakStateTableTable createAlias(String alias) {
    return $StreakStateTableTable(attachedDatabase, alias);
  }
}

class StreakStateTableData extends DataClass
    implements Insertable<StreakStateTableData> {
  final int id;
  final int currentStreak;
  final int longestStreak;
  final String lastActiveDate;
  final int freezeCount;
  final int totalDaysPracticed;
  const StreakStateTableData(
      {required this.id,
      required this.currentStreak,
      required this.longestStreak,
      required this.lastActiveDate,
      required this.freezeCount,
      required this.totalDaysPracticed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['current_streak'] = Variable<int>(currentStreak);
    map['longest_streak'] = Variable<int>(longestStreak);
    map['last_active_date'] = Variable<String>(lastActiveDate);
    map['freeze_count'] = Variable<int>(freezeCount);
    map['total_days_practiced'] = Variable<int>(totalDaysPracticed);
    return map;
  }

  StreakStateTableCompanion toCompanion(bool nullToAbsent) {
    return StreakStateTableCompanion(
      id: Value(id),
      currentStreak: Value(currentStreak),
      longestStreak: Value(longestStreak),
      lastActiveDate: Value(lastActiveDate),
      freezeCount: Value(freezeCount),
      totalDaysPracticed: Value(totalDaysPracticed),
    );
  }

  factory StreakStateTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakStateTableData(
      id: serializer.fromJson<int>(json['id']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      longestStreak: serializer.fromJson<int>(json['longestStreak']),
      lastActiveDate: serializer.fromJson<String>(json['lastActiveDate']),
      freezeCount: serializer.fromJson<int>(json['freezeCount']),
      totalDaysPracticed: serializer.fromJson<int>(json['totalDaysPracticed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'longestStreak': serializer.toJson<int>(longestStreak),
      'lastActiveDate': serializer.toJson<String>(lastActiveDate),
      'freezeCount': serializer.toJson<int>(freezeCount),
      'totalDaysPracticed': serializer.toJson<int>(totalDaysPracticed),
    };
  }

  StreakStateTableData copyWith(
          {int? id,
          int? currentStreak,
          int? longestStreak,
          String? lastActiveDate,
          int? freezeCount,
          int? totalDaysPracticed}) =>
      StreakStateTableData(
        id: id ?? this.id,
        currentStreak: currentStreak ?? this.currentStreak,
        longestStreak: longestStreak ?? this.longestStreak,
        lastActiveDate: lastActiveDate ?? this.lastActiveDate,
        freezeCount: freezeCount ?? this.freezeCount,
        totalDaysPracticed: totalDaysPracticed ?? this.totalDaysPracticed,
      );
  StreakStateTableData copyWithCompanion(StreakStateTableCompanion data) {
    return StreakStateTableData(
      id: data.id.present ? data.id.value : this.id,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      longestStreak: data.longestStreak.present
          ? data.longestStreak.value
          : this.longestStreak,
      lastActiveDate: data.lastActiveDate.present
          ? data.lastActiveDate.value
          : this.lastActiveDate,
      freezeCount:
          data.freezeCount.present ? data.freezeCount.value : this.freezeCount,
      totalDaysPracticed: data.totalDaysPracticed.present
          ? data.totalDaysPracticed.value
          : this.totalDaysPracticed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateTableData(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastActiveDate: $lastActiveDate, ')
          ..write('freezeCount: $freezeCount, ')
          ..write('totalDaysPracticed: $totalDaysPracticed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, currentStreak, longestStreak,
      lastActiveDate, freezeCount, totalDaysPracticed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakStateTableData &&
          other.id == this.id &&
          other.currentStreak == this.currentStreak &&
          other.longestStreak == this.longestStreak &&
          other.lastActiveDate == this.lastActiveDate &&
          other.freezeCount == this.freezeCount &&
          other.totalDaysPracticed == this.totalDaysPracticed);
}

class StreakStateTableCompanion extends UpdateCompanion<StreakStateTableData> {
  final Value<int> id;
  final Value<int> currentStreak;
  final Value<int> longestStreak;
  final Value<String> lastActiveDate;
  final Value<int> freezeCount;
  final Value<int> totalDaysPracticed;
  const StreakStateTableCompanion({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
    this.freezeCount = const Value.absent(),
    this.totalDaysPracticed = const Value.absent(),
  });
  StreakStateTableCompanion.insert({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
    this.freezeCount = const Value.absent(),
    this.totalDaysPracticed = const Value.absent(),
  });
  static Insertable<StreakStateTableData> custom({
    Expression<int>? id,
    Expression<int>? currentStreak,
    Expression<int>? longestStreak,
    Expression<String>? lastActiveDate,
    Expression<int>? freezeCount,
    Expression<int>? totalDaysPracticed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (longestStreak != null) 'longest_streak': longestStreak,
      if (lastActiveDate != null) 'last_active_date': lastActiveDate,
      if (freezeCount != null) 'freeze_count': freezeCount,
      if (totalDaysPracticed != null)
        'total_days_practiced': totalDaysPracticed,
    });
  }

  StreakStateTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? currentStreak,
      Value<int>? longestStreak,
      Value<String>? lastActiveDate,
      Value<int>? freezeCount,
      Value<int>? totalDaysPracticed}) {
    return StreakStateTableCompanion(
      id: id ?? this.id,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      freezeCount: freezeCount ?? this.freezeCount,
      totalDaysPracticed: totalDaysPracticed ?? this.totalDaysPracticed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (longestStreak.present) {
      map['longest_streak'] = Variable<int>(longestStreak.value);
    }
    if (lastActiveDate.present) {
      map['last_active_date'] = Variable<String>(lastActiveDate.value);
    }
    if (freezeCount.present) {
      map['freeze_count'] = Variable<int>(freezeCount.value);
    }
    if (totalDaysPracticed.present) {
      map['total_days_practiced'] = Variable<int>(totalDaysPracticed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateTableCompanion(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastActiveDate: $lastActiveDate, ')
          ..write('freezeCount: $freezeCount, ')
          ..write('totalDaysPracticed: $totalDaysPracticed')
          ..write(')'))
        .toString();
  }
}

class $HabitRewardsLogTableTable extends HabitRewardsLogTable
    with TableInfo<$HabitRewardsLogTableTable, HabitRewardsLogTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitRewardsLogTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _awardedAtMeta =
      const VerificationMeta('awardedAt');
  @override
  late final GeneratedColumn<int> awardedAt = GeneratedColumn<int>(
      'awarded_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _rewardTypeMeta =
      const VerificationMeta('rewardType');
  @override
  late final GeneratedColumn<String> rewardType = GeneratedColumn<String>(
      'reward_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _triggerMeta =
      const VerificationMeta('trigger');
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
      'trigger', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, awardedAt, rewardType, amount, trigger];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_rewards_log';
  @override
  VerificationContext validateIntegrity(
      Insertable<HabitRewardsLogTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('awarded_at')) {
      context.handle(_awardedAtMeta,
          awardedAt.isAcceptableOrUnknown(data['awarded_at']!, _awardedAtMeta));
    } else if (isInserting) {
      context.missing(_awardedAtMeta);
    }
    if (data.containsKey('reward_type')) {
      context.handle(
          _rewardTypeMeta,
          rewardType.isAcceptableOrUnknown(
              data['reward_type']!, _rewardTypeMeta));
    } else if (isInserting) {
      context.missing(_rewardTypeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    }
    if (data.containsKey('trigger')) {
      context.handle(_triggerMeta,
          trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitRewardsLogTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitRewardsLogTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      awardedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}awarded_at'])!,
      rewardType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reward_type'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount']),
      trigger: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trigger']),
    );
  }

  @override
  $HabitRewardsLogTableTable createAlias(String alias) {
    return $HabitRewardsLogTableTable(attachedDatabase, alias);
  }
}

class HabitRewardsLogTableData extends DataClass
    implements Insertable<HabitRewardsLogTableData> {
  final int id;
  final int awardedAt;
  final String rewardType;
  final int? amount;
  final String? trigger;
  const HabitRewardsLogTableData(
      {required this.id,
      required this.awardedAt,
      required this.rewardType,
      this.amount,
      this.trigger});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['awarded_at'] = Variable<int>(awardedAt);
    map['reward_type'] = Variable<String>(rewardType);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<int>(amount);
    }
    if (!nullToAbsent || trigger != null) {
      map['trigger'] = Variable<String>(trigger);
    }
    return map;
  }

  HabitRewardsLogTableCompanion toCompanion(bool nullToAbsent) {
    return HabitRewardsLogTableCompanion(
      id: Value(id),
      awardedAt: Value(awardedAt),
      rewardType: Value(rewardType),
      amount:
          amount == null && nullToAbsent ? const Value.absent() : Value(amount),
      trigger: trigger == null && nullToAbsent
          ? const Value.absent()
          : Value(trigger),
    );
  }

  factory HabitRewardsLogTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitRewardsLogTableData(
      id: serializer.fromJson<int>(json['id']),
      awardedAt: serializer.fromJson<int>(json['awardedAt']),
      rewardType: serializer.fromJson<String>(json['rewardType']),
      amount: serializer.fromJson<int?>(json['amount']),
      trigger: serializer.fromJson<String?>(json['trigger']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'awardedAt': serializer.toJson<int>(awardedAt),
      'rewardType': serializer.toJson<String>(rewardType),
      'amount': serializer.toJson<int?>(amount),
      'trigger': serializer.toJson<String?>(trigger),
    };
  }

  HabitRewardsLogTableData copyWith(
          {int? id,
          int? awardedAt,
          String? rewardType,
          Value<int?> amount = const Value.absent(),
          Value<String?> trigger = const Value.absent()}) =>
      HabitRewardsLogTableData(
        id: id ?? this.id,
        awardedAt: awardedAt ?? this.awardedAt,
        rewardType: rewardType ?? this.rewardType,
        amount: amount.present ? amount.value : this.amount,
        trigger: trigger.present ? trigger.value : this.trigger,
      );
  HabitRewardsLogTableData copyWithCompanion(
      HabitRewardsLogTableCompanion data) {
    return HabitRewardsLogTableData(
      id: data.id.present ? data.id.value : this.id,
      awardedAt: data.awardedAt.present ? data.awardedAt.value : this.awardedAt,
      rewardType:
          data.rewardType.present ? data.rewardType.value : this.rewardType,
      amount: data.amount.present ? data.amount.value : this.amount,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitRewardsLogTableData(')
          ..write('id: $id, ')
          ..write('awardedAt: $awardedAt, ')
          ..write('rewardType: $rewardType, ')
          ..write('amount: $amount, ')
          ..write('trigger: $trigger')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, awardedAt, rewardType, amount, trigger);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitRewardsLogTableData &&
          other.id == this.id &&
          other.awardedAt == this.awardedAt &&
          other.rewardType == this.rewardType &&
          other.amount == this.amount &&
          other.trigger == this.trigger);
}

class HabitRewardsLogTableCompanion
    extends UpdateCompanion<HabitRewardsLogTableData> {
  final Value<int> id;
  final Value<int> awardedAt;
  final Value<String> rewardType;
  final Value<int?> amount;
  final Value<String?> trigger;
  const HabitRewardsLogTableCompanion({
    this.id = const Value.absent(),
    this.awardedAt = const Value.absent(),
    this.rewardType = const Value.absent(),
    this.amount = const Value.absent(),
    this.trigger = const Value.absent(),
  });
  HabitRewardsLogTableCompanion.insert({
    this.id = const Value.absent(),
    required int awardedAt,
    required String rewardType,
    this.amount = const Value.absent(),
    this.trigger = const Value.absent(),
  })  : awardedAt = Value(awardedAt),
        rewardType = Value(rewardType);
  static Insertable<HabitRewardsLogTableData> custom({
    Expression<int>? id,
    Expression<int>? awardedAt,
    Expression<String>? rewardType,
    Expression<int>? amount,
    Expression<String>? trigger,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (awardedAt != null) 'awarded_at': awardedAt,
      if (rewardType != null) 'reward_type': rewardType,
      if (amount != null) 'amount': amount,
      if (trigger != null) 'trigger': trigger,
    });
  }

  HabitRewardsLogTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? awardedAt,
      Value<String>? rewardType,
      Value<int?>? amount,
      Value<String?>? trigger}) {
    return HabitRewardsLogTableCompanion(
      id: id ?? this.id,
      awardedAt: awardedAt ?? this.awardedAt,
      rewardType: rewardType ?? this.rewardType,
      amount: amount ?? this.amount,
      trigger: trigger ?? this.trigger,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (awardedAt.present) {
      map['awarded_at'] = Variable<int>(awardedAt.value);
    }
    if (rewardType.present) {
      map['reward_type'] = Variable<String>(rewardType.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitRewardsLogTableCompanion(')
          ..write('id: $id, ')
          ..write('awardedAt: $awardedAt, ')
          ..write('rewardType: $rewardType, ')
          ..write('amount: $amount, ')
          ..write('trigger: $trigger')
          ..write(')'))
        .toString();
  }
}

class $NarrowListeningTracksTableTable extends NarrowListeningTracksTable
    with
        TableInfo<$NarrowListeningTracksTableTable,
            NarrowListeningTracksTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NarrowListeningTracksTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clusterIdMeta =
      const VerificationMeta('clusterId');
  @override
  late final GeneratedColumn<int> clusterId = GeneratedColumn<int>(
      'cluster_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES vocabulary_clusters (id)'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _speakerAccentMeta =
      const VerificationMeta('speakerAccent');
  @override
  late final GeneratedColumn<String> speakerAccent = GeneratedColumn<String>(
      'speaker_accent', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transcriptJsonMeta =
      const VerificationMeta('transcriptJson');
  @override
  late final GeneratedColumn<String> transcriptJson = GeneratedColumn<String>(
      'transcript_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _downloadedMeta =
      const VerificationMeta('downloaded');
  @override
  late final GeneratedColumn<bool> downloaded = GeneratedColumn<bool>(
      'downloaded', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("downloaded" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clusterId,
        title,
        speakerAccent,
        durationMs,
        filePath,
        transcriptJson,
        downloaded
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'narrow_listening_tracks';
  @override
  VerificationContext validateIntegrity(
      Insertable<NarrowListeningTracksTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cluster_id')) {
      context.handle(_clusterIdMeta,
          clusterId.isAcceptableOrUnknown(data['cluster_id']!, _clusterIdMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('speaker_accent')) {
      context.handle(
          _speakerAccentMeta,
          speakerAccent.isAcceptableOrUnknown(
              data['speaker_accent']!, _speakerAccentMeta));
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('transcript_json')) {
      context.handle(
          _transcriptJsonMeta,
          transcriptJson.isAcceptableOrUnknown(
              data['transcript_json']!, _transcriptJsonMeta));
    }
    if (data.containsKey('downloaded')) {
      context.handle(
          _downloadedMeta,
          downloaded.isAcceptableOrUnknown(
              data['downloaded']!, _downloadedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NarrowListeningTracksTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NarrowListeningTracksTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clusterId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cluster_id']),
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      speakerAccent: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}speaker_accent']),
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms']),
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      transcriptJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transcript_json']),
      downloaded: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}downloaded'])!,
    );
  }

  @override
  $NarrowListeningTracksTableTable createAlias(String alias) {
    return $NarrowListeningTracksTableTable(attachedDatabase, alias);
  }
}

class NarrowListeningTracksTableData extends DataClass
    implements Insertable<NarrowListeningTracksTableData> {
  final int id;
  final int? clusterId;
  final String title;
  final String? speakerAccent;
  final int? durationMs;
  final String filePath;
  final String? transcriptJson;
  final bool downloaded;
  const NarrowListeningTracksTableData(
      {required this.id,
      this.clusterId,
      required this.title,
      this.speakerAccent,
      this.durationMs,
      required this.filePath,
      this.transcriptJson,
      required this.downloaded});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || clusterId != null) {
      map['cluster_id'] = Variable<int>(clusterId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || speakerAccent != null) {
      map['speaker_accent'] = Variable<String>(speakerAccent);
    }
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || transcriptJson != null) {
      map['transcript_json'] = Variable<String>(transcriptJson);
    }
    map['downloaded'] = Variable<bool>(downloaded);
    return map;
  }

  NarrowListeningTracksTableCompanion toCompanion(bool nullToAbsent) {
    return NarrowListeningTracksTableCompanion(
      id: Value(id),
      clusterId: clusterId == null && nullToAbsent
          ? const Value.absent()
          : Value(clusterId),
      title: Value(title),
      speakerAccent: speakerAccent == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerAccent),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      filePath: Value(filePath),
      transcriptJson: transcriptJson == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptJson),
      downloaded: Value(downloaded),
    );
  }

  factory NarrowListeningTracksTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NarrowListeningTracksTableData(
      id: serializer.fromJson<int>(json['id']),
      clusterId: serializer.fromJson<int?>(json['clusterId']),
      title: serializer.fromJson<String>(json['title']),
      speakerAccent: serializer.fromJson<String?>(json['speakerAccent']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      filePath: serializer.fromJson<String>(json['filePath']),
      transcriptJson: serializer.fromJson<String?>(json['transcriptJson']),
      downloaded: serializer.fromJson<bool>(json['downloaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clusterId': serializer.toJson<int?>(clusterId),
      'title': serializer.toJson<String>(title),
      'speakerAccent': serializer.toJson<String?>(speakerAccent),
      'durationMs': serializer.toJson<int?>(durationMs),
      'filePath': serializer.toJson<String>(filePath),
      'transcriptJson': serializer.toJson<String?>(transcriptJson),
      'downloaded': serializer.toJson<bool>(downloaded),
    };
  }

  NarrowListeningTracksTableData copyWith(
          {int? id,
          Value<int?> clusterId = const Value.absent(),
          String? title,
          Value<String?> speakerAccent = const Value.absent(),
          Value<int?> durationMs = const Value.absent(),
          String? filePath,
          Value<String?> transcriptJson = const Value.absent(),
          bool? downloaded}) =>
      NarrowListeningTracksTableData(
        id: id ?? this.id,
        clusterId: clusterId.present ? clusterId.value : this.clusterId,
        title: title ?? this.title,
        speakerAccent:
            speakerAccent.present ? speakerAccent.value : this.speakerAccent,
        durationMs: durationMs.present ? durationMs.value : this.durationMs,
        filePath: filePath ?? this.filePath,
        transcriptJson:
            transcriptJson.present ? transcriptJson.value : this.transcriptJson,
        downloaded: downloaded ?? this.downloaded,
      );
  NarrowListeningTracksTableData copyWithCompanion(
      NarrowListeningTracksTableCompanion data) {
    return NarrowListeningTracksTableData(
      id: data.id.present ? data.id.value : this.id,
      clusterId: data.clusterId.present ? data.clusterId.value : this.clusterId,
      title: data.title.present ? data.title.value : this.title,
      speakerAccent: data.speakerAccent.present
          ? data.speakerAccent.value
          : this.speakerAccent,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      transcriptJson: data.transcriptJson.present
          ? data.transcriptJson.value
          : this.transcriptJson,
      downloaded:
          data.downloaded.present ? data.downloaded.value : this.downloaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NarrowListeningTracksTableData(')
          ..write('id: $id, ')
          ..write('clusterId: $clusterId, ')
          ..write('title: $title, ')
          ..write('speakerAccent: $speakerAccent, ')
          ..write('durationMs: $durationMs, ')
          ..write('filePath: $filePath, ')
          ..write('transcriptJson: $transcriptJson, ')
          ..write('downloaded: $downloaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clusterId, title, speakerAccent,
      durationMs, filePath, transcriptJson, downloaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NarrowListeningTracksTableData &&
          other.id == this.id &&
          other.clusterId == this.clusterId &&
          other.title == this.title &&
          other.speakerAccent == this.speakerAccent &&
          other.durationMs == this.durationMs &&
          other.filePath == this.filePath &&
          other.transcriptJson == this.transcriptJson &&
          other.downloaded == this.downloaded);
}

class NarrowListeningTracksTableCompanion
    extends UpdateCompanion<NarrowListeningTracksTableData> {
  final Value<int> id;
  final Value<int?> clusterId;
  final Value<String> title;
  final Value<String?> speakerAccent;
  final Value<int?> durationMs;
  final Value<String> filePath;
  final Value<String?> transcriptJson;
  final Value<bool> downloaded;
  const NarrowListeningTracksTableCompanion({
    this.id = const Value.absent(),
    this.clusterId = const Value.absent(),
    this.title = const Value.absent(),
    this.speakerAccent = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.filePath = const Value.absent(),
    this.transcriptJson = const Value.absent(),
    this.downloaded = const Value.absent(),
  });
  NarrowListeningTracksTableCompanion.insert({
    this.id = const Value.absent(),
    this.clusterId = const Value.absent(),
    required String title,
    this.speakerAccent = const Value.absent(),
    this.durationMs = const Value.absent(),
    required String filePath,
    this.transcriptJson = const Value.absent(),
    this.downloaded = const Value.absent(),
  })  : title = Value(title),
        filePath = Value(filePath);
  static Insertable<NarrowListeningTracksTableData> custom({
    Expression<int>? id,
    Expression<int>? clusterId,
    Expression<String>? title,
    Expression<String>? speakerAccent,
    Expression<int>? durationMs,
    Expression<String>? filePath,
    Expression<String>? transcriptJson,
    Expression<bool>? downloaded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clusterId != null) 'cluster_id': clusterId,
      if (title != null) 'title': title,
      if (speakerAccent != null) 'speaker_accent': speakerAccent,
      if (durationMs != null) 'duration_ms': durationMs,
      if (filePath != null) 'file_path': filePath,
      if (transcriptJson != null) 'transcript_json': transcriptJson,
      if (downloaded != null) 'downloaded': downloaded,
    });
  }

  NarrowListeningTracksTableCompanion copyWith(
      {Value<int>? id,
      Value<int?>? clusterId,
      Value<String>? title,
      Value<String?>? speakerAccent,
      Value<int?>? durationMs,
      Value<String>? filePath,
      Value<String?>? transcriptJson,
      Value<bool>? downloaded}) {
    return NarrowListeningTracksTableCompanion(
      id: id ?? this.id,
      clusterId: clusterId ?? this.clusterId,
      title: title ?? this.title,
      speakerAccent: speakerAccent ?? this.speakerAccent,
      durationMs: durationMs ?? this.durationMs,
      filePath: filePath ?? this.filePath,
      transcriptJson: transcriptJson ?? this.transcriptJson,
      downloaded: downloaded ?? this.downloaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clusterId.present) {
      map['cluster_id'] = Variable<int>(clusterId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (speakerAccent.present) {
      map['speaker_accent'] = Variable<String>(speakerAccent.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (transcriptJson.present) {
      map['transcript_json'] = Variable<String>(transcriptJson.value);
    }
    if (downloaded.present) {
      map['downloaded'] = Variable<bool>(downloaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NarrowListeningTracksTableCompanion(')
          ..write('id: $id, ')
          ..write('clusterId: $clusterId, ')
          ..write('title: $title, ')
          ..write('speakerAccent: $speakerAccent, ')
          ..write('durationMs: $durationMs, ')
          ..write('filePath: $filePath, ')
          ..write('transcriptJson: $transcriptJson, ')
          ..write('downloaded: $downloaded')
          ..write(')'))
        .toString();
  }
}

class $ListeningProgressTableTable extends ListeningProgressTable
    with TableInfo<$ListeningProgressTableTable, ListeningProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListeningProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _trackIdMeta =
      const VerificationMeta('trackId');
  @override
  late final GeneratedColumn<int> trackId = GeneratedColumn<int>(
      'track_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES narrow_listening_tracks (id)'));
  static const VerificationMeta _listenCountMeta =
      const VerificationMeta('listenCount');
  @override
  late final GeneratedColumn<int> listenCount = GeneratedColumn<int>(
      'listen_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastPositionMsMeta =
      const VerificationMeta('lastPositionMs');
  @override
  late final GeneratedColumn<int> lastPositionMs = GeneratedColumn<int>(
      'last_position_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _completedMeta =
      const VerificationMeta('completed');
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
      'completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [trackId, listenCount, lastPositionMs, completed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listening_progress';
  @override
  VerificationContext validateIntegrity(
      Insertable<ListeningProgressTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('track_id')) {
      context.handle(_trackIdMeta,
          trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta));
    }
    if (data.containsKey('listen_count')) {
      context.handle(
          _listenCountMeta,
          listenCount.isAcceptableOrUnknown(
              data['listen_count']!, _listenCountMeta));
    }
    if (data.containsKey('last_position_ms')) {
      context.handle(
          _lastPositionMsMeta,
          lastPositionMs.isAcceptableOrUnknown(
              data['last_position_ms']!, _lastPositionMsMeta));
    }
    if (data.containsKey('completed')) {
      context.handle(_completedMeta,
          completed.isAcceptableOrUnknown(data['completed']!, _completedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {trackId};
  @override
  ListeningProgressTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListeningProgressTableData(
      trackId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}track_id'])!,
      listenCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}listen_count'])!,
      lastPositionMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_position_ms'])!,
      completed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}completed'])!,
    );
  }

  @override
  $ListeningProgressTableTable createAlias(String alias) {
    return $ListeningProgressTableTable(attachedDatabase, alias);
  }
}

class ListeningProgressTableData extends DataClass
    implements Insertable<ListeningProgressTableData> {
  final int trackId;
  final int listenCount;
  final int lastPositionMs;
  final bool completed;
  const ListeningProgressTableData(
      {required this.trackId,
      required this.listenCount,
      required this.lastPositionMs,
      required this.completed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['track_id'] = Variable<int>(trackId);
    map['listen_count'] = Variable<int>(listenCount);
    map['last_position_ms'] = Variable<int>(lastPositionMs);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  ListeningProgressTableCompanion toCompanion(bool nullToAbsent) {
    return ListeningProgressTableCompanion(
      trackId: Value(trackId),
      listenCount: Value(listenCount),
      lastPositionMs: Value(lastPositionMs),
      completed: Value(completed),
    );
  }

  factory ListeningProgressTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListeningProgressTableData(
      trackId: serializer.fromJson<int>(json['trackId']),
      listenCount: serializer.fromJson<int>(json['listenCount']),
      lastPositionMs: serializer.fromJson<int>(json['lastPositionMs']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trackId': serializer.toJson<int>(trackId),
      'listenCount': serializer.toJson<int>(listenCount),
      'lastPositionMs': serializer.toJson<int>(lastPositionMs),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  ListeningProgressTableData copyWith(
          {int? trackId,
          int? listenCount,
          int? lastPositionMs,
          bool? completed}) =>
      ListeningProgressTableData(
        trackId: trackId ?? this.trackId,
        listenCount: listenCount ?? this.listenCount,
        lastPositionMs: lastPositionMs ?? this.lastPositionMs,
        completed: completed ?? this.completed,
      );
  ListeningProgressTableData copyWithCompanion(
      ListeningProgressTableCompanion data) {
    return ListeningProgressTableData(
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      listenCount:
          data.listenCount.present ? data.listenCount.value : this.listenCount,
      lastPositionMs: data.lastPositionMs.present
          ? data.lastPositionMs.value
          : this.lastPositionMs,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListeningProgressTableData(')
          ..write('trackId: $trackId, ')
          ..write('listenCount: $listenCount, ')
          ..write('lastPositionMs: $lastPositionMs, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(trackId, listenCount, lastPositionMs, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListeningProgressTableData &&
          other.trackId == this.trackId &&
          other.listenCount == this.listenCount &&
          other.lastPositionMs == this.lastPositionMs &&
          other.completed == this.completed);
}

class ListeningProgressTableCompanion
    extends UpdateCompanion<ListeningProgressTableData> {
  final Value<int> trackId;
  final Value<int> listenCount;
  final Value<int> lastPositionMs;
  final Value<bool> completed;
  const ListeningProgressTableCompanion({
    this.trackId = const Value.absent(),
    this.listenCount = const Value.absent(),
    this.lastPositionMs = const Value.absent(),
    this.completed = const Value.absent(),
  });
  ListeningProgressTableCompanion.insert({
    this.trackId = const Value.absent(),
    this.listenCount = const Value.absent(),
    this.lastPositionMs = const Value.absent(),
    this.completed = const Value.absent(),
  });
  static Insertable<ListeningProgressTableData> custom({
    Expression<int>? trackId,
    Expression<int>? listenCount,
    Expression<int>? lastPositionMs,
    Expression<bool>? completed,
  }) {
    return RawValuesInsertable({
      if (trackId != null) 'track_id': trackId,
      if (listenCount != null) 'listen_count': listenCount,
      if (lastPositionMs != null) 'last_position_ms': lastPositionMs,
      if (completed != null) 'completed': completed,
    });
  }

  ListeningProgressTableCompanion copyWith(
      {Value<int>? trackId,
      Value<int>? listenCount,
      Value<int>? lastPositionMs,
      Value<bool>? completed}) {
    return ListeningProgressTableCompanion(
      trackId: trackId ?? this.trackId,
      listenCount: listenCount ?? this.listenCount,
      lastPositionMs: lastPositionMs ?? this.lastPositionMs,
      completed: completed ?? this.completed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (trackId.present) {
      map['track_id'] = Variable<int>(trackId.value);
    }
    if (listenCount.present) {
      map['listen_count'] = Variable<int>(listenCount.value);
    }
    if (lastPositionMs.present) {
      map['last_position_ms'] = Variable<int>(lastPositionMs.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListeningProgressTableCompanion(')
          ..write('trackId: $trackId, ')
          ..write('listenCount: $listenCount, ')
          ..write('lastPositionMs: $lastPositionMs, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VocabularyClustersTableTable vocabularyClustersTable =
      $VocabularyClustersTableTable(this);
  late final $CardsTableTable cardsTable = $CardsTableTable(this);
  late final $SrsCardStateTableTable srsCardStateTable =
      $SrsCardStateTableTable(this);
  late final $SrsReviewLogTableTable srsReviewLogTable =
      $SrsReviewLogTableTable(this);
  late final $FsrsGlobalParamsTableTable fsrsGlobalParamsTable =
      $FsrsGlobalParamsTableTable(this);
  late final $KgNodesTableTable kgNodesTable = $KgNodesTableTable(this);
  late final $KgEdgesTableTable kgEdgesTable = $KgEdgesTableTable(this);
  late final $NarrativeStateTableTable narrativeStateTable =
      $NarrativeStateTableTable(this);
  late final $NarrativeScenesTableTable narrativeScenesTable =
      $NarrativeScenesTableTable(this);
  late final $UserProfileTableTable userProfileTable =
      $UserProfileTableTable(this);
  late final $StreakStateTableTable streakStateTable =
      $StreakStateTableTable(this);
  late final $HabitRewardsLogTableTable habitRewardsLogTable =
      $HabitRewardsLogTableTable(this);
  late final $NarrowListeningTracksTableTable narrowListeningTracksTable =
      $NarrowListeningTracksTableTable(this);
  late final $ListeningProgressTableTable listeningProgressTable =
      $ListeningProgressTableTable(this);
  late final CardsDao cardsDao = CardsDao(this as AppDatabase);
  late final SrsDao srsDao = SrsDao(this as AppDatabase);
  late final KgDao kgDao = KgDao(this as AppDatabase);
  late final NarrativeDao narrativeDao = NarrativeDao(this as AppDatabase);
  late final UserDao userDao = UserDao(this as AppDatabase);
  late final ContentDao contentDao = ContentDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        vocabularyClustersTable,
        cardsTable,
        srsCardStateTable,
        srsReviewLogTable,
        fsrsGlobalParamsTable,
        kgNodesTable,
        kgEdgesTable,
        narrativeStateTable,
        narrativeScenesTable,
        userProfileTable,
        streakStateTable,
        habitRewardsLogTable,
        narrowListeningTracksTable,
        listeningProgressTable
      ];
}

typedef $$VocabularyClustersTableTableCreateCompanionBuilder
    = VocabularyClustersTableCompanion Function({
  Value<int> id,
  required String nameKey,
  required String theme,
  Value<String?> imageAsset,
  Value<int> displayOrder,
});
typedef $$VocabularyClustersTableTableUpdateCompanionBuilder
    = VocabularyClustersTableCompanion Function({
  Value<int> id,
  Value<String> nameKey,
  Value<String> theme,
  Value<String?> imageAsset,
  Value<int> displayOrder,
});

final class $$VocabularyClustersTableTableReferences extends BaseReferences<
    _$AppDatabase, $VocabularyClustersTableTable, VocabularyClustersTableData> {
  $$VocabularyClustersTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CardsTableTable, List<CardsTableData>>
      _cardsTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.cardsTable,
              aliasName: $_aliasNameGenerator(
                  db.vocabularyClustersTable.id, db.cardsTable.clusterId));

  $$CardsTableTableProcessedTableManager get cardsTableRefs {
    final manager = $$CardsTableTableTableManager($_db, $_db.cardsTable)
        .filter((f) => f.clusterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cardsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NarrowListeningTracksTableTable,
          List<NarrowListeningTracksTableData>>
      _narrowListeningTracksTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.narrowListeningTracksTable,
              aliasName: $_aliasNameGenerator(db.vocabularyClustersTable.id,
                  db.narrowListeningTracksTable.clusterId));

  $$NarrowListeningTracksTableTableProcessedTableManager
      get narrowListeningTracksTableRefs {
    final manager = $$NarrowListeningTracksTableTableTableManager(
            $_db, $_db.narrowListeningTracksTable)
        .filter((f) => f.clusterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_narrowListeningTracksTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VocabularyClustersTableTableFilterComposer
    extends Composer<_$AppDatabase, $VocabularyClustersTableTable> {
  $$VocabularyClustersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameKey => $composableBuilder(
      column: $table.nameKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageAsset => $composableBuilder(
      column: $table.imageAsset, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get displayOrder => $composableBuilder(
      column: $table.displayOrder, builder: (column) => ColumnFilters(column));

  Expression<bool> cardsTableRefs(
      Expression<bool> Function($$CardsTableTableFilterComposer f) f) {
    final $$CardsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.clusterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableFilterComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> narrowListeningTracksTableRefs(
      Expression<bool> Function(
              $$NarrowListeningTracksTableTableFilterComposer f)
          f) {
    final $$NarrowListeningTracksTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.narrowListeningTracksTable,
            getReferencedColumn: (t) => t.clusterId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NarrowListeningTracksTableTableFilterComposer(
                  $db: $db,
                  $table: $db.narrowListeningTracksTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$VocabularyClustersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VocabularyClustersTableTable> {
  $$VocabularyClustersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameKey => $composableBuilder(
      column: $table.nameKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageAsset => $composableBuilder(
      column: $table.imageAsset, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get displayOrder => $composableBuilder(
      column: $table.displayOrder,
      builder: (column) => ColumnOrderings(column));
}

class $$VocabularyClustersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VocabularyClustersTableTable> {
  $$VocabularyClustersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameKey =>
      $composableBuilder(column: $table.nameKey, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get imageAsset => $composableBuilder(
      column: $table.imageAsset, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
      column: $table.displayOrder, builder: (column) => column);

  Expression<T> cardsTableRefs<T extends Object>(
      Expression<T> Function($$CardsTableTableAnnotationComposer a) f) {
    final $$CardsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.clusterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> narrowListeningTracksTableRefs<T extends Object>(
      Expression<T> Function(
              $$NarrowListeningTracksTableTableAnnotationComposer a)
          f) {
    final $$NarrowListeningTracksTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.narrowListeningTracksTable,
            getReferencedColumn: (t) => t.clusterId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NarrowListeningTracksTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.narrowListeningTracksTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$VocabularyClustersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VocabularyClustersTableTable,
    VocabularyClustersTableData,
    $$VocabularyClustersTableTableFilterComposer,
    $$VocabularyClustersTableTableOrderingComposer,
    $$VocabularyClustersTableTableAnnotationComposer,
    $$VocabularyClustersTableTableCreateCompanionBuilder,
    $$VocabularyClustersTableTableUpdateCompanionBuilder,
    (VocabularyClustersTableData, $$VocabularyClustersTableTableReferences),
    VocabularyClustersTableData,
    PrefetchHooks Function(
        {bool cardsTableRefs, bool narrowListeningTracksTableRefs})> {
  $$VocabularyClustersTableTableTableManager(
      _$AppDatabase db, $VocabularyClustersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VocabularyClustersTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$VocabularyClustersTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VocabularyClustersTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nameKey = const Value.absent(),
            Value<String> theme = const Value.absent(),
            Value<String?> imageAsset = const Value.absent(),
            Value<int> displayOrder = const Value.absent(),
          }) =>
              VocabularyClustersTableCompanion(
            id: id,
            nameKey: nameKey,
            theme: theme,
            imageAsset: imageAsset,
            displayOrder: displayOrder,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nameKey,
            required String theme,
            Value<String?> imageAsset = const Value.absent(),
            Value<int> displayOrder = const Value.absent(),
          }) =>
              VocabularyClustersTableCompanion.insert(
            id: id,
            nameKey: nameKey,
            theme: theme,
            imageAsset: imageAsset,
            displayOrder: displayOrder,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$VocabularyClustersTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {cardsTableRefs = false,
              narrowListeningTracksTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cardsTableRefs) db.cardsTable,
                if (narrowListeningTracksTableRefs)
                  db.narrowListeningTracksTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cardsTableRefs)
                    await $_getPrefetchedData<VocabularyClustersTableData,
                            $VocabularyClustersTableTable, CardsTableData>(
                        currentTable: table,
                        referencedTable:
                            $$VocabularyClustersTableTableReferences
                                ._cardsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VocabularyClustersTableTableReferences(
                                    db, table, p0)
                                .cardsTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clusterId == item.id),
                        typedResults: items),
                  if (narrowListeningTracksTableRefs)
                    await $_getPrefetchedData<
                            VocabularyClustersTableData,
                            $VocabularyClustersTableTable,
                            NarrowListeningTracksTableData>(
                        currentTable: table,
                        referencedTable:
                            $$VocabularyClustersTableTableReferences
                                ._narrowListeningTracksTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VocabularyClustersTableTableReferences(
                                    db, table, p0)
                                .narrowListeningTracksTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clusterId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VocabularyClustersTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $VocabularyClustersTableTable,
        VocabularyClustersTableData,
        $$VocabularyClustersTableTableFilterComposer,
        $$VocabularyClustersTableTableOrderingComposer,
        $$VocabularyClustersTableTableAnnotationComposer,
        $$VocabularyClustersTableTableCreateCompanionBuilder,
        $$VocabularyClustersTableTableUpdateCompanionBuilder,
        (VocabularyClustersTableData, $$VocabularyClustersTableTableReferences),
        VocabularyClustersTableData,
        PrefetchHooks Function(
            {bool cardsTableRefs, bool narrowListeningTracksTableRefs})>;
typedef $$CardsTableTableCreateCompanionBuilder = CardsTableCompanion Function({
  Value<int> id,
  required String targetLang,
  required String nativeLang,
  Value<String?> audioPath,
  Value<int?> clusterId,
  Value<String> cardType,
  Value<int?> narrativeSceneId,
  required int createdAt,
  Value<String?> metadataJson,
});
typedef $$CardsTableTableUpdateCompanionBuilder = CardsTableCompanion Function({
  Value<int> id,
  Value<String> targetLang,
  Value<String> nativeLang,
  Value<String?> audioPath,
  Value<int?> clusterId,
  Value<String> cardType,
  Value<int?> narrativeSceneId,
  Value<int> createdAt,
  Value<String?> metadataJson,
});

final class $$CardsTableTableReferences
    extends BaseReferences<_$AppDatabase, $CardsTableTable, CardsTableData> {
  $$CardsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VocabularyClustersTableTable _clusterIdTable(_$AppDatabase db) =>
      db.vocabularyClustersTable.createAlias($_aliasNameGenerator(
          db.cardsTable.clusterId, db.vocabularyClustersTable.id));

  $$VocabularyClustersTableTableProcessedTableManager? get clusterId {
    final $_column = $_itemColumn<int>('cluster_id');
    if ($_column == null) return null;
    final manager = $$VocabularyClustersTableTableTableManager(
            $_db, $_db.vocabularyClustersTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clusterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$SrsCardStateTableTable,
      List<SrsCardStateTableData>> _srsCardStateTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.srsCardStateTable,
          aliasName: $_aliasNameGenerator(
              db.cardsTable.id, db.srsCardStateTable.cardId));

  $$SrsCardStateTableTableProcessedTableManager get srsCardStateTableRefs {
    final manager =
        $$SrsCardStateTableTableTableManager($_db, $_db.srsCardStateTable)
            .filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_srsCardStateTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$SrsReviewLogTableTable,
      List<SrsReviewLogTableData>> _srsReviewLogTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.srsReviewLogTable,
          aliasName: $_aliasNameGenerator(
              db.cardsTable.id, db.srsReviewLogTable.cardId));

  $$SrsReviewLogTableTableProcessedTableManager get srsReviewLogTableRefs {
    final manager =
        $$SrsReviewLogTableTableTableManager($_db, $_db.srsReviewLogTable)
            .filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_srsReviewLogTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CardsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardType => $composableBuilder(
      column: $table.cardType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get narrativeSceneId => $composableBuilder(
      column: $table.narrativeSceneId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson, builder: (column) => ColumnFilters(column));

  $$VocabularyClustersTableTableFilterComposer get clusterId {
    final $$VocabularyClustersTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableFilterComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> srsCardStateTableRefs(
      Expression<bool> Function($$SrsCardStateTableTableFilterComposer f) f) {
    final $$SrsCardStateTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.srsCardStateTable,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SrsCardStateTableTableFilterComposer(
              $db: $db,
              $table: $db.srsCardStateTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> srsReviewLogTableRefs(
      Expression<bool> Function($$SrsReviewLogTableTableFilterComposer f) f) {
    final $$SrsReviewLogTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.srsReviewLogTable,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SrsReviewLogTableTableFilterComposer(
              $db: $db,
              $table: $db.srsReviewLogTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CardsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardType => $composableBuilder(
      column: $table.cardType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get narrativeSceneId => $composableBuilder(
      column: $table.narrativeSceneId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson,
      builder: (column) => ColumnOrderings(column));

  $$VocabularyClustersTableTableOrderingComposer get clusterId {
    final $$VocabularyClustersTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$CardsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => column);

  GeneratedColumn<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => column);

  GeneratedColumn<String> get audioPath =>
      $composableBuilder(column: $table.audioPath, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<int> get narrativeSceneId => $composableBuilder(
      column: $table.narrativeSceneId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson, builder: (column) => column);

  $$VocabularyClustersTableTableAnnotationComposer get clusterId {
    final $$VocabularyClustersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> srsCardStateTableRefs<T extends Object>(
      Expression<T> Function($$SrsCardStateTableTableAnnotationComposer a) f) {
    final $$SrsCardStateTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.srsCardStateTable,
            getReferencedColumn: (t) => t.cardId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SrsCardStateTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.srsCardStateTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> srsReviewLogTableRefs<T extends Object>(
      Expression<T> Function($$SrsReviewLogTableTableAnnotationComposer a) f) {
    final $$SrsReviewLogTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.srsReviewLogTable,
            getReferencedColumn: (t) => t.cardId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SrsReviewLogTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.srsReviewLogTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$CardsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CardsTableTable,
    CardsTableData,
    $$CardsTableTableFilterComposer,
    $$CardsTableTableOrderingComposer,
    $$CardsTableTableAnnotationComposer,
    $$CardsTableTableCreateCompanionBuilder,
    $$CardsTableTableUpdateCompanionBuilder,
    (CardsTableData, $$CardsTableTableReferences),
    CardsTableData,
    PrefetchHooks Function(
        {bool clusterId,
        bool srsCardStateTableRefs,
        bool srsReviewLogTableRefs})> {
  $$CardsTableTableTableManager(_$AppDatabase db, $CardsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> targetLang = const Value.absent(),
            Value<String> nativeLang = const Value.absent(),
            Value<String?> audioPath = const Value.absent(),
            Value<int?> clusterId = const Value.absent(),
            Value<String> cardType = const Value.absent(),
            Value<int?> narrativeSceneId = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<String?> metadataJson = const Value.absent(),
          }) =>
              CardsTableCompanion(
            id: id,
            targetLang: targetLang,
            nativeLang: nativeLang,
            audioPath: audioPath,
            clusterId: clusterId,
            cardType: cardType,
            narrativeSceneId: narrativeSceneId,
            createdAt: createdAt,
            metadataJson: metadataJson,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String targetLang,
            required String nativeLang,
            Value<String?> audioPath = const Value.absent(),
            Value<int?> clusterId = const Value.absent(),
            Value<String> cardType = const Value.absent(),
            Value<int?> narrativeSceneId = const Value.absent(),
            required int createdAt,
            Value<String?> metadataJson = const Value.absent(),
          }) =>
              CardsTableCompanion.insert(
            id: id,
            targetLang: targetLang,
            nativeLang: nativeLang,
            audioPath: audioPath,
            clusterId: clusterId,
            cardType: cardType,
            narrativeSceneId: narrativeSceneId,
            createdAt: createdAt,
            metadataJson: metadataJson,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CardsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clusterId = false,
              srsCardStateTableRefs = false,
              srsReviewLogTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (srsCardStateTableRefs) db.srsCardStateTable,
                if (srsReviewLogTableRefs) db.srsReviewLogTable
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (clusterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clusterId,
                    referencedTable:
                        $$CardsTableTableReferences._clusterIdTable(db),
                    referencedColumn:
                        $$CardsTableTableReferences._clusterIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (srsCardStateTableRefs)
                    await $_getPrefetchedData<CardsTableData, $CardsTableTable,
                            SrsCardStateTableData>(
                        currentTable: table,
                        referencedTable: $$CardsTableTableReferences
                            ._srsCardStateTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CardsTableTableReferences(db, table, p0)
                                .srsCardStateTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.cardId == item.id),
                        typedResults: items),
                  if (srsReviewLogTableRefs)
                    await $_getPrefetchedData<CardsTableData, $CardsTableTable,
                            SrsReviewLogTableData>(
                        currentTable: table,
                        referencedTable: $$CardsTableTableReferences
                            ._srsReviewLogTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CardsTableTableReferences(db, table, p0)
                                .srsReviewLogTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.cardId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CardsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CardsTableTable,
    CardsTableData,
    $$CardsTableTableFilterComposer,
    $$CardsTableTableOrderingComposer,
    $$CardsTableTableAnnotationComposer,
    $$CardsTableTableCreateCompanionBuilder,
    $$CardsTableTableUpdateCompanionBuilder,
    (CardsTableData, $$CardsTableTableReferences),
    CardsTableData,
    PrefetchHooks Function(
        {bool clusterId,
        bool srsCardStateTableRefs,
        bool srsReviewLogTableRefs})>;
typedef $$SrsCardStateTableTableCreateCompanionBuilder
    = SrsCardStateTableCompanion Function({
  Value<int> cardId,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> elapsedDays,
  Value<int> scheduledDays,
  Value<int> reps,
  Value<int> lapses,
  Value<String> state,
  required int due,
  Value<int?> lastReview,
});
typedef $$SrsCardStateTableTableUpdateCompanionBuilder
    = SrsCardStateTableCompanion Function({
  Value<int> cardId,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> elapsedDays,
  Value<int> scheduledDays,
  Value<int> reps,
  Value<int> lapses,
  Value<String> state,
  Value<int> due,
  Value<int?> lastReview,
});

final class $$SrsCardStateTableTableReferences extends BaseReferences<
    _$AppDatabase, $SrsCardStateTableTable, SrsCardStateTableData> {
  $$SrsCardStateTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CardsTableTable _cardIdTable(_$AppDatabase db) =>
      db.cardsTable.createAlias(
          $_aliasNameGenerator(db.srsCardStateTable.cardId, db.cardsTable.id));

  $$CardsTableTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$CardsTableTableTableManager($_db, $_db.cardsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SrsCardStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $SrsCardStateTableTable> {
  $$SrsCardStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get due => $composableBuilder(
      column: $table.due, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => ColumnFilters(column));

  $$CardsTableTableFilterComposer get cardId {
    final $$CardsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableFilterComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsCardStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsCardStateTableTable> {
  $$SrsCardStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get due => $composableBuilder(
      column: $table.due, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => ColumnOrderings(column));

  $$CardsTableTableOrderingComposer get cardId {
    final $$CardsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableOrderingComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsCardStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsCardStateTableTable> {
  $$SrsCardStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => column);

  GeneratedColumn<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);

  GeneratedColumn<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => column);

  $$CardsTableTableAnnotationComposer get cardId {
    final $$CardsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsCardStateTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SrsCardStateTableTable,
    SrsCardStateTableData,
    $$SrsCardStateTableTableFilterComposer,
    $$SrsCardStateTableTableOrderingComposer,
    $$SrsCardStateTableTableAnnotationComposer,
    $$SrsCardStateTableTableCreateCompanionBuilder,
    $$SrsCardStateTableTableUpdateCompanionBuilder,
    (SrsCardStateTableData, $$SrsCardStateTableTableReferences),
    SrsCardStateTableData,
    PrefetchHooks Function({bool cardId})> {
  $$SrsCardStateTableTableTableManager(
      _$AppDatabase db, $SrsCardStateTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsCardStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsCardStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsCardStateTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> cardId = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> elapsedDays = const Value.absent(),
            Value<int> scheduledDays = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<int> due = const Value.absent(),
            Value<int?> lastReview = const Value.absent(),
          }) =>
              SrsCardStateTableCompanion(
            cardId: cardId,
            stability: stability,
            difficulty: difficulty,
            elapsedDays: elapsedDays,
            scheduledDays: scheduledDays,
            reps: reps,
            lapses: lapses,
            state: state,
            due: due,
            lastReview: lastReview,
          ),
          createCompanionCallback: ({
            Value<int> cardId = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> elapsedDays = const Value.absent(),
            Value<int> scheduledDays = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<String> state = const Value.absent(),
            required int due,
            Value<int?> lastReview = const Value.absent(),
          }) =>
              SrsCardStateTableCompanion.insert(
            cardId: cardId,
            stability: stability,
            difficulty: difficulty,
            elapsedDays: elapsedDays,
            scheduledDays: scheduledDays,
            reps: reps,
            lapses: lapses,
            state: state,
            due: due,
            lastReview: lastReview,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SrsCardStateTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (cardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cardId,
                    referencedTable:
                        $$SrsCardStateTableTableReferences._cardIdTable(db),
                    referencedColumn:
                        $$SrsCardStateTableTableReferences._cardIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$SrsCardStateTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SrsCardStateTableTable,
    SrsCardStateTableData,
    $$SrsCardStateTableTableFilterComposer,
    $$SrsCardStateTableTableOrderingComposer,
    $$SrsCardStateTableTableAnnotationComposer,
    $$SrsCardStateTableTableCreateCompanionBuilder,
    $$SrsCardStateTableTableUpdateCompanionBuilder,
    (SrsCardStateTableData, $$SrsCardStateTableTableReferences),
    SrsCardStateTableData,
    PrefetchHooks Function({bool cardId})>;
typedef $$SrsReviewLogTableTableCreateCompanionBuilder
    = SrsReviewLogTableCompanion Function({
  Value<int> id,
  required int cardId,
  required int reviewedAt,
  required int rating,
  required int scheduledDays,
  required int elapsedDays,
  required String stateBefore,
  required String stateAfter,
});
typedef $$SrsReviewLogTableTableUpdateCompanionBuilder
    = SrsReviewLogTableCompanion Function({
  Value<int> id,
  Value<int> cardId,
  Value<int> reviewedAt,
  Value<int> rating,
  Value<int> scheduledDays,
  Value<int> elapsedDays,
  Value<String> stateBefore,
  Value<String> stateAfter,
});

final class $$SrsReviewLogTableTableReferences extends BaseReferences<
    _$AppDatabase, $SrsReviewLogTableTable, SrsReviewLogTableData> {
  $$SrsReviewLogTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CardsTableTable _cardIdTable(_$AppDatabase db) =>
      db.cardsTable.createAlias(
          $_aliasNameGenerator(db.srsReviewLogTable.cardId, db.cardsTable.id));

  $$CardsTableTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$CardsTableTableTableManager($_db, $_db.cardsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SrsReviewLogTableTableFilterComposer
    extends Composer<_$AppDatabase, $SrsReviewLogTableTable> {
  $$SrsReviewLogTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewedAt => $composableBuilder(
      column: $table.reviewedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stateBefore => $composableBuilder(
      column: $table.stateBefore, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stateAfter => $composableBuilder(
      column: $table.stateAfter, builder: (column) => ColumnFilters(column));

  $$CardsTableTableFilterComposer get cardId {
    final $$CardsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableFilterComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsReviewLogTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsReviewLogTableTable> {
  $$SrsReviewLogTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewedAt => $composableBuilder(
      column: $table.reviewedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stateBefore => $composableBuilder(
      column: $table.stateBefore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stateAfter => $composableBuilder(
      column: $table.stateAfter, builder: (column) => ColumnOrderings(column));

  $$CardsTableTableOrderingComposer get cardId {
    final $$CardsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableOrderingComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsReviewLogTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsReviewLogTableTable> {
  $$SrsReviewLogTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reviewedAt => $composableBuilder(
      column: $table.reviewedAt, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => column);

  GeneratedColumn<int> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => column);

  GeneratedColumn<String> get stateBefore => $composableBuilder(
      column: $table.stateBefore, builder: (column) => column);

  GeneratedColumn<String> get stateAfter => $composableBuilder(
      column: $table.stateAfter, builder: (column) => column);

  $$CardsTableTableAnnotationComposer get cardId {
    final $$CardsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cardsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.cardsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SrsReviewLogTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SrsReviewLogTableTable,
    SrsReviewLogTableData,
    $$SrsReviewLogTableTableFilterComposer,
    $$SrsReviewLogTableTableOrderingComposer,
    $$SrsReviewLogTableTableAnnotationComposer,
    $$SrsReviewLogTableTableCreateCompanionBuilder,
    $$SrsReviewLogTableTableUpdateCompanionBuilder,
    (SrsReviewLogTableData, $$SrsReviewLogTableTableReferences),
    SrsReviewLogTableData,
    PrefetchHooks Function({bool cardId})> {
  $$SrsReviewLogTableTableTableManager(
      _$AppDatabase db, $SrsReviewLogTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsReviewLogTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsReviewLogTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsReviewLogTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> cardId = const Value.absent(),
            Value<int> reviewedAt = const Value.absent(),
            Value<int> rating = const Value.absent(),
            Value<int> scheduledDays = const Value.absent(),
            Value<int> elapsedDays = const Value.absent(),
            Value<String> stateBefore = const Value.absent(),
            Value<String> stateAfter = const Value.absent(),
          }) =>
              SrsReviewLogTableCompanion(
            id: id,
            cardId: cardId,
            reviewedAt: reviewedAt,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            stateBefore: stateBefore,
            stateAfter: stateAfter,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int cardId,
            required int reviewedAt,
            required int rating,
            required int scheduledDays,
            required int elapsedDays,
            required String stateBefore,
            required String stateAfter,
          }) =>
              SrsReviewLogTableCompanion.insert(
            id: id,
            cardId: cardId,
            reviewedAt: reviewedAt,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            stateBefore: stateBefore,
            stateAfter: stateAfter,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SrsReviewLogTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (cardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cardId,
                    referencedTable:
                        $$SrsReviewLogTableTableReferences._cardIdTable(db),
                    referencedColumn:
                        $$SrsReviewLogTableTableReferences._cardIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$SrsReviewLogTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SrsReviewLogTableTable,
    SrsReviewLogTableData,
    $$SrsReviewLogTableTableFilterComposer,
    $$SrsReviewLogTableTableOrderingComposer,
    $$SrsReviewLogTableTableAnnotationComposer,
    $$SrsReviewLogTableTableCreateCompanionBuilder,
    $$SrsReviewLogTableTableUpdateCompanionBuilder,
    (SrsReviewLogTableData, $$SrsReviewLogTableTableReferences),
    SrsReviewLogTableData,
    PrefetchHooks Function({bool cardId})>;
typedef $$FsrsGlobalParamsTableTableCreateCompanionBuilder
    = FsrsGlobalParamsTableCompanion Function({
  Value<int> id,
  Value<double> w0,
  Value<double> w1,
  Value<double> w2,
  Value<double> w3,
  Value<double> w4,
  Value<double> w5,
  Value<double> w6,
  Value<double> w7,
  Value<double> w8,
  Value<double> w9,
  Value<double> w10,
  Value<double> w11,
  Value<double> w12,
  Value<double> w13,
  Value<double> w14,
  Value<double> w15,
  Value<double> w16,
  Value<double> w17,
  Value<double> w18,
  required int updatedAt,
});
typedef $$FsrsGlobalParamsTableTableUpdateCompanionBuilder
    = FsrsGlobalParamsTableCompanion Function({
  Value<int> id,
  Value<double> w0,
  Value<double> w1,
  Value<double> w2,
  Value<double> w3,
  Value<double> w4,
  Value<double> w5,
  Value<double> w6,
  Value<double> w7,
  Value<double> w8,
  Value<double> w9,
  Value<double> w10,
  Value<double> w11,
  Value<double> w12,
  Value<double> w13,
  Value<double> w14,
  Value<double> w15,
  Value<double> w16,
  Value<double> w17,
  Value<double> w18,
  Value<int> updatedAt,
});

class $$FsrsGlobalParamsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FsrsGlobalParamsTableTable> {
  $$FsrsGlobalParamsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w0 => $composableBuilder(
      column: $table.w0, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w1 => $composableBuilder(
      column: $table.w1, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w2 => $composableBuilder(
      column: $table.w2, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w3 => $composableBuilder(
      column: $table.w3, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w4 => $composableBuilder(
      column: $table.w4, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w5 => $composableBuilder(
      column: $table.w5, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w6 => $composableBuilder(
      column: $table.w6, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w7 => $composableBuilder(
      column: $table.w7, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w8 => $composableBuilder(
      column: $table.w8, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w9 => $composableBuilder(
      column: $table.w9, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w10 => $composableBuilder(
      column: $table.w10, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w11 => $composableBuilder(
      column: $table.w11, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w12 => $composableBuilder(
      column: $table.w12, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w13 => $composableBuilder(
      column: $table.w13, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w14 => $composableBuilder(
      column: $table.w14, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w15 => $composableBuilder(
      column: $table.w15, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w16 => $composableBuilder(
      column: $table.w16, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w17 => $composableBuilder(
      column: $table.w17, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get w18 => $composableBuilder(
      column: $table.w18, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$FsrsGlobalParamsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FsrsGlobalParamsTableTable> {
  $$FsrsGlobalParamsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w0 => $composableBuilder(
      column: $table.w0, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w1 => $composableBuilder(
      column: $table.w1, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w2 => $composableBuilder(
      column: $table.w2, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w3 => $composableBuilder(
      column: $table.w3, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w4 => $composableBuilder(
      column: $table.w4, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w5 => $composableBuilder(
      column: $table.w5, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w6 => $composableBuilder(
      column: $table.w6, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w7 => $composableBuilder(
      column: $table.w7, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w8 => $composableBuilder(
      column: $table.w8, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w9 => $composableBuilder(
      column: $table.w9, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w10 => $composableBuilder(
      column: $table.w10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w11 => $composableBuilder(
      column: $table.w11, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w12 => $composableBuilder(
      column: $table.w12, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w13 => $composableBuilder(
      column: $table.w13, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w14 => $composableBuilder(
      column: $table.w14, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w15 => $composableBuilder(
      column: $table.w15, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w16 => $composableBuilder(
      column: $table.w16, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w17 => $composableBuilder(
      column: $table.w17, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get w18 => $composableBuilder(
      column: $table.w18, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$FsrsGlobalParamsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FsrsGlobalParamsTableTable> {
  $$FsrsGlobalParamsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get w0 =>
      $composableBuilder(column: $table.w0, builder: (column) => column);

  GeneratedColumn<double> get w1 =>
      $composableBuilder(column: $table.w1, builder: (column) => column);

  GeneratedColumn<double> get w2 =>
      $composableBuilder(column: $table.w2, builder: (column) => column);

  GeneratedColumn<double> get w3 =>
      $composableBuilder(column: $table.w3, builder: (column) => column);

  GeneratedColumn<double> get w4 =>
      $composableBuilder(column: $table.w4, builder: (column) => column);

  GeneratedColumn<double> get w5 =>
      $composableBuilder(column: $table.w5, builder: (column) => column);

  GeneratedColumn<double> get w6 =>
      $composableBuilder(column: $table.w6, builder: (column) => column);

  GeneratedColumn<double> get w7 =>
      $composableBuilder(column: $table.w7, builder: (column) => column);

  GeneratedColumn<double> get w8 =>
      $composableBuilder(column: $table.w8, builder: (column) => column);

  GeneratedColumn<double> get w9 =>
      $composableBuilder(column: $table.w9, builder: (column) => column);

  GeneratedColumn<double> get w10 =>
      $composableBuilder(column: $table.w10, builder: (column) => column);

  GeneratedColumn<double> get w11 =>
      $composableBuilder(column: $table.w11, builder: (column) => column);

  GeneratedColumn<double> get w12 =>
      $composableBuilder(column: $table.w12, builder: (column) => column);

  GeneratedColumn<double> get w13 =>
      $composableBuilder(column: $table.w13, builder: (column) => column);

  GeneratedColumn<double> get w14 =>
      $composableBuilder(column: $table.w14, builder: (column) => column);

  GeneratedColumn<double> get w15 =>
      $composableBuilder(column: $table.w15, builder: (column) => column);

  GeneratedColumn<double> get w16 =>
      $composableBuilder(column: $table.w16, builder: (column) => column);

  GeneratedColumn<double> get w17 =>
      $composableBuilder(column: $table.w17, builder: (column) => column);

  GeneratedColumn<double> get w18 =>
      $composableBuilder(column: $table.w18, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FsrsGlobalParamsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FsrsGlobalParamsTableTable,
    FsrsGlobalParamsTableData,
    $$FsrsGlobalParamsTableTableFilterComposer,
    $$FsrsGlobalParamsTableTableOrderingComposer,
    $$FsrsGlobalParamsTableTableAnnotationComposer,
    $$FsrsGlobalParamsTableTableCreateCompanionBuilder,
    $$FsrsGlobalParamsTableTableUpdateCompanionBuilder,
    (
      FsrsGlobalParamsTableData,
      BaseReferences<_$AppDatabase, $FsrsGlobalParamsTableTable,
          FsrsGlobalParamsTableData>
    ),
    FsrsGlobalParamsTableData,
    PrefetchHooks Function()> {
  $$FsrsGlobalParamsTableTableTableManager(
      _$AppDatabase db, $FsrsGlobalParamsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FsrsGlobalParamsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$FsrsGlobalParamsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FsrsGlobalParamsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> w0 = const Value.absent(),
            Value<double> w1 = const Value.absent(),
            Value<double> w2 = const Value.absent(),
            Value<double> w3 = const Value.absent(),
            Value<double> w4 = const Value.absent(),
            Value<double> w5 = const Value.absent(),
            Value<double> w6 = const Value.absent(),
            Value<double> w7 = const Value.absent(),
            Value<double> w8 = const Value.absent(),
            Value<double> w9 = const Value.absent(),
            Value<double> w10 = const Value.absent(),
            Value<double> w11 = const Value.absent(),
            Value<double> w12 = const Value.absent(),
            Value<double> w13 = const Value.absent(),
            Value<double> w14 = const Value.absent(),
            Value<double> w15 = const Value.absent(),
            Value<double> w16 = const Value.absent(),
            Value<double> w17 = const Value.absent(),
            Value<double> w18 = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
          }) =>
              FsrsGlobalParamsTableCompanion(
            id: id,
            w0: w0,
            w1: w1,
            w2: w2,
            w3: w3,
            w4: w4,
            w5: w5,
            w6: w6,
            w7: w7,
            w8: w8,
            w9: w9,
            w10: w10,
            w11: w11,
            w12: w12,
            w13: w13,
            w14: w14,
            w15: w15,
            w16: w16,
            w17: w17,
            w18: w18,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> w0 = const Value.absent(),
            Value<double> w1 = const Value.absent(),
            Value<double> w2 = const Value.absent(),
            Value<double> w3 = const Value.absent(),
            Value<double> w4 = const Value.absent(),
            Value<double> w5 = const Value.absent(),
            Value<double> w6 = const Value.absent(),
            Value<double> w7 = const Value.absent(),
            Value<double> w8 = const Value.absent(),
            Value<double> w9 = const Value.absent(),
            Value<double> w10 = const Value.absent(),
            Value<double> w11 = const Value.absent(),
            Value<double> w12 = const Value.absent(),
            Value<double> w13 = const Value.absent(),
            Value<double> w14 = const Value.absent(),
            Value<double> w15 = const Value.absent(),
            Value<double> w16 = const Value.absent(),
            Value<double> w17 = const Value.absent(),
            Value<double> w18 = const Value.absent(),
            required int updatedAt,
          }) =>
              FsrsGlobalParamsTableCompanion.insert(
            id: id,
            w0: w0,
            w1: w1,
            w2: w2,
            w3: w3,
            w4: w4,
            w5: w5,
            w6: w6,
            w7: w7,
            w8: w8,
            w9: w9,
            w10: w10,
            w11: w11,
            w12: w12,
            w13: w13,
            w14: w14,
            w15: w15,
            w16: w16,
            w17: w17,
            w18: w18,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FsrsGlobalParamsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $FsrsGlobalParamsTableTable,
        FsrsGlobalParamsTableData,
        $$FsrsGlobalParamsTableTableFilterComposer,
        $$FsrsGlobalParamsTableTableOrderingComposer,
        $$FsrsGlobalParamsTableTableAnnotationComposer,
        $$FsrsGlobalParamsTableTableCreateCompanionBuilder,
        $$FsrsGlobalParamsTableTableUpdateCompanionBuilder,
        (
          FsrsGlobalParamsTableData,
          BaseReferences<_$AppDatabase, $FsrsGlobalParamsTableTable,
              FsrsGlobalParamsTableData>
        ),
        FsrsGlobalParamsTableData,
        PrefetchHooks Function()>;
typedef $$KgNodesTableTableCreateCompanionBuilder = KgNodesTableCompanion
    Function({
  Value<int> id,
  required String conceptType,
  required String conceptKey,
  required String label,
  Value<double> proficiency,
  Value<int?> lastPracticed,
});
typedef $$KgNodesTableTableUpdateCompanionBuilder = KgNodesTableCompanion
    Function({
  Value<int> id,
  Value<String> conceptType,
  Value<String> conceptKey,
  Value<String> label,
  Value<double> proficiency,
  Value<int?> lastPracticed,
});

class $$KgNodesTableTableFilterComposer
    extends Composer<_$AppDatabase, $KgNodesTableTable> {
  $$KgNodesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get conceptType => $composableBuilder(
      column: $table.conceptType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get conceptKey => $composableBuilder(
      column: $table.conceptKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get proficiency => $composableBuilder(
      column: $table.proficiency, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastPracticed => $composableBuilder(
      column: $table.lastPracticed, builder: (column) => ColumnFilters(column));
}

class $$KgNodesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $KgNodesTableTable> {
  $$KgNodesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get conceptType => $composableBuilder(
      column: $table.conceptType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get conceptKey => $composableBuilder(
      column: $table.conceptKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get proficiency => $composableBuilder(
      column: $table.proficiency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastPracticed => $composableBuilder(
      column: $table.lastPracticed,
      builder: (column) => ColumnOrderings(column));
}

class $$KgNodesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $KgNodesTableTable> {
  $$KgNodesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get conceptType => $composableBuilder(
      column: $table.conceptType, builder: (column) => column);

  GeneratedColumn<String> get conceptKey => $composableBuilder(
      column: $table.conceptKey, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<double> get proficiency => $composableBuilder(
      column: $table.proficiency, builder: (column) => column);

  GeneratedColumn<int> get lastPracticed => $composableBuilder(
      column: $table.lastPracticed, builder: (column) => column);
}

class $$KgNodesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KgNodesTableTable,
    KgNodesTableData,
    $$KgNodesTableTableFilterComposer,
    $$KgNodesTableTableOrderingComposer,
    $$KgNodesTableTableAnnotationComposer,
    $$KgNodesTableTableCreateCompanionBuilder,
    $$KgNodesTableTableUpdateCompanionBuilder,
    (
      KgNodesTableData,
      BaseReferences<_$AppDatabase, $KgNodesTableTable, KgNodesTableData>
    ),
    KgNodesTableData,
    PrefetchHooks Function()> {
  $$KgNodesTableTableTableManager(_$AppDatabase db, $KgNodesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KgNodesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KgNodesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KgNodesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> conceptType = const Value.absent(),
            Value<String> conceptKey = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<double> proficiency = const Value.absent(),
            Value<int?> lastPracticed = const Value.absent(),
          }) =>
              KgNodesTableCompanion(
            id: id,
            conceptType: conceptType,
            conceptKey: conceptKey,
            label: label,
            proficiency: proficiency,
            lastPracticed: lastPracticed,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String conceptType,
            required String conceptKey,
            required String label,
            Value<double> proficiency = const Value.absent(),
            Value<int?> lastPracticed = const Value.absent(),
          }) =>
              KgNodesTableCompanion.insert(
            id: id,
            conceptType: conceptType,
            conceptKey: conceptKey,
            label: label,
            proficiency: proficiency,
            lastPracticed: lastPracticed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$KgNodesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KgNodesTableTable,
    KgNodesTableData,
    $$KgNodesTableTableFilterComposer,
    $$KgNodesTableTableOrderingComposer,
    $$KgNodesTableTableAnnotationComposer,
    $$KgNodesTableTableCreateCompanionBuilder,
    $$KgNodesTableTableUpdateCompanionBuilder,
    (
      KgNodesTableData,
      BaseReferences<_$AppDatabase, $KgNodesTableTable, KgNodesTableData>
    ),
    KgNodesTableData,
    PrefetchHooks Function()>;
typedef $$KgEdgesTableTableCreateCompanionBuilder = KgEdgesTableCompanion
    Function({
  Value<int> id,
  required int sourceId,
  required int targetId,
  required String edgeType,
  Value<double> weight,
});
typedef $$KgEdgesTableTableUpdateCompanionBuilder = KgEdgesTableCompanion
    Function({
  Value<int> id,
  Value<int> sourceId,
  Value<int> targetId,
  Value<String> edgeType,
  Value<double> weight,
});

final class $$KgEdgesTableTableReferences extends BaseReferences<_$AppDatabase,
    $KgEdgesTableTable, KgEdgesTableData> {
  $$KgEdgesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KgNodesTableTable _sourceIdTable(_$AppDatabase db) =>
      db.kgNodesTable.createAlias(
          $_aliasNameGenerator(db.kgEdgesTable.sourceId, db.kgNodesTable.id));

  $$KgNodesTableTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$KgNodesTableTableTableManager($_db, $_db.kgNodesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $KgNodesTableTable _targetIdTable(_$AppDatabase db) =>
      db.kgNodesTable.createAlias(
          $_aliasNameGenerator(db.kgEdgesTable.targetId, db.kgNodesTable.id));

  $$KgNodesTableTableProcessedTableManager get targetId {
    final $_column = $_itemColumn<int>('target_id')!;

    final manager = $$KgNodesTableTableTableManager($_db, $_db.kgNodesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$KgEdgesTableTableFilterComposer
    extends Composer<_$AppDatabase, $KgEdgesTableTable> {
  $$KgEdgesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get edgeType => $composableBuilder(
      column: $table.edgeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnFilters(column));

  $$KgNodesTableTableFilterComposer get sourceId {
    final $$KgNodesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableFilterComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KgNodesTableTableFilterComposer get targetId {
    final $$KgNodesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableFilterComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KgEdgesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $KgEdgesTableTable> {
  $$KgEdgesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get edgeType => $composableBuilder(
      column: $table.edgeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnOrderings(column));

  $$KgNodesTableTableOrderingComposer get sourceId {
    final $$KgNodesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableOrderingComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KgNodesTableTableOrderingComposer get targetId {
    final $$KgNodesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableOrderingComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KgEdgesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $KgEdgesTableTable> {
  $$KgEdgesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get edgeType =>
      $composableBuilder(column: $table.edgeType, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  $$KgNodesTableTableAnnotationComposer get sourceId {
    final $$KgNodesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KgNodesTableTableAnnotationComposer get targetId {
    final $$KgNodesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kgNodesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KgNodesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.kgNodesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KgEdgesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KgEdgesTableTable,
    KgEdgesTableData,
    $$KgEdgesTableTableFilterComposer,
    $$KgEdgesTableTableOrderingComposer,
    $$KgEdgesTableTableAnnotationComposer,
    $$KgEdgesTableTableCreateCompanionBuilder,
    $$KgEdgesTableTableUpdateCompanionBuilder,
    (KgEdgesTableData, $$KgEdgesTableTableReferences),
    KgEdgesTableData,
    PrefetchHooks Function({bool sourceId, bool targetId})> {
  $$KgEdgesTableTableTableManager(_$AppDatabase db, $KgEdgesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KgEdgesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KgEdgesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KgEdgesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> sourceId = const Value.absent(),
            Value<int> targetId = const Value.absent(),
            Value<String> edgeType = const Value.absent(),
            Value<double> weight = const Value.absent(),
          }) =>
              KgEdgesTableCompanion(
            id: id,
            sourceId: sourceId,
            targetId: targetId,
            edgeType: edgeType,
            weight: weight,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int sourceId,
            required int targetId,
            required String edgeType,
            Value<double> weight = const Value.absent(),
          }) =>
              KgEdgesTableCompanion.insert(
            id: id,
            sourceId: sourceId,
            targetId: targetId,
            edgeType: edgeType,
            weight: weight,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$KgEdgesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sourceId = false, targetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (sourceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sourceId,
                    referencedTable:
                        $$KgEdgesTableTableReferences._sourceIdTable(db),
                    referencedColumn:
                        $$KgEdgesTableTableReferences._sourceIdTable(db).id,
                  ) as T;
                }
                if (targetId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.targetId,
                    referencedTable:
                        $$KgEdgesTableTableReferences._targetIdTable(db),
                    referencedColumn:
                        $$KgEdgesTableTableReferences._targetIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$KgEdgesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KgEdgesTableTable,
    KgEdgesTableData,
    $$KgEdgesTableTableFilterComposer,
    $$KgEdgesTableTableOrderingComposer,
    $$KgEdgesTableTableAnnotationComposer,
    $$KgEdgesTableTableCreateCompanionBuilder,
    $$KgEdgesTableTableUpdateCompanionBuilder,
    (KgEdgesTableData, $$KgEdgesTableTableReferences),
    KgEdgesTableData,
    PrefetchHooks Function({bool sourceId, bool targetId})>;
typedef $$NarrativeStateTableTableCreateCompanionBuilder
    = NarrativeStateTableCompanion Function({
  Value<int> id,
  Value<int> currentChapter,
  Value<int> currentScene,
  Value<String> sceneFlagsJson,
  Value<String> npcRelationshipJson,
});
typedef $$NarrativeStateTableTableUpdateCompanionBuilder
    = NarrativeStateTableCompanion Function({
  Value<int> id,
  Value<int> currentChapter,
  Value<int> currentScene,
  Value<String> sceneFlagsJson,
  Value<String> npcRelationshipJson,
});

class $$NarrativeStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $NarrativeStateTableTable> {
  $$NarrativeStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentChapter => $composableBuilder(
      column: $table.currentChapter,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentScene => $composableBuilder(
      column: $table.currentScene, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sceneFlagsJson => $composableBuilder(
      column: $table.sceneFlagsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get npcRelationshipJson => $composableBuilder(
      column: $table.npcRelationshipJson,
      builder: (column) => ColumnFilters(column));
}

class $$NarrativeStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NarrativeStateTableTable> {
  $$NarrativeStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentChapter => $composableBuilder(
      column: $table.currentChapter,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentScene => $composableBuilder(
      column: $table.currentScene,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sceneFlagsJson => $composableBuilder(
      column: $table.sceneFlagsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get npcRelationshipJson => $composableBuilder(
      column: $table.npcRelationshipJson,
      builder: (column) => ColumnOrderings(column));
}

class $$NarrativeStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NarrativeStateTableTable> {
  $$NarrativeStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentChapter => $composableBuilder(
      column: $table.currentChapter, builder: (column) => column);

  GeneratedColumn<int> get currentScene => $composableBuilder(
      column: $table.currentScene, builder: (column) => column);

  GeneratedColumn<String> get sceneFlagsJson => $composableBuilder(
      column: $table.sceneFlagsJson, builder: (column) => column);

  GeneratedColumn<String> get npcRelationshipJson => $composableBuilder(
      column: $table.npcRelationshipJson, builder: (column) => column);
}

class $$NarrativeStateTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NarrativeStateTableTable,
    NarrativeStateTableData,
    $$NarrativeStateTableTableFilterComposer,
    $$NarrativeStateTableTableOrderingComposer,
    $$NarrativeStateTableTableAnnotationComposer,
    $$NarrativeStateTableTableCreateCompanionBuilder,
    $$NarrativeStateTableTableUpdateCompanionBuilder,
    (
      NarrativeStateTableData,
      BaseReferences<_$AppDatabase, $NarrativeStateTableTable,
          NarrativeStateTableData>
    ),
    NarrativeStateTableData,
    PrefetchHooks Function()> {
  $$NarrativeStateTableTableTableManager(
      _$AppDatabase db, $NarrativeStateTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NarrativeStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NarrativeStateTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NarrativeStateTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> currentChapter = const Value.absent(),
            Value<int> currentScene = const Value.absent(),
            Value<String> sceneFlagsJson = const Value.absent(),
            Value<String> npcRelationshipJson = const Value.absent(),
          }) =>
              NarrativeStateTableCompanion(
            id: id,
            currentChapter: currentChapter,
            currentScene: currentScene,
            sceneFlagsJson: sceneFlagsJson,
            npcRelationshipJson: npcRelationshipJson,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> currentChapter = const Value.absent(),
            Value<int> currentScene = const Value.absent(),
            Value<String> sceneFlagsJson = const Value.absent(),
            Value<String> npcRelationshipJson = const Value.absent(),
          }) =>
              NarrativeStateTableCompanion.insert(
            id: id,
            currentChapter: currentChapter,
            currentScene: currentScene,
            sceneFlagsJson: sceneFlagsJson,
            npcRelationshipJson: npcRelationshipJson,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NarrativeStateTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NarrativeStateTableTable,
    NarrativeStateTableData,
    $$NarrativeStateTableTableFilterComposer,
    $$NarrativeStateTableTableOrderingComposer,
    $$NarrativeStateTableTableAnnotationComposer,
    $$NarrativeStateTableTableCreateCompanionBuilder,
    $$NarrativeStateTableTableUpdateCompanionBuilder,
    (
      NarrativeStateTableData,
      BaseReferences<_$AppDatabase, $NarrativeStateTableTable,
          NarrativeStateTableData>
    ),
    NarrativeStateTableData,
    PrefetchHooks Function()>;
typedef $$NarrativeScenesTableTableCreateCompanionBuilder
    = NarrativeScenesTableCompanion Function({
  Value<int> id,
  required int chapter,
  required int sceneNumber,
  Value<String> requiredCardsJson,
  Value<String> requiredSkillsJson,
  required String dialogueAsset,
});
typedef $$NarrativeScenesTableTableUpdateCompanionBuilder
    = NarrativeScenesTableCompanion Function({
  Value<int> id,
  Value<int> chapter,
  Value<int> sceneNumber,
  Value<String> requiredCardsJson,
  Value<String> requiredSkillsJson,
  Value<String> dialogueAsset,
});

class $$NarrativeScenesTableTableFilterComposer
    extends Composer<_$AppDatabase, $NarrativeScenesTableTable> {
  $$NarrativeScenesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get chapter => $composableBuilder(
      column: $table.chapter, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sceneNumber => $composableBuilder(
      column: $table.sceneNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get requiredCardsJson => $composableBuilder(
      column: $table.requiredCardsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get requiredSkillsJson => $composableBuilder(
      column: $table.requiredSkillsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dialogueAsset => $composableBuilder(
      column: $table.dialogueAsset, builder: (column) => ColumnFilters(column));
}

class $$NarrativeScenesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NarrativeScenesTableTable> {
  $$NarrativeScenesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get chapter => $composableBuilder(
      column: $table.chapter, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sceneNumber => $composableBuilder(
      column: $table.sceneNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get requiredCardsJson => $composableBuilder(
      column: $table.requiredCardsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get requiredSkillsJson => $composableBuilder(
      column: $table.requiredSkillsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dialogueAsset => $composableBuilder(
      column: $table.dialogueAsset,
      builder: (column) => ColumnOrderings(column));
}

class $$NarrativeScenesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NarrativeScenesTableTable> {
  $$NarrativeScenesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<int> get sceneNumber => $composableBuilder(
      column: $table.sceneNumber, builder: (column) => column);

  GeneratedColumn<String> get requiredCardsJson => $composableBuilder(
      column: $table.requiredCardsJson, builder: (column) => column);

  GeneratedColumn<String> get requiredSkillsJson => $composableBuilder(
      column: $table.requiredSkillsJson, builder: (column) => column);

  GeneratedColumn<String> get dialogueAsset => $composableBuilder(
      column: $table.dialogueAsset, builder: (column) => column);
}

class $$NarrativeScenesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NarrativeScenesTableTable,
    NarrativeScenesTableData,
    $$NarrativeScenesTableTableFilterComposer,
    $$NarrativeScenesTableTableOrderingComposer,
    $$NarrativeScenesTableTableAnnotationComposer,
    $$NarrativeScenesTableTableCreateCompanionBuilder,
    $$NarrativeScenesTableTableUpdateCompanionBuilder,
    (
      NarrativeScenesTableData,
      BaseReferences<_$AppDatabase, $NarrativeScenesTableTable,
          NarrativeScenesTableData>
    ),
    NarrativeScenesTableData,
    PrefetchHooks Function()> {
  $$NarrativeScenesTableTableTableManager(
      _$AppDatabase db, $NarrativeScenesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NarrativeScenesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NarrativeScenesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NarrativeScenesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> chapter = const Value.absent(),
            Value<int> sceneNumber = const Value.absent(),
            Value<String> requiredCardsJson = const Value.absent(),
            Value<String> requiredSkillsJson = const Value.absent(),
            Value<String> dialogueAsset = const Value.absent(),
          }) =>
              NarrativeScenesTableCompanion(
            id: id,
            chapter: chapter,
            sceneNumber: sceneNumber,
            requiredCardsJson: requiredCardsJson,
            requiredSkillsJson: requiredSkillsJson,
            dialogueAsset: dialogueAsset,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int chapter,
            required int sceneNumber,
            Value<String> requiredCardsJson = const Value.absent(),
            Value<String> requiredSkillsJson = const Value.absent(),
            required String dialogueAsset,
          }) =>
              NarrativeScenesTableCompanion.insert(
            id: id,
            chapter: chapter,
            sceneNumber: sceneNumber,
            requiredCardsJson: requiredCardsJson,
            requiredSkillsJson: requiredSkillsJson,
            dialogueAsset: dialogueAsset,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NarrativeScenesTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $NarrativeScenesTableTable,
        NarrativeScenesTableData,
        $$NarrativeScenesTableTableFilterComposer,
        $$NarrativeScenesTableTableOrderingComposer,
        $$NarrativeScenesTableTableAnnotationComposer,
        $$NarrativeScenesTableTableCreateCompanionBuilder,
        $$NarrativeScenesTableTableUpdateCompanionBuilder,
        (
          NarrativeScenesTableData,
          BaseReferences<_$AppDatabase, $NarrativeScenesTableTable,
              NarrativeScenesTableData>
        ),
        NarrativeScenesTableData,
        PrefetchHooks Function()>;
typedef $$UserProfileTableTableCreateCompanionBuilder
    = UserProfileTableCompanion Function({
  Value<int> id,
  Value<String> nativeLang,
  Value<String> targetLang,
  Value<String> proficiencyBand,
  Value<int> totalXp,
  Value<int> dailyNewCardCap,
  required int createdAt,
});
typedef $$UserProfileTableTableUpdateCompanionBuilder
    = UserProfileTableCompanion Function({
  Value<int> id,
  Value<String> nativeLang,
  Value<String> targetLang,
  Value<String> proficiencyBand,
  Value<int> totalXp,
  Value<int> dailyNewCardCap,
  Value<int> createdAt,
});

class $$UserProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get proficiencyBand => $composableBuilder(
      column: $table.proficiencyBand,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalXp => $composableBuilder(
      column: $table.totalXp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dailyNewCardCap => $composableBuilder(
      column: $table.dailyNewCardCap,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$UserProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get proficiencyBand => $composableBuilder(
      column: $table.proficiencyBand,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalXp => $composableBuilder(
      column: $table.totalXp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dailyNewCardCap => $composableBuilder(
      column: $table.dailyNewCardCap,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$UserProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nativeLang => $composableBuilder(
      column: $table.nativeLang, builder: (column) => column);

  GeneratedColumn<String> get targetLang => $composableBuilder(
      column: $table.targetLang, builder: (column) => column);

  GeneratedColumn<String> get proficiencyBand => $composableBuilder(
      column: $table.proficiencyBand, builder: (column) => column);

  GeneratedColumn<int> get totalXp =>
      $composableBuilder(column: $table.totalXp, builder: (column) => column);

  GeneratedColumn<int> get dailyNewCardCap => $composableBuilder(
      column: $table.dailyNewCardCap, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserProfileTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProfileTableTable,
    UserProfileTableData,
    $$UserProfileTableTableFilterComposer,
    $$UserProfileTableTableOrderingComposer,
    $$UserProfileTableTableAnnotationComposer,
    $$UserProfileTableTableCreateCompanionBuilder,
    $$UserProfileTableTableUpdateCompanionBuilder,
    (
      UserProfileTableData,
      BaseReferences<_$AppDatabase, $UserProfileTableTable,
          UserProfileTableData>
    ),
    UserProfileTableData,
    PrefetchHooks Function()> {
  $$UserProfileTableTableTableManager(
      _$AppDatabase db, $UserProfileTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nativeLang = const Value.absent(),
            Value<String> targetLang = const Value.absent(),
            Value<String> proficiencyBand = const Value.absent(),
            Value<int> totalXp = const Value.absent(),
            Value<int> dailyNewCardCap = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
          }) =>
              UserProfileTableCompanion(
            id: id,
            nativeLang: nativeLang,
            targetLang: targetLang,
            proficiencyBand: proficiencyBand,
            totalXp: totalXp,
            dailyNewCardCap: dailyNewCardCap,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nativeLang = const Value.absent(),
            Value<String> targetLang = const Value.absent(),
            Value<String> proficiencyBand = const Value.absent(),
            Value<int> totalXp = const Value.absent(),
            Value<int> dailyNewCardCap = const Value.absent(),
            required int createdAt,
          }) =>
              UserProfileTableCompanion.insert(
            id: id,
            nativeLang: nativeLang,
            targetLang: targetLang,
            proficiencyBand: proficiencyBand,
            totalXp: totalXp,
            dailyNewCardCap: dailyNewCardCap,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserProfileTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProfileTableTable,
    UserProfileTableData,
    $$UserProfileTableTableFilterComposer,
    $$UserProfileTableTableOrderingComposer,
    $$UserProfileTableTableAnnotationComposer,
    $$UserProfileTableTableCreateCompanionBuilder,
    $$UserProfileTableTableUpdateCompanionBuilder,
    (
      UserProfileTableData,
      BaseReferences<_$AppDatabase, $UserProfileTableTable,
          UserProfileTableData>
    ),
    UserProfileTableData,
    PrefetchHooks Function()>;
typedef $$StreakStateTableTableCreateCompanionBuilder
    = StreakStateTableCompanion Function({
  Value<int> id,
  Value<int> currentStreak,
  Value<int> longestStreak,
  Value<String> lastActiveDate,
  Value<int> freezeCount,
  Value<int> totalDaysPracticed,
});
typedef $$StreakStateTableTableUpdateCompanionBuilder
    = StreakStateTableCompanion Function({
  Value<int> id,
  Value<int> currentStreak,
  Value<int> longestStreak,
  Value<String> lastActiveDate,
  Value<int> freezeCount,
  Value<int> totalDaysPracticed,
});

class $$StreakStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentStreak => $composableBuilder(
      column: $table.currentStreak, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get longestStreak => $composableBuilder(
      column: $table.longestStreak, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get freezeCount => $composableBuilder(
      column: $table.freezeCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalDaysPracticed => $composableBuilder(
      column: $table.totalDaysPracticed,
      builder: (column) => ColumnFilters(column));
}

class $$StreakStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentStreak => $composableBuilder(
      column: $table.currentStreak,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get longestStreak => $composableBuilder(
      column: $table.longestStreak,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get freezeCount => $composableBuilder(
      column: $table.freezeCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalDaysPracticed => $composableBuilder(
      column: $table.totalDaysPracticed,
      builder: (column) => ColumnOrderings(column));
}

class $$StreakStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentStreak => $composableBuilder(
      column: $table.currentStreak, builder: (column) => column);

  GeneratedColumn<int> get longestStreak => $composableBuilder(
      column: $table.longestStreak, builder: (column) => column);

  GeneratedColumn<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate, builder: (column) => column);

  GeneratedColumn<int> get freezeCount => $composableBuilder(
      column: $table.freezeCount, builder: (column) => column);

  GeneratedColumn<int> get totalDaysPracticed => $composableBuilder(
      column: $table.totalDaysPracticed, builder: (column) => column);
}

class $$StreakStateTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StreakStateTableTable,
    StreakStateTableData,
    $$StreakStateTableTableFilterComposer,
    $$StreakStateTableTableOrderingComposer,
    $$StreakStateTableTableAnnotationComposer,
    $$StreakStateTableTableCreateCompanionBuilder,
    $$StreakStateTableTableUpdateCompanionBuilder,
    (
      StreakStateTableData,
      BaseReferences<_$AppDatabase, $StreakStateTableTable,
          StreakStateTableData>
    ),
    StreakStateTableData,
    PrefetchHooks Function()> {
  $$StreakStateTableTableTableManager(
      _$AppDatabase db, $StreakStateTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakStateTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> currentStreak = const Value.absent(),
            Value<int> longestStreak = const Value.absent(),
            Value<String> lastActiveDate = const Value.absent(),
            Value<int> freezeCount = const Value.absent(),
            Value<int> totalDaysPracticed = const Value.absent(),
          }) =>
              StreakStateTableCompanion(
            id: id,
            currentStreak: currentStreak,
            longestStreak: longestStreak,
            lastActiveDate: lastActiveDate,
            freezeCount: freezeCount,
            totalDaysPracticed: totalDaysPracticed,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> currentStreak = const Value.absent(),
            Value<int> longestStreak = const Value.absent(),
            Value<String> lastActiveDate = const Value.absent(),
            Value<int> freezeCount = const Value.absent(),
            Value<int> totalDaysPracticed = const Value.absent(),
          }) =>
              StreakStateTableCompanion.insert(
            id: id,
            currentStreak: currentStreak,
            longestStreak: longestStreak,
            lastActiveDate: lastActiveDate,
            freezeCount: freezeCount,
            totalDaysPracticed: totalDaysPracticed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StreakStateTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StreakStateTableTable,
    StreakStateTableData,
    $$StreakStateTableTableFilterComposer,
    $$StreakStateTableTableOrderingComposer,
    $$StreakStateTableTableAnnotationComposer,
    $$StreakStateTableTableCreateCompanionBuilder,
    $$StreakStateTableTableUpdateCompanionBuilder,
    (
      StreakStateTableData,
      BaseReferences<_$AppDatabase, $StreakStateTableTable,
          StreakStateTableData>
    ),
    StreakStateTableData,
    PrefetchHooks Function()>;
typedef $$HabitRewardsLogTableTableCreateCompanionBuilder
    = HabitRewardsLogTableCompanion Function({
  Value<int> id,
  required int awardedAt,
  required String rewardType,
  Value<int?> amount,
  Value<String?> trigger,
});
typedef $$HabitRewardsLogTableTableUpdateCompanionBuilder
    = HabitRewardsLogTableCompanion Function({
  Value<int> id,
  Value<int> awardedAt,
  Value<String> rewardType,
  Value<int?> amount,
  Value<String?> trigger,
});

class $$HabitRewardsLogTableTableFilterComposer
    extends Composer<_$AppDatabase, $HabitRewardsLogTableTable> {
  $$HabitRewardsLogTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get awardedAt => $composableBuilder(
      column: $table.awardedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rewardType => $composableBuilder(
      column: $table.rewardType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get trigger => $composableBuilder(
      column: $table.trigger, builder: (column) => ColumnFilters(column));
}

class $$HabitRewardsLogTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitRewardsLogTableTable> {
  $$HabitRewardsLogTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get awardedAt => $composableBuilder(
      column: $table.awardedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rewardType => $composableBuilder(
      column: $table.rewardType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get trigger => $composableBuilder(
      column: $table.trigger, builder: (column) => ColumnOrderings(column));
}

class $$HabitRewardsLogTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitRewardsLogTableTable> {
  $$HabitRewardsLogTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get awardedAt =>
      $composableBuilder(column: $table.awardedAt, builder: (column) => column);

  GeneratedColumn<String> get rewardType => $composableBuilder(
      column: $table.rewardType, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);
}

class $$HabitRewardsLogTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HabitRewardsLogTableTable,
    HabitRewardsLogTableData,
    $$HabitRewardsLogTableTableFilterComposer,
    $$HabitRewardsLogTableTableOrderingComposer,
    $$HabitRewardsLogTableTableAnnotationComposer,
    $$HabitRewardsLogTableTableCreateCompanionBuilder,
    $$HabitRewardsLogTableTableUpdateCompanionBuilder,
    (
      HabitRewardsLogTableData,
      BaseReferences<_$AppDatabase, $HabitRewardsLogTableTable,
          HabitRewardsLogTableData>
    ),
    HabitRewardsLogTableData,
    PrefetchHooks Function()> {
  $$HabitRewardsLogTableTableTableManager(
      _$AppDatabase db, $HabitRewardsLogTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitRewardsLogTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitRewardsLogTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitRewardsLogTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> awardedAt = const Value.absent(),
            Value<String> rewardType = const Value.absent(),
            Value<int?> amount = const Value.absent(),
            Value<String?> trigger = const Value.absent(),
          }) =>
              HabitRewardsLogTableCompanion(
            id: id,
            awardedAt: awardedAt,
            rewardType: rewardType,
            amount: amount,
            trigger: trigger,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int awardedAt,
            required String rewardType,
            Value<int?> amount = const Value.absent(),
            Value<String?> trigger = const Value.absent(),
          }) =>
              HabitRewardsLogTableCompanion.insert(
            id: id,
            awardedAt: awardedAt,
            rewardType: rewardType,
            amount: amount,
            trigger: trigger,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HabitRewardsLogTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $HabitRewardsLogTableTable,
        HabitRewardsLogTableData,
        $$HabitRewardsLogTableTableFilterComposer,
        $$HabitRewardsLogTableTableOrderingComposer,
        $$HabitRewardsLogTableTableAnnotationComposer,
        $$HabitRewardsLogTableTableCreateCompanionBuilder,
        $$HabitRewardsLogTableTableUpdateCompanionBuilder,
        (
          HabitRewardsLogTableData,
          BaseReferences<_$AppDatabase, $HabitRewardsLogTableTable,
              HabitRewardsLogTableData>
        ),
        HabitRewardsLogTableData,
        PrefetchHooks Function()>;
typedef $$NarrowListeningTracksTableTableCreateCompanionBuilder
    = NarrowListeningTracksTableCompanion Function({
  Value<int> id,
  Value<int?> clusterId,
  required String title,
  Value<String?> speakerAccent,
  Value<int?> durationMs,
  required String filePath,
  Value<String?> transcriptJson,
  Value<bool> downloaded,
});
typedef $$NarrowListeningTracksTableTableUpdateCompanionBuilder
    = NarrowListeningTracksTableCompanion Function({
  Value<int> id,
  Value<int?> clusterId,
  Value<String> title,
  Value<String?> speakerAccent,
  Value<int?> durationMs,
  Value<String> filePath,
  Value<String?> transcriptJson,
  Value<bool> downloaded,
});

final class $$NarrowListeningTracksTableTableReferences extends BaseReferences<
    _$AppDatabase,
    $NarrowListeningTracksTableTable,
    NarrowListeningTracksTableData> {
  $$NarrowListeningTracksTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $VocabularyClustersTableTable _clusterIdTable(_$AppDatabase db) =>
      db.vocabularyClustersTable.createAlias($_aliasNameGenerator(
          db.narrowListeningTracksTable.clusterId,
          db.vocabularyClustersTable.id));

  $$VocabularyClustersTableTableProcessedTableManager? get clusterId {
    final $_column = $_itemColumn<int>('cluster_id');
    if ($_column == null) return null;
    final manager = $$VocabularyClustersTableTableTableManager(
            $_db, $_db.vocabularyClustersTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clusterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ListeningProgressTableTable,
      List<ListeningProgressTableData>> _listeningProgressTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.listeningProgressTable,
          aliasName: $_aliasNameGenerator(db.narrowListeningTracksTable.id,
              db.listeningProgressTable.trackId));

  $$ListeningProgressTableTableProcessedTableManager
      get listeningProgressTableRefs {
    final manager = $$ListeningProgressTableTableTableManager(
            $_db, $_db.listeningProgressTable)
        .filter((f) => f.trackId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_listeningProgressTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$NarrowListeningTracksTableTableFilterComposer
    extends Composer<_$AppDatabase, $NarrowListeningTracksTableTable> {
  $$NarrowListeningTracksTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get speakerAccent => $composableBuilder(
      column: $table.speakerAccent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptJson => $composableBuilder(
      column: $table.transcriptJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => ColumnFilters(column));

  $$VocabularyClustersTableTableFilterComposer get clusterId {
    final $$VocabularyClustersTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableFilterComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> listeningProgressTableRefs(
      Expression<bool> Function($$ListeningProgressTableTableFilterComposer f)
          f) {
    final $$ListeningProgressTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.listeningProgressTable,
            getReferencedColumn: (t) => t.trackId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ListeningProgressTableTableFilterComposer(
                  $db: $db,
                  $table: $db.listeningProgressTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$NarrowListeningTracksTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NarrowListeningTracksTableTable> {
  $$NarrowListeningTracksTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get speakerAccent => $composableBuilder(
      column: $table.speakerAccent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptJson => $composableBuilder(
      column: $table.transcriptJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => ColumnOrderings(column));

  $$VocabularyClustersTableTableOrderingComposer get clusterId {
    final $$VocabularyClustersTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$NarrowListeningTracksTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NarrowListeningTracksTableTable> {
  $$NarrowListeningTracksTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get speakerAccent => $composableBuilder(
      column: $table.speakerAccent, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get transcriptJson => $composableBuilder(
      column: $table.transcriptJson, builder: (column) => column);

  GeneratedColumn<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => column);

  $$VocabularyClustersTableTableAnnotationComposer get clusterId {
    final $$VocabularyClustersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clusterId,
            referencedTable: $db.vocabularyClustersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$VocabularyClustersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.vocabularyClustersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> listeningProgressTableRefs<T extends Object>(
      Expression<T> Function($$ListeningProgressTableTableAnnotationComposer a)
          f) {
    final $$ListeningProgressTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.listeningProgressTable,
            getReferencedColumn: (t) => t.trackId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ListeningProgressTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.listeningProgressTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$NarrowListeningTracksTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NarrowListeningTracksTableTable,
    NarrowListeningTracksTableData,
    $$NarrowListeningTracksTableTableFilterComposer,
    $$NarrowListeningTracksTableTableOrderingComposer,
    $$NarrowListeningTracksTableTableAnnotationComposer,
    $$NarrowListeningTracksTableTableCreateCompanionBuilder,
    $$NarrowListeningTracksTableTableUpdateCompanionBuilder,
    (
      NarrowListeningTracksTableData,
      $$NarrowListeningTracksTableTableReferences
    ),
    NarrowListeningTracksTableData,
    PrefetchHooks Function({bool clusterId, bool listeningProgressTableRefs})> {
  $$NarrowListeningTracksTableTableTableManager(
      _$AppDatabase db, $NarrowListeningTracksTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NarrowListeningTracksTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$NarrowListeningTracksTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NarrowListeningTracksTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> clusterId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> speakerAccent = const Value.absent(),
            Value<int?> durationMs = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<String?> transcriptJson = const Value.absent(),
            Value<bool> downloaded = const Value.absent(),
          }) =>
              NarrowListeningTracksTableCompanion(
            id: id,
            clusterId: clusterId,
            title: title,
            speakerAccent: speakerAccent,
            durationMs: durationMs,
            filePath: filePath,
            transcriptJson: transcriptJson,
            downloaded: downloaded,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> clusterId = const Value.absent(),
            required String title,
            Value<String?> speakerAccent = const Value.absent(),
            Value<int?> durationMs = const Value.absent(),
            required String filePath,
            Value<String?> transcriptJson = const Value.absent(),
            Value<bool> downloaded = const Value.absent(),
          }) =>
              NarrowListeningTracksTableCompanion.insert(
            id: id,
            clusterId: clusterId,
            title: title,
            speakerAccent: speakerAccent,
            durationMs: durationMs,
            filePath: filePath,
            transcriptJson: transcriptJson,
            downloaded: downloaded,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NarrowListeningTracksTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clusterId = false, listeningProgressTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (listeningProgressTableRefs) db.listeningProgressTable
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (clusterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clusterId,
                    referencedTable: $$NarrowListeningTracksTableTableReferences
                        ._clusterIdTable(db),
                    referencedColumn:
                        $$NarrowListeningTracksTableTableReferences
                            ._clusterIdTable(db)
                            .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (listeningProgressTableRefs)
                    await $_getPrefetchedData<
                            NarrowListeningTracksTableData,
                            $NarrowListeningTracksTableTable,
                            ListeningProgressTableData>(
                        currentTable: table,
                        referencedTable:
                            $$NarrowListeningTracksTableTableReferences
                                ._listeningProgressTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NarrowListeningTracksTableTableReferences(
                                    db, table, p0)
                                .listeningProgressTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.trackId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$NarrowListeningTracksTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $NarrowListeningTracksTableTable,
        NarrowListeningTracksTableData,
        $$NarrowListeningTracksTableTableFilterComposer,
        $$NarrowListeningTracksTableTableOrderingComposer,
        $$NarrowListeningTracksTableTableAnnotationComposer,
        $$NarrowListeningTracksTableTableCreateCompanionBuilder,
        $$NarrowListeningTracksTableTableUpdateCompanionBuilder,
        (
          NarrowListeningTracksTableData,
          $$NarrowListeningTracksTableTableReferences
        ),
        NarrowListeningTracksTableData,
        PrefetchHooks Function(
            {bool clusterId, bool listeningProgressTableRefs})>;
typedef $$ListeningProgressTableTableCreateCompanionBuilder
    = ListeningProgressTableCompanion Function({
  Value<int> trackId,
  Value<int> listenCount,
  Value<int> lastPositionMs,
  Value<bool> completed,
});
typedef $$ListeningProgressTableTableUpdateCompanionBuilder
    = ListeningProgressTableCompanion Function({
  Value<int> trackId,
  Value<int> listenCount,
  Value<int> lastPositionMs,
  Value<bool> completed,
});

final class $$ListeningProgressTableTableReferences extends BaseReferences<
    _$AppDatabase, $ListeningProgressTableTable, ListeningProgressTableData> {
  $$ListeningProgressTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $NarrowListeningTracksTableTable _trackIdTable(_$AppDatabase db) =>
      db.narrowListeningTracksTable.createAlias($_aliasNameGenerator(
          db.listeningProgressTable.trackId, db.narrowListeningTracksTable.id));

  $$NarrowListeningTracksTableTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<int>('track_id')!;

    final manager = $$NarrowListeningTracksTableTableTableManager(
            $_db, $_db.narrowListeningTracksTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ListeningProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $ListeningProgressTableTable> {
  $$ListeningProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get listenCount => $composableBuilder(
      column: $table.listenCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastPositionMs => $composableBuilder(
      column: $table.lastPositionMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnFilters(column));

  $$NarrowListeningTracksTableTableFilterComposer get trackId {
    final $$NarrowListeningTracksTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.trackId,
            referencedTable: $db.narrowListeningTracksTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NarrowListeningTracksTableTableFilterComposer(
                  $db: $db,
                  $table: $db.narrowListeningTracksTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ListeningProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ListeningProgressTableTable> {
  $$ListeningProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get listenCount => $composableBuilder(
      column: $table.listenCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastPositionMs => $composableBuilder(
      column: $table.lastPositionMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnOrderings(column));

  $$NarrowListeningTracksTableTableOrderingComposer get trackId {
    final $$NarrowListeningTracksTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.trackId,
            referencedTable: $db.narrowListeningTracksTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NarrowListeningTracksTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.narrowListeningTracksTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ListeningProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListeningProgressTableTable> {
  $$ListeningProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get listenCount => $composableBuilder(
      column: $table.listenCount, builder: (column) => column);

  GeneratedColumn<int> get lastPositionMs => $composableBuilder(
      column: $table.lastPositionMs, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  $$NarrowListeningTracksTableTableAnnotationComposer get trackId {
    final $$NarrowListeningTracksTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.trackId,
            referencedTable: $db.narrowListeningTracksTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NarrowListeningTracksTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.narrowListeningTracksTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ListeningProgressTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ListeningProgressTableTable,
    ListeningProgressTableData,
    $$ListeningProgressTableTableFilterComposer,
    $$ListeningProgressTableTableOrderingComposer,
    $$ListeningProgressTableTableAnnotationComposer,
    $$ListeningProgressTableTableCreateCompanionBuilder,
    $$ListeningProgressTableTableUpdateCompanionBuilder,
    (ListeningProgressTableData, $$ListeningProgressTableTableReferences),
    ListeningProgressTableData,
    PrefetchHooks Function({bool trackId})> {
  $$ListeningProgressTableTableTableManager(
      _$AppDatabase db, $ListeningProgressTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListeningProgressTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ListeningProgressTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListeningProgressTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> trackId = const Value.absent(),
            Value<int> listenCount = const Value.absent(),
            Value<int> lastPositionMs = const Value.absent(),
            Value<bool> completed = const Value.absent(),
          }) =>
              ListeningProgressTableCompanion(
            trackId: trackId,
            listenCount: listenCount,
            lastPositionMs: lastPositionMs,
            completed: completed,
          ),
          createCompanionCallback: ({
            Value<int> trackId = const Value.absent(),
            Value<int> listenCount = const Value.absent(),
            Value<int> lastPositionMs = const Value.absent(),
            Value<bool> completed = const Value.absent(),
          }) =>
              ListeningProgressTableCompanion.insert(
            trackId: trackId,
            listenCount: listenCount,
            lastPositionMs: lastPositionMs,
            completed: completed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ListeningProgressTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({trackId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (trackId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.trackId,
                    referencedTable: $$ListeningProgressTableTableReferences
                        ._trackIdTable(db),
                    referencedColumn: $$ListeningProgressTableTableReferences
                        ._trackIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ListeningProgressTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ListeningProgressTableTable,
        ListeningProgressTableData,
        $$ListeningProgressTableTableFilterComposer,
        $$ListeningProgressTableTableOrderingComposer,
        $$ListeningProgressTableTableAnnotationComposer,
        $$ListeningProgressTableTableCreateCompanionBuilder,
        $$ListeningProgressTableTableUpdateCompanionBuilder,
        (ListeningProgressTableData, $$ListeningProgressTableTableReferences),
        ListeningProgressTableData,
        PrefetchHooks Function({bool trackId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VocabularyClustersTableTableTableManager get vocabularyClustersTable =>
      $$VocabularyClustersTableTableTableManager(
          _db, _db.vocabularyClustersTable);
  $$CardsTableTableTableManager get cardsTable =>
      $$CardsTableTableTableManager(_db, _db.cardsTable);
  $$SrsCardStateTableTableTableManager get srsCardStateTable =>
      $$SrsCardStateTableTableTableManager(_db, _db.srsCardStateTable);
  $$SrsReviewLogTableTableTableManager get srsReviewLogTable =>
      $$SrsReviewLogTableTableTableManager(_db, _db.srsReviewLogTable);
  $$FsrsGlobalParamsTableTableTableManager get fsrsGlobalParamsTable =>
      $$FsrsGlobalParamsTableTableTableManager(_db, _db.fsrsGlobalParamsTable);
  $$KgNodesTableTableTableManager get kgNodesTable =>
      $$KgNodesTableTableTableManager(_db, _db.kgNodesTable);
  $$KgEdgesTableTableTableManager get kgEdgesTable =>
      $$KgEdgesTableTableTableManager(_db, _db.kgEdgesTable);
  $$NarrativeStateTableTableTableManager get narrativeStateTable =>
      $$NarrativeStateTableTableTableManager(_db, _db.narrativeStateTable);
  $$NarrativeScenesTableTableTableManager get narrativeScenesTable =>
      $$NarrativeScenesTableTableTableManager(_db, _db.narrativeScenesTable);
  $$UserProfileTableTableTableManager get userProfileTable =>
      $$UserProfileTableTableTableManager(_db, _db.userProfileTable);
  $$StreakStateTableTableTableManager get streakStateTable =>
      $$StreakStateTableTableTableManager(_db, _db.streakStateTable);
  $$HabitRewardsLogTableTableTableManager get habitRewardsLogTable =>
      $$HabitRewardsLogTableTableTableManager(_db, _db.habitRewardsLogTable);
  $$NarrowListeningTracksTableTableTableManager
      get narrowListeningTracksTable =>
          $$NarrowListeningTracksTableTableTableManager(
              _db, _db.narrowListeningTracksTable);
  $$ListeningProgressTableTableTableManager get listeningProgressTable =>
      $$ListeningProgressTableTableTableManager(
          _db, _db.listeningProgressTable);
}
