// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'larp_store.dart';

// ignore_for_file: type=lint
class Recording extends Table with TableInfo<Recording, RecordingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Recording(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _startedAtUtcMeta =
      const VerificationMeta('startedAtUtc');
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
      'started_at_utc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _clockTrustMeta =
      const VerificationMeta('clockTrust');
  late final GeneratedColumn<String> clockTrust = GeneratedColumn<String>(
      'clock_trust', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT \'device\'',
      defaultValue: const CustomExpression('\'device\''));
  static const VerificationMeta _codecMeta = const VerificationMeta('codec');
  late final GeneratedColumn<String> codec = GeneratedColumn<String>(
      'codec', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _sampleRateMeta =
      const VerificationMeta('sampleRate');
  late final GeneratedColumn<int> sampleRate = GeneratedColumn<int>(
      'sample_rate', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
      'path', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _deletionEpochMeta =
      const VerificationMeta('deletionEpoch');
  late final GeneratedColumn<int> deletionEpoch = GeneratedColumn<int>(
      'deletion_epoch', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _audioSha256Meta =
      const VerificationMeta('audioSha256');
  late final GeneratedColumn<String> audioSha256 = GeneratedColumn<String>(
      'audio_sha256', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _captureZoneMeta =
      const VerificationMeta('captureZone');
  late final GeneratedColumn<String> captureZone = GeneratedColumn<String>(
      'capture_zone', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        source,
        startedAtUtc,
        clockTrust,
        codec,
        sampleRate,
        durationMs,
        path,
        status,
        deletionEpoch,
        audioSha256,
        captureZone
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recording';
  @override
  VerificationContext validateIntegrity(Insertable<RecordingData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
          _startedAtUtcMeta,
          startedAtUtc.isAcceptableOrUnknown(
              data['started_at_utc']!, _startedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_startedAtUtcMeta);
    }
    if (data.containsKey('clock_trust')) {
      context.handle(
          _clockTrustMeta,
          clockTrust.isAcceptableOrUnknown(
              data['clock_trust']!, _clockTrustMeta));
    }
    if (data.containsKey('codec')) {
      context.handle(
          _codecMeta, codec.isAcceptableOrUnknown(data['codec']!, _codecMeta));
    } else if (isInserting) {
      context.missing(_codecMeta);
    }
    if (data.containsKey('sample_rate')) {
      context.handle(
          _sampleRateMeta,
          sampleRate.isAcceptableOrUnknown(
              data['sample_rate']!, _sampleRateMeta));
    } else if (isInserting) {
      context.missing(_sampleRateMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    }
    if (data.containsKey('path')) {
      context.handle(
          _pathMeta, path.isAcceptableOrUnknown(data['path']!, _pathMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('deletion_epoch')) {
      context.handle(
          _deletionEpochMeta,
          deletionEpoch.isAcceptableOrUnknown(
              data['deletion_epoch']!, _deletionEpochMeta));
    }
    if (data.containsKey('audio_sha256')) {
      context.handle(
          _audioSha256Meta,
          audioSha256.isAcceptableOrUnknown(
              data['audio_sha256']!, _audioSha256Meta));
    }
    if (data.containsKey('capture_zone')) {
      context.handle(
          _captureZoneMeta,
          captureZone.isAcceptableOrUnknown(
              data['capture_zone']!, _captureZoneMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecordingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordingData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      startedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at_utc'])!,
      clockTrust: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}clock_trust'])!,
      codec: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}codec'])!,
      sampleRate: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sample_rate'])!,
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms']),
      path: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}path']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      deletionEpoch: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deletion_epoch'])!,
      audioSha256: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_sha256']),
      captureZone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}capture_zone']),
    );
  }

  @override
  Recording createAlias(String alias) {
    return Recording(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class RecordingData extends DataClass implements Insertable<RecordingData> {
  final String id;
  final String source;

  /// phone_mic | pendant | import
  final int startedAtUtc;

  /// unix ms
  final String clockTrust;

  /// device | pendant_ring | unknown
  final String codec;
  final int sampleRate;
  final int? durationMs;
  final String? path;

  /// journal file, relative to the WAL directory
  final String status;

  /// recording | finalized | transcribed | audio_deleted
  final int deletionEpoch;
  final String? audioSha256;
  final String? captureZone;
  const RecordingData(
      {required this.id,
      required this.source,
      required this.startedAtUtc,
      required this.clockTrust,
      required this.codec,
      required this.sampleRate,
      this.durationMs,
      this.path,
      required this.status,
      required this.deletionEpoch,
      this.audioSha256,
      this.captureZone});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source'] = Variable<String>(source);
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    map['clock_trust'] = Variable<String>(clockTrust);
    map['codec'] = Variable<String>(codec);
    map['sample_rate'] = Variable<int>(sampleRate);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || path != null) {
      map['path'] = Variable<String>(path);
    }
    map['status'] = Variable<String>(status);
    map['deletion_epoch'] = Variable<int>(deletionEpoch);
    if (!nullToAbsent || audioSha256 != null) {
      map['audio_sha256'] = Variable<String>(audioSha256);
    }
    if (!nullToAbsent || captureZone != null) {
      map['capture_zone'] = Variable<String>(captureZone);
    }
    return map;
  }

  RecordingCompanion toCompanion(bool nullToAbsent) {
    return RecordingCompanion(
      id: Value(id),
      source: Value(source),
      startedAtUtc: Value(startedAtUtc),
      clockTrust: Value(clockTrust),
      codec: Value(codec),
      sampleRate: Value(sampleRate),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      path: path == null && nullToAbsent ? const Value.absent() : Value(path),
      status: Value(status),
      deletionEpoch: Value(deletionEpoch),
      audioSha256: audioSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(audioSha256),
      captureZone: captureZone == null && nullToAbsent
          ? const Value.absent()
          : Value(captureZone),
    );
  }

  factory RecordingData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordingData(
      id: serializer.fromJson<String>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      startedAtUtc: serializer.fromJson<int>(json['started_at_utc']),
      clockTrust: serializer.fromJson<String>(json['clock_trust']),
      codec: serializer.fromJson<String>(json['codec']),
      sampleRate: serializer.fromJson<int>(json['sample_rate']),
      durationMs: serializer.fromJson<int?>(json['duration_ms']),
      path: serializer.fromJson<String?>(json['path']),
      status: serializer.fromJson<String>(json['status']),
      deletionEpoch: serializer.fromJson<int>(json['deletion_epoch']),
      audioSha256: serializer.fromJson<String?>(json['audio_sha256']),
      captureZone: serializer.fromJson<String?>(json['capture_zone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'source': serializer.toJson<String>(source),
      'started_at_utc': serializer.toJson<int>(startedAtUtc),
      'clock_trust': serializer.toJson<String>(clockTrust),
      'codec': serializer.toJson<String>(codec),
      'sample_rate': serializer.toJson<int>(sampleRate),
      'duration_ms': serializer.toJson<int?>(durationMs),
      'path': serializer.toJson<String?>(path),
      'status': serializer.toJson<String>(status),
      'deletion_epoch': serializer.toJson<int>(deletionEpoch),
      'audio_sha256': serializer.toJson<String?>(audioSha256),
      'capture_zone': serializer.toJson<String?>(captureZone),
    };
  }

  RecordingData copyWith(
          {String? id,
          String? source,
          int? startedAtUtc,
          String? clockTrust,
          String? codec,
          int? sampleRate,
          Value<int?> durationMs = const Value.absent(),
          Value<String?> path = const Value.absent(),
          String? status,
          int? deletionEpoch,
          Value<String?> audioSha256 = const Value.absent(),
          Value<String?> captureZone = const Value.absent()}) =>
      RecordingData(
        id: id ?? this.id,
        source: source ?? this.source,
        startedAtUtc: startedAtUtc ?? this.startedAtUtc,
        clockTrust: clockTrust ?? this.clockTrust,
        codec: codec ?? this.codec,
        sampleRate: sampleRate ?? this.sampleRate,
        durationMs: durationMs.present ? durationMs.value : this.durationMs,
        path: path.present ? path.value : this.path,
        status: status ?? this.status,
        deletionEpoch: deletionEpoch ?? this.deletionEpoch,
        audioSha256: audioSha256.present ? audioSha256.value : this.audioSha256,
        captureZone: captureZone.present ? captureZone.value : this.captureZone,
      );
  RecordingData copyWithCompanion(RecordingCompanion data) {
    return RecordingData(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      clockTrust:
          data.clockTrust.present ? data.clockTrust.value : this.clockTrust,
      codec: data.codec.present ? data.codec.value : this.codec,
      sampleRate:
          data.sampleRate.present ? data.sampleRate.value : this.sampleRate,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      path: data.path.present ? data.path.value : this.path,
      status: data.status.present ? data.status.value : this.status,
      deletionEpoch: data.deletionEpoch.present
          ? data.deletionEpoch.value
          : this.deletionEpoch,
      audioSha256:
          data.audioSha256.present ? data.audioSha256.value : this.audioSha256,
      captureZone:
          data.captureZone.present ? data.captureZone.value : this.captureZone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecordingData(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('clockTrust: $clockTrust, ')
          ..write('codec: $codec, ')
          ..write('sampleRate: $sampleRate, ')
          ..write('durationMs: $durationMs, ')
          ..write('path: $path, ')
          ..write('status: $status, ')
          ..write('deletionEpoch: $deletionEpoch, ')
          ..write('audioSha256: $audioSha256, ')
          ..write('captureZone: $captureZone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      source,
      startedAtUtc,
      clockTrust,
      codec,
      sampleRate,
      durationMs,
      path,
      status,
      deletionEpoch,
      audioSha256,
      captureZone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordingData &&
          other.id == this.id &&
          other.source == this.source &&
          other.startedAtUtc == this.startedAtUtc &&
          other.clockTrust == this.clockTrust &&
          other.codec == this.codec &&
          other.sampleRate == this.sampleRate &&
          other.durationMs == this.durationMs &&
          other.path == this.path &&
          other.status == this.status &&
          other.deletionEpoch == this.deletionEpoch &&
          other.audioSha256 == this.audioSha256 &&
          other.captureZone == this.captureZone);
}

class RecordingCompanion extends UpdateCompanion<RecordingData> {
  final Value<String> id;
  final Value<String> source;
  final Value<int> startedAtUtc;
  final Value<String> clockTrust;
  final Value<String> codec;
  final Value<int> sampleRate;
  final Value<int?> durationMs;
  final Value<String?> path;
  final Value<String> status;
  final Value<int> deletionEpoch;
  final Value<String?> audioSha256;
  final Value<String?> captureZone;
  final Value<int> rowid;
  const RecordingCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.clockTrust = const Value.absent(),
    this.codec = const Value.absent(),
    this.sampleRate = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.path = const Value.absent(),
    this.status = const Value.absent(),
    this.deletionEpoch = const Value.absent(),
    this.audioSha256 = const Value.absent(),
    this.captureZone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordingCompanion.insert({
    required String id,
    required String source,
    required int startedAtUtc,
    this.clockTrust = const Value.absent(),
    required String codec,
    required int sampleRate,
    this.durationMs = const Value.absent(),
    this.path = const Value.absent(),
    required String status,
    this.deletionEpoch = const Value.absent(),
    this.audioSha256 = const Value.absent(),
    this.captureZone = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        source = Value(source),
        startedAtUtc = Value(startedAtUtc),
        codec = Value(codec),
        sampleRate = Value(sampleRate),
        status = Value(status);
  static Insertable<RecordingData> custom({
    Expression<String>? id,
    Expression<String>? source,
    Expression<int>? startedAtUtc,
    Expression<String>? clockTrust,
    Expression<String>? codec,
    Expression<int>? sampleRate,
    Expression<int>? durationMs,
    Expression<String>? path,
    Expression<String>? status,
    Expression<int>? deletionEpoch,
    Expression<String>? audioSha256,
    Expression<String>? captureZone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (clockTrust != null) 'clock_trust': clockTrust,
      if (codec != null) 'codec': codec,
      if (sampleRate != null) 'sample_rate': sampleRate,
      if (durationMs != null) 'duration_ms': durationMs,
      if (path != null) 'path': path,
      if (status != null) 'status': status,
      if (deletionEpoch != null) 'deletion_epoch': deletionEpoch,
      if (audioSha256 != null) 'audio_sha256': audioSha256,
      if (captureZone != null) 'capture_zone': captureZone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordingCompanion copyWith(
      {Value<String>? id,
      Value<String>? source,
      Value<int>? startedAtUtc,
      Value<String>? clockTrust,
      Value<String>? codec,
      Value<int>? sampleRate,
      Value<int?>? durationMs,
      Value<String?>? path,
      Value<String>? status,
      Value<int>? deletionEpoch,
      Value<String?>? audioSha256,
      Value<String?>? captureZone,
      Value<int>? rowid}) {
    return RecordingCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      clockTrust: clockTrust ?? this.clockTrust,
      codec: codec ?? this.codec,
      sampleRate: sampleRate ?? this.sampleRate,
      durationMs: durationMs ?? this.durationMs,
      path: path ?? this.path,
      status: status ?? this.status,
      deletionEpoch: deletionEpoch ?? this.deletionEpoch,
      audioSha256: audioSha256 ?? this.audioSha256,
      captureZone: captureZone ?? this.captureZone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (clockTrust.present) {
      map['clock_trust'] = Variable<String>(clockTrust.value);
    }
    if (codec.present) {
      map['codec'] = Variable<String>(codec.value);
    }
    if (sampleRate.present) {
      map['sample_rate'] = Variable<int>(sampleRate.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (deletionEpoch.present) {
      map['deletion_epoch'] = Variable<int>(deletionEpoch.value);
    }
    if (audioSha256.present) {
      map['audio_sha256'] = Variable<String>(audioSha256.value);
    }
    if (captureZone.present) {
      map['capture_zone'] = Variable<String>(captureZone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordingCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('clockTrust: $clockTrust, ')
          ..write('codec: $codec, ')
          ..write('sampleRate: $sampleRate, ')
          ..write('durationMs: $durationMs, ')
          ..write('path: $path, ')
          ..write('status: $status, ')
          ..write('deletionEpoch: $deletionEpoch, ')
          ..write('audioSha256: $audioSha256, ')
          ..write('captureZone: $captureZone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Utterance extends Table with TableInfo<Utterance, UtteranceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Utterance(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES recording(id)ON DELETE CASCADE');
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _supersededByMeta =
      const VerificationMeta('supersededBy');
  late final GeneratedColumn<String> supersededBy = GeneratedColumn<String>(
      'superseded_by', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES utterance(id)ON DELETE SET NULL');
  static const VerificationMeta _t0MsMeta = const VerificationMeta('t0Ms');
  late final GeneratedColumn<int> t0Ms = GeneratedColumn<int>(
      't0_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _t1MsMeta = const VerificationMeta('t1Ms');
  late final GeneratedColumn<int> t1Ms = GeneratedColumn<int>(
      't1_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _speakerClusterMeta =
      const VerificationMeta('speakerCluster');
  late final GeneratedColumn<String> speakerCluster = GeneratedColumn<String>(
      'speaker_cluster', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _speakerIdMeta =
      const VerificationMeta('speakerId');
  late final GeneratedColumn<String> speakerId = GeneratedColumn<String>(
      'speaker_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _bodyNormMeta =
      const VerificationMeta('bodyNorm');
  late final GeneratedColumn<String> bodyNorm = GeneratedColumn<String>(
      'body_norm', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
      'lang', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _scriptMeta = const VerificationMeta('script');
  late final GeneratedColumn<String> script = GeneratedColumn<String>(
      'script', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _asrModelMeta =
      const VerificationMeta('asrModel');
  late final GeneratedColumn<String> asrModel = GeneratedColumn<String>(
      'asr_model', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _confidenceMeta =
      const VerificationMeta('confidence');
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
      'confidence', aliasedName, true,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordingId,
        revision,
        supersededBy,
        t0Ms,
        t1Ms,
        speakerCluster,
        speakerId,
        body,
        bodyNorm,
        lang,
        script,
        asrModel,
        confidence,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'utterance';
  @override
  VerificationContext validateIntegrity(Insertable<UtteranceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('superseded_by')) {
      context.handle(
          _supersededByMeta,
          supersededBy.isAcceptableOrUnknown(
              data['superseded_by']!, _supersededByMeta));
    }
    if (data.containsKey('t0_ms')) {
      context.handle(
          _t0MsMeta, t0Ms.isAcceptableOrUnknown(data['t0_ms']!, _t0MsMeta));
    } else if (isInserting) {
      context.missing(_t0MsMeta);
    }
    if (data.containsKey('t1_ms')) {
      context.handle(
          _t1MsMeta, t1Ms.isAcceptableOrUnknown(data['t1_ms']!, _t1MsMeta));
    } else if (isInserting) {
      context.missing(_t1MsMeta);
    }
    if (data.containsKey('speaker_cluster')) {
      context.handle(
          _speakerClusterMeta,
          speakerCluster.isAcceptableOrUnknown(
              data['speaker_cluster']!, _speakerClusterMeta));
    }
    if (data.containsKey('speaker_id')) {
      context.handle(_speakerIdMeta,
          speakerId.isAcceptableOrUnknown(data['speaker_id']!, _speakerIdMeta));
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('body_norm')) {
      context.handle(_bodyNormMeta,
          bodyNorm.isAcceptableOrUnknown(data['body_norm']!, _bodyNormMeta));
    } else if (isInserting) {
      context.missing(_bodyNormMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
          _langMeta, lang.isAcceptableOrUnknown(data['lang']!, _langMeta));
    }
    if (data.containsKey('script')) {
      context.handle(_scriptMeta,
          script.isAcceptableOrUnknown(data['script']!, _scriptMeta));
    }
    if (data.containsKey('asr_model')) {
      context.handle(_asrModelMeta,
          asrModel.isAcceptableOrUnknown(data['asr_model']!, _asrModelMeta));
    }
    if (data.containsKey('confidence')) {
      context.handle(
          _confidenceMeta,
          confidence.isAcceptableOrUnknown(
              data['confidence']!, _confidenceMeta));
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
  UtteranceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UtteranceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      supersededBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}superseded_by']),
      t0Ms: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}t0_ms'])!,
      t1Ms: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}t1_ms'])!,
      speakerCluster: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}speaker_cluster']),
      speakerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}speaker_id']),
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      bodyNorm: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_norm'])!,
      lang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lang']),
      script: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}script']),
      asrModel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asr_model']),
      confidence: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}confidence']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  Utterance createAlias(String alias) {
    return Utterance(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UtteranceData extends DataClass implements Insertable<UtteranceData> {
  final String id;
  final String recordingId;
  final int revision;
  final String? supersededBy;
  final int t0Ms;

  /// offset into the recording
  final int t1Ms;
  final String? speakerCluster;

  /// SPEAKER_00 / Person 2 before naming
  final String? speakerId;

  /// named speaker; NULL = unknown, never guessed
  final String body;

  /// the spoken words ("text" collides with drift's Table.text)
  final String bodyNorm;

  /// lowercased, Roman-Hinglish normalised
  final String? lang;
  final String? script;
  final String? asrModel;
  final double? confidence;
  final int createdAt;
  const UtteranceData(
      {required this.id,
      required this.recordingId,
      required this.revision,
      this.supersededBy,
      required this.t0Ms,
      required this.t1Ms,
      this.speakerCluster,
      this.speakerId,
      required this.body,
      required this.bodyNorm,
      this.lang,
      this.script,
      this.asrModel,
      this.confidence,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || supersededBy != null) {
      map['superseded_by'] = Variable<String>(supersededBy);
    }
    map['t0_ms'] = Variable<int>(t0Ms);
    map['t1_ms'] = Variable<int>(t1Ms);
    if (!nullToAbsent || speakerCluster != null) {
      map['speaker_cluster'] = Variable<String>(speakerCluster);
    }
    if (!nullToAbsent || speakerId != null) {
      map['speaker_id'] = Variable<String>(speakerId);
    }
    map['body'] = Variable<String>(body);
    map['body_norm'] = Variable<String>(bodyNorm);
    if (!nullToAbsent || lang != null) {
      map['lang'] = Variable<String>(lang);
    }
    if (!nullToAbsent || script != null) {
      map['script'] = Variable<String>(script);
    }
    if (!nullToAbsent || asrModel != null) {
      map['asr_model'] = Variable<String>(asrModel);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  UtteranceCompanion toCompanion(bool nullToAbsent) {
    return UtteranceCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      revision: Value(revision),
      supersededBy: supersededBy == null && nullToAbsent
          ? const Value.absent()
          : Value(supersededBy),
      t0Ms: Value(t0Ms),
      t1Ms: Value(t1Ms),
      speakerCluster: speakerCluster == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerCluster),
      speakerId: speakerId == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerId),
      body: Value(body),
      bodyNorm: Value(bodyNorm),
      lang: lang == null && nullToAbsent ? const Value.absent() : Value(lang),
      script:
          script == null && nullToAbsent ? const Value.absent() : Value(script),
      asrModel: asrModel == null && nullToAbsent
          ? const Value.absent()
          : Value(asrModel),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      createdAt: Value(createdAt),
    );
  }

  factory UtteranceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UtteranceData(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recording_id']),
      revision: serializer.fromJson<int>(json['revision']),
      supersededBy: serializer.fromJson<String?>(json['superseded_by']),
      t0Ms: serializer.fromJson<int>(json['t0_ms']),
      t1Ms: serializer.fromJson<int>(json['t1_ms']),
      speakerCluster: serializer.fromJson<String?>(json['speaker_cluster']),
      speakerId: serializer.fromJson<String?>(json['speaker_id']),
      body: serializer.fromJson<String>(json['body']),
      bodyNorm: serializer.fromJson<String>(json['body_norm']),
      lang: serializer.fromJson<String?>(json['lang']),
      script: serializer.fromJson<String?>(json['script']),
      asrModel: serializer.fromJson<String?>(json['asr_model']),
      confidence: serializer.fromJson<double?>(json['confidence']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recording_id': serializer.toJson<String>(recordingId),
      'revision': serializer.toJson<int>(revision),
      'superseded_by': serializer.toJson<String?>(supersededBy),
      't0_ms': serializer.toJson<int>(t0Ms),
      't1_ms': serializer.toJson<int>(t1Ms),
      'speaker_cluster': serializer.toJson<String?>(speakerCluster),
      'speaker_id': serializer.toJson<String?>(speakerId),
      'body': serializer.toJson<String>(body),
      'body_norm': serializer.toJson<String>(bodyNorm),
      'lang': serializer.toJson<String?>(lang),
      'script': serializer.toJson<String?>(script),
      'asr_model': serializer.toJson<String?>(asrModel),
      'confidence': serializer.toJson<double?>(confidence),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  UtteranceData copyWith(
          {String? id,
          String? recordingId,
          int? revision,
          Value<String?> supersededBy = const Value.absent(),
          int? t0Ms,
          int? t1Ms,
          Value<String?> speakerCluster = const Value.absent(),
          Value<String?> speakerId = const Value.absent(),
          String? body,
          String? bodyNorm,
          Value<String?> lang = const Value.absent(),
          Value<String?> script = const Value.absent(),
          Value<String?> asrModel = const Value.absent(),
          Value<double?> confidence = const Value.absent(),
          int? createdAt}) =>
      UtteranceData(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        revision: revision ?? this.revision,
        supersededBy:
            supersededBy.present ? supersededBy.value : this.supersededBy,
        t0Ms: t0Ms ?? this.t0Ms,
        t1Ms: t1Ms ?? this.t1Ms,
        speakerCluster:
            speakerCluster.present ? speakerCluster.value : this.speakerCluster,
        speakerId: speakerId.present ? speakerId.value : this.speakerId,
        body: body ?? this.body,
        bodyNorm: bodyNorm ?? this.bodyNorm,
        lang: lang.present ? lang.value : this.lang,
        script: script.present ? script.value : this.script,
        asrModel: asrModel.present ? asrModel.value : this.asrModel,
        confidence: confidence.present ? confidence.value : this.confidence,
        createdAt: createdAt ?? this.createdAt,
      );
  UtteranceData copyWithCompanion(UtteranceCompanion data) {
    return UtteranceData(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      revision: data.revision.present ? data.revision.value : this.revision,
      supersededBy: data.supersededBy.present
          ? data.supersededBy.value
          : this.supersededBy,
      t0Ms: data.t0Ms.present ? data.t0Ms.value : this.t0Ms,
      t1Ms: data.t1Ms.present ? data.t1Ms.value : this.t1Ms,
      speakerCluster: data.speakerCluster.present
          ? data.speakerCluster.value
          : this.speakerCluster,
      speakerId: data.speakerId.present ? data.speakerId.value : this.speakerId,
      body: data.body.present ? data.body.value : this.body,
      bodyNorm: data.bodyNorm.present ? data.bodyNorm.value : this.bodyNorm,
      lang: data.lang.present ? data.lang.value : this.lang,
      script: data.script.present ? data.script.value : this.script,
      asrModel: data.asrModel.present ? data.asrModel.value : this.asrModel,
      confidence:
          data.confidence.present ? data.confidence.value : this.confidence,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UtteranceData(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('revision: $revision, ')
          ..write('supersededBy: $supersededBy, ')
          ..write('t0Ms: $t0Ms, ')
          ..write('t1Ms: $t1Ms, ')
          ..write('speakerCluster: $speakerCluster, ')
          ..write('speakerId: $speakerId, ')
          ..write('body: $body, ')
          ..write('bodyNorm: $bodyNorm, ')
          ..write('lang: $lang, ')
          ..write('script: $script, ')
          ..write('asrModel: $asrModel, ')
          ..write('confidence: $confidence, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      recordingId,
      revision,
      supersededBy,
      t0Ms,
      t1Ms,
      speakerCluster,
      speakerId,
      body,
      bodyNorm,
      lang,
      script,
      asrModel,
      confidence,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UtteranceData &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.revision == this.revision &&
          other.supersededBy == this.supersededBy &&
          other.t0Ms == this.t0Ms &&
          other.t1Ms == this.t1Ms &&
          other.speakerCluster == this.speakerCluster &&
          other.speakerId == this.speakerId &&
          other.body == this.body &&
          other.bodyNorm == this.bodyNorm &&
          other.lang == this.lang &&
          other.script == this.script &&
          other.asrModel == this.asrModel &&
          other.confidence == this.confidence &&
          other.createdAt == this.createdAt);
}

class UtteranceCompanion extends UpdateCompanion<UtteranceData> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<int> revision;
  final Value<String?> supersededBy;
  final Value<int> t0Ms;
  final Value<int> t1Ms;
  final Value<String?> speakerCluster;
  final Value<String?> speakerId;
  final Value<String> body;
  final Value<String> bodyNorm;
  final Value<String?> lang;
  final Value<String?> script;
  final Value<String?> asrModel;
  final Value<double?> confidence;
  final Value<int> createdAt;
  final Value<int> rowid;
  const UtteranceCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.revision = const Value.absent(),
    this.supersededBy = const Value.absent(),
    this.t0Ms = const Value.absent(),
    this.t1Ms = const Value.absent(),
    this.speakerCluster = const Value.absent(),
    this.speakerId = const Value.absent(),
    this.body = const Value.absent(),
    this.bodyNorm = const Value.absent(),
    this.lang = const Value.absent(),
    this.script = const Value.absent(),
    this.asrModel = const Value.absent(),
    this.confidence = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UtteranceCompanion.insert({
    required String id,
    required String recordingId,
    this.revision = const Value.absent(),
    this.supersededBy = const Value.absent(),
    required int t0Ms,
    required int t1Ms,
    this.speakerCluster = const Value.absent(),
    this.speakerId = const Value.absent(),
    required String body,
    required String bodyNorm,
    this.lang = const Value.absent(),
    this.script = const Value.absent(),
    this.asrModel = const Value.absent(),
    this.confidence = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        t0Ms = Value(t0Ms),
        t1Ms = Value(t1Ms),
        body = Value(body),
        bodyNorm = Value(bodyNorm),
        createdAt = Value(createdAt);
  static Insertable<UtteranceData> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<int>? revision,
    Expression<String>? supersededBy,
    Expression<int>? t0Ms,
    Expression<int>? t1Ms,
    Expression<String>? speakerCluster,
    Expression<String>? speakerId,
    Expression<String>? body,
    Expression<String>? bodyNorm,
    Expression<String>? lang,
    Expression<String>? script,
    Expression<String>? asrModel,
    Expression<double>? confidence,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (revision != null) 'revision': revision,
      if (supersededBy != null) 'superseded_by': supersededBy,
      if (t0Ms != null) 't0_ms': t0Ms,
      if (t1Ms != null) 't1_ms': t1Ms,
      if (speakerCluster != null) 'speaker_cluster': speakerCluster,
      if (speakerId != null) 'speaker_id': speakerId,
      if (body != null) 'body': body,
      if (bodyNorm != null) 'body_norm': bodyNorm,
      if (lang != null) 'lang': lang,
      if (script != null) 'script': script,
      if (asrModel != null) 'asr_model': asrModel,
      if (confidence != null) 'confidence': confidence,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UtteranceCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<int>? revision,
      Value<String?>? supersededBy,
      Value<int>? t0Ms,
      Value<int>? t1Ms,
      Value<String?>? speakerCluster,
      Value<String?>? speakerId,
      Value<String>? body,
      Value<String>? bodyNorm,
      Value<String?>? lang,
      Value<String?>? script,
      Value<String?>? asrModel,
      Value<double?>? confidence,
      Value<int>? createdAt,
      Value<int>? rowid}) {
    return UtteranceCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      revision: revision ?? this.revision,
      supersededBy: supersededBy ?? this.supersededBy,
      t0Ms: t0Ms ?? this.t0Ms,
      t1Ms: t1Ms ?? this.t1Ms,
      speakerCluster: speakerCluster ?? this.speakerCluster,
      speakerId: speakerId ?? this.speakerId,
      body: body ?? this.body,
      bodyNorm: bodyNorm ?? this.bodyNorm,
      lang: lang ?? this.lang,
      script: script ?? this.script,
      asrModel: asrModel ?? this.asrModel,
      confidence: confidence ?? this.confidence,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (supersededBy.present) {
      map['superseded_by'] = Variable<String>(supersededBy.value);
    }
    if (t0Ms.present) {
      map['t0_ms'] = Variable<int>(t0Ms.value);
    }
    if (t1Ms.present) {
      map['t1_ms'] = Variable<int>(t1Ms.value);
    }
    if (speakerCluster.present) {
      map['speaker_cluster'] = Variable<String>(speakerCluster.value);
    }
    if (speakerId.present) {
      map['speaker_id'] = Variable<String>(speakerId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (bodyNorm.present) {
      map['body_norm'] = Variable<String>(bodyNorm.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (script.present) {
      map['script'] = Variable<String>(script.value);
    }
    if (asrModel.present) {
      map['asr_model'] = Variable<String>(asrModel.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UtteranceCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('revision: $revision, ')
          ..write('supersededBy: $supersededBy, ')
          ..write('t0Ms: $t0Ms, ')
          ..write('t1Ms: $t1Ms, ')
          ..write('speakerCluster: $speakerCluster, ')
          ..write('speakerId: $speakerId, ')
          ..write('body: $body, ')
          ..write('bodyNorm: $bodyNorm, ')
          ..write('lang: $lang, ')
          ..write('script: $script, ')
          ..write('asrModel: $asrModel, ')
          ..write('confidence: $confidence, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class UtteranceFts extends Table
    with
        TableInfo<UtteranceFts, UtteranceFt>,
        VirtualTableInfo<UtteranceFts, UtteranceFt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UtteranceFts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: '');
  static const VerificationMeta _bodyNormMeta =
      const VerificationMeta('bodyNorm');
  late final GeneratedColumn<String> bodyNorm = GeneratedColumn<String>(
      'body_norm', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [body, bodyNorm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'utterance_fts';
  @override
  VerificationContext validateIntegrity(Insertable<UtteranceFt> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('body_norm')) {
      context.handle(_bodyNormMeta,
          bodyNorm.isAcceptableOrUnknown(data['body_norm']!, _bodyNormMeta));
    } else if (isInserting) {
      context.missing(_bodyNormMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  UtteranceFt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UtteranceFt(
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      bodyNorm: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_norm'])!,
    );
  }

  @override
  UtteranceFts createAlias(String alias) {
    return UtteranceFts(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
  @override
  String get moduleAndArgs =>
      'fts5(body, body_norm, content=\'utterance\', content_rowid=\'rowid\', tokenize=\'unicode61 remove_diacritics 2\')';
}

class UtteranceFt extends DataClass implements Insertable<UtteranceFt> {
  final String body;
  final String bodyNorm;
  const UtteranceFt({required this.body, required this.bodyNorm});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['body'] = Variable<String>(body);
    map['body_norm'] = Variable<String>(bodyNorm);
    return map;
  }

  UtteranceFtsCompanion toCompanion(bool nullToAbsent) {
    return UtteranceFtsCompanion(
      body: Value(body),
      bodyNorm: Value(bodyNorm),
    );
  }

  factory UtteranceFt.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UtteranceFt(
      body: serializer.fromJson<String>(json['body']),
      bodyNorm: serializer.fromJson<String>(json['body_norm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'body': serializer.toJson<String>(body),
      'body_norm': serializer.toJson<String>(bodyNorm),
    };
  }

  UtteranceFt copyWith({String? body, String? bodyNorm}) => UtteranceFt(
        body: body ?? this.body,
        bodyNorm: bodyNorm ?? this.bodyNorm,
      );
  UtteranceFt copyWithCompanion(UtteranceFtsCompanion data) {
    return UtteranceFt(
      body: data.body.present ? data.body.value : this.body,
      bodyNorm: data.bodyNorm.present ? data.bodyNorm.value : this.bodyNorm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UtteranceFt(')
          ..write('body: $body, ')
          ..write('bodyNorm: $bodyNorm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(body, bodyNorm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UtteranceFt &&
          other.body == this.body &&
          other.bodyNorm == this.bodyNorm);
}

class UtteranceFtsCompanion extends UpdateCompanion<UtteranceFt> {
  final Value<String> body;
  final Value<String> bodyNorm;
  final Value<int> rowid;
  const UtteranceFtsCompanion({
    this.body = const Value.absent(),
    this.bodyNorm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UtteranceFtsCompanion.insert({
    required String body,
    required String bodyNorm,
    this.rowid = const Value.absent(),
  })  : body = Value(body),
        bodyNorm = Value(bodyNorm);
  static Insertable<UtteranceFt> custom({
    Expression<String>? body,
    Expression<String>? bodyNorm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (body != null) 'body': body,
      if (bodyNorm != null) 'body_norm': bodyNorm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UtteranceFtsCompanion copyWith(
      {Value<String>? body, Value<String>? bodyNorm, Value<int>? rowid}) {
    return UtteranceFtsCompanion(
      body: body ?? this.body,
      bodyNorm: bodyNorm ?? this.bodyNorm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (bodyNorm.present) {
      map['body_norm'] = Variable<String>(bodyNorm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UtteranceFtsCompanion(')
          ..write('body: $body, ')
          ..write('bodyNorm: $bodyNorm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Embedding extends Table with TableInfo<Embedding, EmbeddingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Embedding(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _utteranceIdMeta =
      const VerificationMeta('utteranceId');
  late final GeneratedColumn<String> utteranceId = GeneratedColumn<String>(
      'utterance_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES utterance(id)ON DELETE CASCADE');
  static const VerificationMeta _modelIdMeta =
      const VerificationMeta('modelId');
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
      'model_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _dimMeta = const VerificationMeta('dim');
  late final GeneratedColumn<int> dim = GeneratedColumn<int>(
      'dim', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _vectorMeta = const VerificationMeta('vector');
  late final GeneratedColumn<Uint8List> vector = GeneratedColumn<Uint8List>(
      'vector', aliasedName, false,
      type: DriftSqlType.blob,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [utteranceId, modelId, dim, vector, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'embedding';
  @override
  VerificationContext validateIntegrity(Insertable<EmbeddingData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('utterance_id')) {
      context.handle(
          _utteranceIdMeta,
          utteranceId.isAcceptableOrUnknown(
              data['utterance_id']!, _utteranceIdMeta));
    } else if (isInserting) {
      context.missing(_utteranceIdMeta);
    }
    if (data.containsKey('model_id')) {
      context.handle(_modelIdMeta,
          modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta));
    } else if (isInserting) {
      context.missing(_modelIdMeta);
    }
    if (data.containsKey('dim')) {
      context.handle(
          _dimMeta, dim.isAcceptableOrUnknown(data['dim']!, _dimMeta));
    } else if (isInserting) {
      context.missing(_dimMeta);
    }
    if (data.containsKey('vector')) {
      context.handle(_vectorMeta,
          vector.isAcceptableOrUnknown(data['vector']!, _vectorMeta));
    } else if (isInserting) {
      context.missing(_vectorMeta);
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
  Set<GeneratedColumn> get $primaryKey => {utteranceId, modelId};
  @override
  EmbeddingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmbeddingData(
      utteranceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}utterance_id'])!,
      modelId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_id'])!,
      dim: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dim'])!,
      vector: attachedDatabase.typeMapping
          .read(DriftSqlType.blob, data['${effectivePrefix}vector'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  Embedding createAlias(String alias) {
    return Embedding(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['PRIMARY KEY(utterance_id, model_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class EmbeddingData extends DataClass implements Insertable<EmbeddingData> {
  final String utteranceId;
  final String modelId;
  final int dim;
  final Uint8List vector;

  /// little-endian float32 × dim
  final int createdAt;
  const EmbeddingData(
      {required this.utteranceId,
      required this.modelId,
      required this.dim,
      required this.vector,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['utterance_id'] = Variable<String>(utteranceId);
    map['model_id'] = Variable<String>(modelId);
    map['dim'] = Variable<int>(dim);
    map['vector'] = Variable<Uint8List>(vector);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  EmbeddingCompanion toCompanion(bool nullToAbsent) {
    return EmbeddingCompanion(
      utteranceId: Value(utteranceId),
      modelId: Value(modelId),
      dim: Value(dim),
      vector: Value(vector),
      createdAt: Value(createdAt),
    );
  }

  factory EmbeddingData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmbeddingData(
      utteranceId: serializer.fromJson<String>(json['utterance_id']),
      modelId: serializer.fromJson<String>(json['model_id']),
      dim: serializer.fromJson<int>(json['dim']),
      vector: serializer.fromJson<Uint8List>(json['vector']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'utterance_id': serializer.toJson<String>(utteranceId),
      'model_id': serializer.toJson<String>(modelId),
      'dim': serializer.toJson<int>(dim),
      'vector': serializer.toJson<Uint8List>(vector),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  EmbeddingData copyWith(
          {String? utteranceId,
          String? modelId,
          int? dim,
          Uint8List? vector,
          int? createdAt}) =>
      EmbeddingData(
        utteranceId: utteranceId ?? this.utteranceId,
        modelId: modelId ?? this.modelId,
        dim: dim ?? this.dim,
        vector: vector ?? this.vector,
        createdAt: createdAt ?? this.createdAt,
      );
  EmbeddingData copyWithCompanion(EmbeddingCompanion data) {
    return EmbeddingData(
      utteranceId:
          data.utteranceId.present ? data.utteranceId.value : this.utteranceId,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      dim: data.dim.present ? data.dim.value : this.dim,
      vector: data.vector.present ? data.vector.value : this.vector,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmbeddingData(')
          ..write('utteranceId: $utteranceId, ')
          ..write('modelId: $modelId, ')
          ..write('dim: $dim, ')
          ..write('vector: $vector, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      utteranceId, modelId, dim, $driftBlobEquality.hash(vector), createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddingData &&
          other.utteranceId == this.utteranceId &&
          other.modelId == this.modelId &&
          other.dim == this.dim &&
          $driftBlobEquality.equals(other.vector, this.vector) &&
          other.createdAt == this.createdAt);
}

class EmbeddingCompanion extends UpdateCompanion<EmbeddingData> {
  final Value<String> utteranceId;
  final Value<String> modelId;
  final Value<int> dim;
  final Value<Uint8List> vector;
  final Value<int> createdAt;
  final Value<int> rowid;
  const EmbeddingCompanion({
    this.utteranceId = const Value.absent(),
    this.modelId = const Value.absent(),
    this.dim = const Value.absent(),
    this.vector = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmbeddingCompanion.insert({
    required String utteranceId,
    required String modelId,
    required int dim,
    required Uint8List vector,
    required int createdAt,
    this.rowid = const Value.absent(),
  })  : utteranceId = Value(utteranceId),
        modelId = Value(modelId),
        dim = Value(dim),
        vector = Value(vector),
        createdAt = Value(createdAt);
  static Insertable<EmbeddingData> custom({
    Expression<String>? utteranceId,
    Expression<String>? modelId,
    Expression<int>? dim,
    Expression<Uint8List>? vector,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (utteranceId != null) 'utterance_id': utteranceId,
      if (modelId != null) 'model_id': modelId,
      if (dim != null) 'dim': dim,
      if (vector != null) 'vector': vector,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmbeddingCompanion copyWith(
      {Value<String>? utteranceId,
      Value<String>? modelId,
      Value<int>? dim,
      Value<Uint8List>? vector,
      Value<int>? createdAt,
      Value<int>? rowid}) {
    return EmbeddingCompanion(
      utteranceId: utteranceId ?? this.utteranceId,
      modelId: modelId ?? this.modelId,
      dim: dim ?? this.dim,
      vector: vector ?? this.vector,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (utteranceId.present) {
      map['utterance_id'] = Variable<String>(utteranceId.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (dim.present) {
      map['dim'] = Variable<int>(dim.value);
    }
    if (vector.present) {
      map['vector'] = Variable<Uint8List>(vector.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmbeddingCompanion(')
          ..write('utteranceId: $utteranceId, ')
          ..write('modelId: $modelId, ')
          ..write('dim: $dim, ')
          ..write('vector: $vector, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Episode extends Table with TableInfo<Episode, EpisodeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Episode(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES recording(id)ON DELETE CASCADE');
  static const VerificationMeta _startedAtUtcMeta =
      const VerificationMeta('startedAtUtc');
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
      'started_at_utc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _endedAtUtcMeta =
      const VerificationMeta('endedAtUtc');
  late final GeneratedColumn<int> endedAtUtc = GeneratedColumn<int>(
      'ended_at_utc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _detectorMeta =
      const VerificationMeta('detector');
  late final GeneratedColumn<String> detector = GeneratedColumn<String>(
      'detector', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _confidenceMeta =
      const VerificationMeta('confidence');
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
      'confidence', aliasedName, true,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordingId,
        startedAtUtc,
        endedAtUtc,
        detector,
        revision,
        confidence
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode';
  @override
  VerificationContext validateIntegrity(Insertable<EpisodeData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
          _startedAtUtcMeta,
          startedAtUtc.isAcceptableOrUnknown(
              data['started_at_utc']!, _startedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_startedAtUtcMeta);
    }
    if (data.containsKey('ended_at_utc')) {
      context.handle(
          _endedAtUtcMeta,
          endedAtUtc.isAcceptableOrUnknown(
              data['ended_at_utc']!, _endedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_endedAtUtcMeta);
    }
    if (data.containsKey('detector')) {
      context.handle(_detectorMeta,
          detector.isAcceptableOrUnknown(data['detector']!, _detectorMeta));
    } else if (isInserting) {
      context.missing(_detectorMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('confidence')) {
      context.handle(
          _confidenceMeta,
          confidence.isAcceptableOrUnknown(
              data['confidence']!, _confidenceMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EpisodeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      startedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at_utc'])!,
      endedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ended_at_utc'])!,
      detector: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}detector'])!,
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      confidence: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}confidence']),
    );
  }

  @override
  Episode createAlias(String alias) {
    return Episode(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class EpisodeData extends DataClass implements Insertable<EpisodeData> {
  final String id;
  final String recordingId;
  final int startedAtUtc;
  final int endedAtUtc;
  final String detector;

  /// silence_gap | model
  final int revision;
  final double? confidence;
  const EpisodeData(
      {required this.id,
      required this.recordingId,
      required this.startedAtUtc,
      required this.endedAtUtc,
      required this.detector,
      required this.revision,
      this.confidence});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    map['ended_at_utc'] = Variable<int>(endedAtUtc);
    map['detector'] = Variable<String>(detector);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    return map;
  }

  EpisodeCompanion toCompanion(bool nullToAbsent) {
    return EpisodeCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      startedAtUtc: Value(startedAtUtc),
      endedAtUtc: Value(endedAtUtc),
      detector: Value(detector),
      revision: Value(revision),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
    );
  }

  factory EpisodeData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeData(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recording_id']),
      startedAtUtc: serializer.fromJson<int>(json['started_at_utc']),
      endedAtUtc: serializer.fromJson<int>(json['ended_at_utc']),
      detector: serializer.fromJson<String>(json['detector']),
      revision: serializer.fromJson<int>(json['revision']),
      confidence: serializer.fromJson<double?>(json['confidence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recording_id': serializer.toJson<String>(recordingId),
      'started_at_utc': serializer.toJson<int>(startedAtUtc),
      'ended_at_utc': serializer.toJson<int>(endedAtUtc),
      'detector': serializer.toJson<String>(detector),
      'revision': serializer.toJson<int>(revision),
      'confidence': serializer.toJson<double?>(confidence),
    };
  }

  EpisodeData copyWith(
          {String? id,
          String? recordingId,
          int? startedAtUtc,
          int? endedAtUtc,
          String? detector,
          int? revision,
          Value<double?> confidence = const Value.absent()}) =>
      EpisodeData(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        startedAtUtc: startedAtUtc ?? this.startedAtUtc,
        endedAtUtc: endedAtUtc ?? this.endedAtUtc,
        detector: detector ?? this.detector,
        revision: revision ?? this.revision,
        confidence: confidence.present ? confidence.value : this.confidence,
      );
  EpisodeData copyWithCompanion(EpisodeCompanion data) {
    return EpisodeData(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      endedAtUtc:
          data.endedAtUtc.present ? data.endedAtUtc.value : this.endedAtUtc,
      detector: data.detector.present ? data.detector.value : this.detector,
      revision: data.revision.present ? data.revision.value : this.revision,
      confidence:
          data.confidence.present ? data.confidence.value : this.confidence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeData(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('detector: $detector, ')
          ..write('revision: $revision, ')
          ..write('confidence: $confidence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recordingId, startedAtUtc, endedAtUtc,
      detector, revision, confidence);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeData &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.startedAtUtc == this.startedAtUtc &&
          other.endedAtUtc == this.endedAtUtc &&
          other.detector == this.detector &&
          other.revision == this.revision &&
          other.confidence == this.confidence);
}

class EpisodeCompanion extends UpdateCompanion<EpisodeData> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<int> startedAtUtc;
  final Value<int> endedAtUtc;
  final Value<String> detector;
  final Value<int> revision;
  final Value<double?> confidence;
  final Value<int> rowid;
  const EpisodeCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.endedAtUtc = const Value.absent(),
    this.detector = const Value.absent(),
    this.revision = const Value.absent(),
    this.confidence = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodeCompanion.insert({
    required String id,
    required String recordingId,
    required int startedAtUtc,
    required int endedAtUtc,
    required String detector,
    this.revision = const Value.absent(),
    this.confidence = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        startedAtUtc = Value(startedAtUtc),
        endedAtUtc = Value(endedAtUtc),
        detector = Value(detector);
  static Insertable<EpisodeData> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<int>? startedAtUtc,
    Expression<int>? endedAtUtc,
    Expression<String>? detector,
    Expression<int>? revision,
    Expression<double>? confidence,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (endedAtUtc != null) 'ended_at_utc': endedAtUtc,
      if (detector != null) 'detector': detector,
      if (revision != null) 'revision': revision,
      if (confidence != null) 'confidence': confidence,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodeCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<int>? startedAtUtc,
      Value<int>? endedAtUtc,
      Value<String>? detector,
      Value<int>? revision,
      Value<double?>? confidence,
      Value<int>? rowid}) {
    return EpisodeCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      endedAtUtc: endedAtUtc ?? this.endedAtUtc,
      detector: detector ?? this.detector,
      revision: revision ?? this.revision,
      confidence: confidence ?? this.confidence,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (endedAtUtc.present) {
      map['ended_at_utc'] = Variable<int>(endedAtUtc.value);
    }
    if (detector.present) {
      map['detector'] = Variable<String>(detector.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('detector: $detector, ')
          ..write('revision: $revision, ')
          ..write('confidence: $confidence, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class EpisodeUtterance extends Table
    with TableInfo<EpisodeUtterance, EpisodeUtteranceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  EpisodeUtterance(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _episodeIdMeta =
      const VerificationMeta('episodeId');
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
      'episode_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES episode(id)ON DELETE CASCADE');
  static const VerificationMeta _utteranceIdMeta =
      const VerificationMeta('utteranceId');
  late final GeneratedColumn<String> utteranceId = GeneratedColumn<String>(
      'utterance_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES utterance(id)ON DELETE CASCADE');
  @override
  List<GeneratedColumn> get $columns => [episodeId, utteranceId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode_utterance';
  @override
  VerificationContext validateIntegrity(
      Insertable<EpisodeUtteranceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('episode_id')) {
      context.handle(_episodeIdMeta,
          episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta));
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('utterance_id')) {
      context.handle(
          _utteranceIdMeta,
          utteranceId.isAcceptableOrUnknown(
              data['utterance_id']!, _utteranceIdMeta));
    } else if (isInserting) {
      context.missing(_utteranceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {episodeId, utteranceId};
  @override
  EpisodeUtteranceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeUtteranceData(
      episodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episode_id'])!,
      utteranceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}utterance_id'])!,
    );
  }

  @override
  EpisodeUtterance createAlias(String alias) {
    return EpisodeUtterance(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['PRIMARY KEY(episode_id, utterance_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class EpisodeUtteranceData extends DataClass
    implements Insertable<EpisodeUtteranceData> {
  final String episodeId;
  final String utteranceId;
  const EpisodeUtteranceData(
      {required this.episodeId, required this.utteranceId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['episode_id'] = Variable<String>(episodeId);
    map['utterance_id'] = Variable<String>(utteranceId);
    return map;
  }

  EpisodeUtteranceCompanion toCompanion(bool nullToAbsent) {
    return EpisodeUtteranceCompanion(
      episodeId: Value(episodeId),
      utteranceId: Value(utteranceId),
    );
  }

  factory EpisodeUtteranceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeUtteranceData(
      episodeId: serializer.fromJson<String>(json['episode_id']),
      utteranceId: serializer.fromJson<String>(json['utterance_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'episode_id': serializer.toJson<String>(episodeId),
      'utterance_id': serializer.toJson<String>(utteranceId),
    };
  }

  EpisodeUtteranceData copyWith({String? episodeId, String? utteranceId}) =>
      EpisodeUtteranceData(
        episodeId: episodeId ?? this.episodeId,
        utteranceId: utteranceId ?? this.utteranceId,
      );
  EpisodeUtteranceData copyWithCompanion(EpisodeUtteranceCompanion data) {
    return EpisodeUtteranceData(
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      utteranceId:
          data.utteranceId.present ? data.utteranceId.value : this.utteranceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeUtteranceData(')
          ..write('episodeId: $episodeId, ')
          ..write('utteranceId: $utteranceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(episodeId, utteranceId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeUtteranceData &&
          other.episodeId == this.episodeId &&
          other.utteranceId == this.utteranceId);
}

class EpisodeUtteranceCompanion extends UpdateCompanion<EpisodeUtteranceData> {
  final Value<String> episodeId;
  final Value<String> utteranceId;
  final Value<int> rowid;
  const EpisodeUtteranceCompanion({
    this.episodeId = const Value.absent(),
    this.utteranceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodeUtteranceCompanion.insert({
    required String episodeId,
    required String utteranceId,
    this.rowid = const Value.absent(),
  })  : episodeId = Value(episodeId),
        utteranceId = Value(utteranceId);
  static Insertable<EpisodeUtteranceData> custom({
    Expression<String>? episodeId,
    Expression<String>? utteranceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (episodeId != null) 'episode_id': episodeId,
      if (utteranceId != null) 'utterance_id': utteranceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodeUtteranceCompanion copyWith(
      {Value<String>? episodeId,
      Value<String>? utteranceId,
      Value<int>? rowid}) {
    return EpisodeUtteranceCompanion(
      episodeId: episodeId ?? this.episodeId,
      utteranceId: utteranceId ?? this.utteranceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (utteranceId.present) {
      map['utterance_id'] = Variable<String>(utteranceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeUtteranceCompanion(')
          ..write('episodeId: $episodeId, ')
          ..write('utteranceId: $utteranceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Poi extends Table with TableInfo<Poi, PoiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Poi(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES recording(id)ON DELETE CASCADE');
  static const VerificationMeta _episodeIdMeta =
      const VerificationMeta('episodeId');
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
      'episode_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES episode(id)ON DELETE CASCADE');
  static const VerificationMeta _atUtcMeta = const VerificationMeta('atUtc');
  late final GeneratedColumn<int> atUtc = GeneratedColumn<int>(
      'at_utc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _detectorMeta =
      const VerificationMeta('detector');
  late final GeneratedColumn<String> detector = GeneratedColumn<String>(
      'detector', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, recordingId, episodeId, atUtc, kind, detector, payload, revision];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'poi';
  @override
  VerificationContext validateIntegrity(Insertable<PoiData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(_episodeIdMeta,
          episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta));
    }
    if (data.containsKey('at_utc')) {
      context.handle(
          _atUtcMeta, atUtc.isAcceptableOrUnknown(data['at_utc']!, _atUtcMeta));
    } else if (isInserting) {
      context.missing(_atUtcMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('detector')) {
      context.handle(_detectorMeta,
          detector.isAcceptableOrUnknown(data['detector']!, _detectorMeta));
    } else if (isInserting) {
      context.missing(_detectorMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PoiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PoiData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      episodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episode_id']),
      atUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}at_utc'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      detector: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}detector'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
    );
  }

  @override
  Poi createAlias(String alias) {
    return Poi(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PoiData extends DataClass implements Insertable<PoiData> {
  final String id;
  final String recordingId;
  final String? episodeId;
  final int atUtc;
  final String kind;
  final String detector;
  final String? payload;

  /// JSON, kind-specific
  final int revision;
  const PoiData(
      {required this.id,
      required this.recordingId,
      this.episodeId,
      required this.atUtc,
      required this.kind,
      required this.detector,
      this.payload,
      required this.revision});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    if (!nullToAbsent || episodeId != null) {
      map['episode_id'] = Variable<String>(episodeId);
    }
    map['at_utc'] = Variable<int>(atUtc);
    map['kind'] = Variable<String>(kind);
    map['detector'] = Variable<String>(detector);
    if (!nullToAbsent || payload != null) {
      map['payload'] = Variable<String>(payload);
    }
    map['revision'] = Variable<int>(revision);
    return map;
  }

  PoiCompanion toCompanion(bool nullToAbsent) {
    return PoiCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      episodeId: episodeId == null && nullToAbsent
          ? const Value.absent()
          : Value(episodeId),
      atUtc: Value(atUtc),
      kind: Value(kind),
      detector: Value(detector),
      payload: payload == null && nullToAbsent
          ? const Value.absent()
          : Value(payload),
      revision: Value(revision),
    );
  }

  factory PoiData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PoiData(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recording_id']),
      episodeId: serializer.fromJson<String?>(json['episode_id']),
      atUtc: serializer.fromJson<int>(json['at_utc']),
      kind: serializer.fromJson<String>(json['kind']),
      detector: serializer.fromJson<String>(json['detector']),
      payload: serializer.fromJson<String?>(json['payload']),
      revision: serializer.fromJson<int>(json['revision']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recording_id': serializer.toJson<String>(recordingId),
      'episode_id': serializer.toJson<String?>(episodeId),
      'at_utc': serializer.toJson<int>(atUtc),
      'kind': serializer.toJson<String>(kind),
      'detector': serializer.toJson<String>(detector),
      'payload': serializer.toJson<String?>(payload),
      'revision': serializer.toJson<int>(revision),
    };
  }

  PoiData copyWith(
          {String? id,
          String? recordingId,
          Value<String?> episodeId = const Value.absent(),
          int? atUtc,
          String? kind,
          String? detector,
          Value<String?> payload = const Value.absent(),
          int? revision}) =>
      PoiData(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        episodeId: episodeId.present ? episodeId.value : this.episodeId,
        atUtc: atUtc ?? this.atUtc,
        kind: kind ?? this.kind,
        detector: detector ?? this.detector,
        payload: payload.present ? payload.value : this.payload,
        revision: revision ?? this.revision,
      );
  PoiData copyWithCompanion(PoiCompanion data) {
    return PoiData(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      atUtc: data.atUtc.present ? data.atUtc.value : this.atUtc,
      kind: data.kind.present ? data.kind.value : this.kind,
      detector: data.detector.present ? data.detector.value : this.detector,
      payload: data.payload.present ? data.payload.value : this.payload,
      revision: data.revision.present ? data.revision.value : this.revision,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PoiData(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('episodeId: $episodeId, ')
          ..write('atUtc: $atUtc, ')
          ..write('kind: $kind, ')
          ..write('detector: $detector, ')
          ..write('payload: $payload, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, recordingId, episodeId, atUtc, kind, detector, payload, revision);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PoiData &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.episodeId == this.episodeId &&
          other.atUtc == this.atUtc &&
          other.kind == this.kind &&
          other.detector == this.detector &&
          other.payload == this.payload &&
          other.revision == this.revision);
}

class PoiCompanion extends UpdateCompanion<PoiData> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<String?> episodeId;
  final Value<int> atUtc;
  final Value<String> kind;
  final Value<String> detector;
  final Value<String?> payload;
  final Value<int> revision;
  final Value<int> rowid;
  const PoiCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.atUtc = const Value.absent(),
    this.kind = const Value.absent(),
    this.detector = const Value.absent(),
    this.payload = const Value.absent(),
    this.revision = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PoiCompanion.insert({
    required String id,
    required String recordingId,
    this.episodeId = const Value.absent(),
    required int atUtc,
    required String kind,
    required String detector,
    this.payload = const Value.absent(),
    this.revision = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        atUtc = Value(atUtc),
        kind = Value(kind),
        detector = Value(detector);
  static Insertable<PoiData> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<String>? episodeId,
    Expression<int>? atUtc,
    Expression<String>? kind,
    Expression<String>? detector,
    Expression<String>? payload,
    Expression<int>? revision,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (episodeId != null) 'episode_id': episodeId,
      if (atUtc != null) 'at_utc': atUtc,
      if (kind != null) 'kind': kind,
      if (detector != null) 'detector': detector,
      if (payload != null) 'payload': payload,
      if (revision != null) 'revision': revision,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PoiCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<String?>? episodeId,
      Value<int>? atUtc,
      Value<String>? kind,
      Value<String>? detector,
      Value<String?>? payload,
      Value<int>? revision,
      Value<int>? rowid}) {
    return PoiCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      episodeId: episodeId ?? this.episodeId,
      atUtc: atUtc ?? this.atUtc,
      kind: kind ?? this.kind,
      detector: detector ?? this.detector,
      payload: payload ?? this.payload,
      revision: revision ?? this.revision,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (atUtc.present) {
      map['at_utc'] = Variable<int>(atUtc.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (detector.present) {
      map['detector'] = Variable<String>(detector.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PoiCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('episodeId: $episodeId, ')
          ..write('atUtc: $atUtc, ')
          ..write('kind: $kind, ')
          ..write('detector: $detector, ')
          ..write('payload: $payload, ')
          ..write('revision: $revision, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ExtractionRun extends Table
    with TableInfo<ExtractionRun, ExtractionRunData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ExtractionRun(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _episodeIdMeta =
      const VerificationMeta('episodeId');
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
      'episode_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES episode(id)ON DELETE CASCADE');
  static const VerificationMeta _inputSha256Meta =
      const VerificationMeta('inputSha256');
  late final GeneratedColumn<String> inputSha256 = GeneratedColumn<String>(
      'input_sha256', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _schemaVersionMeta =
      const VerificationMeta('schemaVersion');
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
      'schema_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _modelIdMeta =
      const VerificationMeta('modelId');
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
      'model_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
      'started_at', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _finishedAtMeta =
      const VerificationMeta('finishedAt');
  late final GeneratedColumn<int> finishedAt = GeneratedColumn<int>(
      'finished_at', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        episodeId,
        inputSha256,
        schemaVersion,
        modelId,
        status,
        attempts,
        reason,
        createdAt,
        startedAt,
        finishedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'extraction_run';
  @override
  VerificationContext validateIntegrity(Insertable<ExtractionRunData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(_episodeIdMeta,
          episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta));
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('input_sha256')) {
      context.handle(
          _inputSha256Meta,
          inputSha256.isAcceptableOrUnknown(
              data['input_sha256']!, _inputSha256Meta));
    } else if (isInserting) {
      context.missing(_inputSha256Meta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
          _schemaVersionMeta,
          schemaVersion.isAcceptableOrUnknown(
              data['schema_version']!, _schemaVersionMeta));
    } else if (isInserting) {
      context.missing(_schemaVersionMeta);
    }
    if (data.containsKey('model_id')) {
      context.handle(_modelIdMeta,
          modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    }
    if (data.containsKey('finished_at')) {
      context.handle(
          _finishedAtMeta,
          finishedAt.isAcceptableOrUnknown(
              data['finished_at']!, _finishedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {episodeId, inputSha256, schemaVersion},
      ];
  @override
  ExtractionRunData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExtractionRunData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      episodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episode_id'])!,
      inputSha256: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}input_sha256'])!,
      schemaVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}schema_version'])!,
      modelId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_id']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at']),
      finishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}finished_at']),
    );
  }

  @override
  ExtractionRun createAlias(String alias) {
    return ExtractionRun(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['UNIQUE(episode_id, input_sha256, schema_version)'];
  @override
  bool get dontWriteConstraints => true;
}

class ExtractionRunData extends DataClass
    implements Insertable<ExtractionRunData> {
  final String id;
  final String episodeId;
  final String inputSha256;
  final int schemaVersion;
  final String? modelId;
  final String status;

  /// pending | done | failed | gave_up
  final int attempts;
  final String? reason;

  /// model_missing | low_memory | thermal | load_failed | generation_failed | invalid_output | budget | gave_up
  final int createdAt;
  final int? startedAt;
  final int? finishedAt;
  const ExtractionRunData(
      {required this.id,
      required this.episodeId,
      required this.inputSha256,
      required this.schemaVersion,
      this.modelId,
      required this.status,
      required this.attempts,
      this.reason,
      required this.createdAt,
      this.startedAt,
      this.finishedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['episode_id'] = Variable<String>(episodeId);
    map['input_sha256'] = Variable<String>(inputSha256);
    map['schema_version'] = Variable<int>(schemaVersion);
    if (!nullToAbsent || modelId != null) {
      map['model_id'] = Variable<String>(modelId);
    }
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<int>(startedAt);
    }
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<int>(finishedAt);
    }
    return map;
  }

  ExtractionRunCompanion toCompanion(bool nullToAbsent) {
    return ExtractionRunCompanion(
      id: Value(id),
      episodeId: Value(episodeId),
      inputSha256: Value(inputSha256),
      schemaVersion: Value(schemaVersion),
      modelId: modelId == null && nullToAbsent
          ? const Value.absent()
          : Value(modelId),
      status: Value(status),
      attempts: Value(attempts),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
    );
  }

  factory ExtractionRunData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExtractionRunData(
      id: serializer.fromJson<String>(json['id']),
      episodeId: serializer.fromJson<String>(json['episode_id']),
      inputSha256: serializer.fromJson<String>(json['input_sha256']),
      schemaVersion: serializer.fromJson<int>(json['schema_version']),
      modelId: serializer.fromJson<String?>(json['model_id']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      startedAt: serializer.fromJson<int?>(json['started_at']),
      finishedAt: serializer.fromJson<int?>(json['finished_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'episode_id': serializer.toJson<String>(episodeId),
      'input_sha256': serializer.toJson<String>(inputSha256),
      'schema_version': serializer.toJson<int>(schemaVersion),
      'model_id': serializer.toJson<String?>(modelId),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'reason': serializer.toJson<String?>(reason),
      'created_at': serializer.toJson<int>(createdAt),
      'started_at': serializer.toJson<int?>(startedAt),
      'finished_at': serializer.toJson<int?>(finishedAt),
    };
  }

  ExtractionRunData copyWith(
          {String? id,
          String? episodeId,
          String? inputSha256,
          int? schemaVersion,
          Value<String?> modelId = const Value.absent(),
          String? status,
          int? attempts,
          Value<String?> reason = const Value.absent(),
          int? createdAt,
          Value<int?> startedAt = const Value.absent(),
          Value<int?> finishedAt = const Value.absent()}) =>
      ExtractionRunData(
        id: id ?? this.id,
        episodeId: episodeId ?? this.episodeId,
        inputSha256: inputSha256 ?? this.inputSha256,
        schemaVersion: schemaVersion ?? this.schemaVersion,
        modelId: modelId.present ? modelId.value : this.modelId,
        status: status ?? this.status,
        attempts: attempts ?? this.attempts,
        reason: reason.present ? reason.value : this.reason,
        createdAt: createdAt ?? this.createdAt,
        startedAt: startedAt.present ? startedAt.value : this.startedAt,
        finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
      );
  ExtractionRunData copyWithCompanion(ExtractionRunCompanion data) {
    return ExtractionRunData(
      id: data.id.present ? data.id.value : this.id,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      inputSha256:
          data.inputSha256.present ? data.inputSha256.value : this.inputSha256,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt:
          data.finishedAt.present ? data.finishedAt.value : this.finishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExtractionRunData(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('inputSha256: $inputSha256, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('modelId: $modelId, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, episodeId, inputSha256, schemaVersion,
      modelId, status, attempts, reason, createdAt, startedAt, finishedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExtractionRunData &&
          other.id == this.id &&
          other.episodeId == this.episodeId &&
          other.inputSha256 == this.inputSha256 &&
          other.schemaVersion == this.schemaVersion &&
          other.modelId == this.modelId &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt);
}

class ExtractionRunCompanion extends UpdateCompanion<ExtractionRunData> {
  final Value<String> id;
  final Value<String> episodeId;
  final Value<String> inputSha256;
  final Value<int> schemaVersion;
  final Value<String?> modelId;
  final Value<String> status;
  final Value<int> attempts;
  final Value<String?> reason;
  final Value<int> createdAt;
  final Value<int?> startedAt;
  final Value<int?> finishedAt;
  final Value<int> rowid;
  const ExtractionRunCompanion({
    this.id = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.inputSha256 = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.modelId = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExtractionRunCompanion.insert({
    required String id,
    required String episodeId,
    required String inputSha256,
    required int schemaVersion,
    this.modelId = const Value.absent(),
    required String status,
    this.attempts = const Value.absent(),
    this.reason = const Value.absent(),
    required int createdAt,
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        episodeId = Value(episodeId),
        inputSha256 = Value(inputSha256),
        schemaVersion = Value(schemaVersion),
        status = Value(status),
        createdAt = Value(createdAt);
  static Insertable<ExtractionRunData> custom({
    Expression<String>? id,
    Expression<String>? episodeId,
    Expression<String>? inputSha256,
    Expression<int>? schemaVersion,
    Expression<String>? modelId,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<String>? reason,
    Expression<int>? createdAt,
    Expression<int>? startedAt,
    Expression<int>? finishedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (episodeId != null) 'episode_id': episodeId,
      if (inputSha256 != null) 'input_sha256': inputSha256,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (modelId != null) 'model_id': modelId,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExtractionRunCompanion copyWith(
      {Value<String>? id,
      Value<String>? episodeId,
      Value<String>? inputSha256,
      Value<int>? schemaVersion,
      Value<String?>? modelId,
      Value<String>? status,
      Value<int>? attempts,
      Value<String?>? reason,
      Value<int>? createdAt,
      Value<int?>? startedAt,
      Value<int?>? finishedAt,
      Value<int>? rowid}) {
    return ExtractionRunCompanion(
      id: id ?? this.id,
      episodeId: episodeId ?? this.episodeId,
      inputSha256: inputSha256 ?? this.inputSha256,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      modelId: modelId ?? this.modelId,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (inputSha256.present) {
      map['input_sha256'] = Variable<String>(inputSha256.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<int>(finishedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExtractionRunCompanion(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('inputSha256: $inputSha256, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('modelId: $modelId, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Proposal extends Table with TableInfo<Proposal, ProposalData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Proposal(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
      'run_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL REFERENCES extraction_run(id)ON DELETE CASCADE');
  static const VerificationMeta _episodeIdMeta =
      const VerificationMeta('episodeId');
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
      'episode_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES episode(id)ON DELETE CASCADE');
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _editedPayloadMeta =
      const VerificationMeta('editedPayload');
  late final GeneratedColumn<String> editedPayload = GeneratedColumn<String>(
      'edited_payload', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _dedupeKeyMeta =
      const VerificationMeta('dedupeKey');
  late final GeneratedColumn<String> dedupeKey = GeneratedColumn<String>(
      'dedupe_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT \'proposed\'',
      defaultValue: const CustomExpression('\'proposed\''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _decidedAtMeta =
      const VerificationMeta('decidedAt');
  late final GeneratedColumn<int> decidedAt = GeneratedColumn<int>(
      'decided_at', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _reviewedRevisionMeta =
      const VerificationMeta('reviewedRevision');
  late final GeneratedColumn<int> reviewedRevision = GeneratedColumn<int>(
      'reviewed_revision', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _approvedAtUtcMeta =
      const VerificationMeta('approvedAtUtc');
  late final GeneratedColumn<int> approvedAtUtc = GeneratedColumn<int>(
      'approved_at_utc', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _approvedZoneMeta =
      const VerificationMeta('approvedZone');
  late final GeneratedColumn<String> approvedZone = GeneratedColumn<String>(
      'approved_zone', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        runId,
        episodeId,
        kind,
        payload,
        editedPayload,
        dedupeKey,
        status,
        createdAt,
        decidedAt,
        reviewedRevision,
        approvedAtUtc,
        approvedZone
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proposal';
  @override
  VerificationContext validateIntegrity(Insertable<ProposalData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('run_id')) {
      context.handle(
          _runIdMeta, runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta));
    } else if (isInserting) {
      context.missing(_runIdMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(_episodeIdMeta,
          episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta));
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('edited_payload')) {
      context.handle(
          _editedPayloadMeta,
          editedPayload.isAcceptableOrUnknown(
              data['edited_payload']!, _editedPayloadMeta));
    }
    if (data.containsKey('dedupe_key')) {
      context.handle(_dedupeKeyMeta,
          dedupeKey.isAcceptableOrUnknown(data['dedupe_key']!, _dedupeKeyMeta));
    } else if (isInserting) {
      context.missing(_dedupeKeyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('decided_at')) {
      context.handle(_decidedAtMeta,
          decidedAt.isAcceptableOrUnknown(data['decided_at']!, _decidedAtMeta));
    }
    if (data.containsKey('reviewed_revision')) {
      context.handle(
          _reviewedRevisionMeta,
          reviewedRevision.isAcceptableOrUnknown(
              data['reviewed_revision']!, _reviewedRevisionMeta));
    }
    if (data.containsKey('approved_at_utc')) {
      context.handle(
          _approvedAtUtcMeta,
          approvedAtUtc.isAcceptableOrUnknown(
              data['approved_at_utc']!, _approvedAtUtcMeta));
    }
    if (data.containsKey('approved_zone')) {
      context.handle(
          _approvedZoneMeta,
          approvedZone.isAcceptableOrUnknown(
              data['approved_zone']!, _approvedZoneMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProposalData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProposalData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      runId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}run_id'])!,
      episodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episode_id'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      editedPayload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}edited_payload']),
      dedupeKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dedupe_key'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      decidedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}decided_at']),
      reviewedRevision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reviewed_revision']),
      approvedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}approved_at_utc']),
      approvedZone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}approved_zone']),
    );
  }

  @override
  Proposal createAlias(String alias) {
    return Proposal(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ProposalData extends DataClass implements Insertable<ProposalData> {
  final String id;
  final String runId;
  final String episodeId;
  final String kind;

  /// transaction | event | commitment | action_item
  final String payload;

  /// JSON, one schema per kind
  final String? editedPayload;
  final String dedupeKey;
  final String status;

  /// proposed | accepted | edited | rejected | expired
  final int createdAt;
  final int? decidedAt;
  final int? reviewedRevision;
  final int? approvedAtUtc;
  final String? approvedZone;
  const ProposalData(
      {required this.id,
      required this.runId,
      required this.episodeId,
      required this.kind,
      required this.payload,
      this.editedPayload,
      required this.dedupeKey,
      required this.status,
      required this.createdAt,
      this.decidedAt,
      this.reviewedRevision,
      this.approvedAtUtc,
      this.approvedZone});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['run_id'] = Variable<String>(runId);
    map['episode_id'] = Variable<String>(episodeId);
    map['kind'] = Variable<String>(kind);
    map['payload'] = Variable<String>(payload);
    if (!nullToAbsent || editedPayload != null) {
      map['edited_payload'] = Variable<String>(editedPayload);
    }
    map['dedupe_key'] = Variable<String>(dedupeKey);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || decidedAt != null) {
      map['decided_at'] = Variable<int>(decidedAt);
    }
    if (!nullToAbsent || reviewedRevision != null) {
      map['reviewed_revision'] = Variable<int>(reviewedRevision);
    }
    if (!nullToAbsent || approvedAtUtc != null) {
      map['approved_at_utc'] = Variable<int>(approvedAtUtc);
    }
    if (!nullToAbsent || approvedZone != null) {
      map['approved_zone'] = Variable<String>(approvedZone);
    }
    return map;
  }

  ProposalCompanion toCompanion(bool nullToAbsent) {
    return ProposalCompanion(
      id: Value(id),
      runId: Value(runId),
      episodeId: Value(episodeId),
      kind: Value(kind),
      payload: Value(payload),
      editedPayload: editedPayload == null && nullToAbsent
          ? const Value.absent()
          : Value(editedPayload),
      dedupeKey: Value(dedupeKey),
      status: Value(status),
      createdAt: Value(createdAt),
      decidedAt: decidedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(decidedAt),
      reviewedRevision: reviewedRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewedRevision),
      approvedAtUtc: approvedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedAtUtc),
      approvedZone: approvedZone == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedZone),
    );
  }

  factory ProposalData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProposalData(
      id: serializer.fromJson<String>(json['id']),
      runId: serializer.fromJson<String>(json['run_id']),
      episodeId: serializer.fromJson<String>(json['episode_id']),
      kind: serializer.fromJson<String>(json['kind']),
      payload: serializer.fromJson<String>(json['payload']),
      editedPayload: serializer.fromJson<String?>(json['edited_payload']),
      dedupeKey: serializer.fromJson<String>(json['dedupe_key']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      decidedAt: serializer.fromJson<int?>(json['decided_at']),
      reviewedRevision: serializer.fromJson<int?>(json['reviewed_revision']),
      approvedAtUtc: serializer.fromJson<int?>(json['approved_at_utc']),
      approvedZone: serializer.fromJson<String?>(json['approved_zone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'run_id': serializer.toJson<String>(runId),
      'episode_id': serializer.toJson<String>(episodeId),
      'kind': serializer.toJson<String>(kind),
      'payload': serializer.toJson<String>(payload),
      'edited_payload': serializer.toJson<String?>(editedPayload),
      'dedupe_key': serializer.toJson<String>(dedupeKey),
      'status': serializer.toJson<String>(status),
      'created_at': serializer.toJson<int>(createdAt),
      'decided_at': serializer.toJson<int?>(decidedAt),
      'reviewed_revision': serializer.toJson<int?>(reviewedRevision),
      'approved_at_utc': serializer.toJson<int?>(approvedAtUtc),
      'approved_zone': serializer.toJson<String?>(approvedZone),
    };
  }

  ProposalData copyWith(
          {String? id,
          String? runId,
          String? episodeId,
          String? kind,
          String? payload,
          Value<String?> editedPayload = const Value.absent(),
          String? dedupeKey,
          String? status,
          int? createdAt,
          Value<int?> decidedAt = const Value.absent(),
          Value<int?> reviewedRevision = const Value.absent(),
          Value<int?> approvedAtUtc = const Value.absent(),
          Value<String?> approvedZone = const Value.absent()}) =>
      ProposalData(
        id: id ?? this.id,
        runId: runId ?? this.runId,
        episodeId: episodeId ?? this.episodeId,
        kind: kind ?? this.kind,
        payload: payload ?? this.payload,
        editedPayload:
            editedPayload.present ? editedPayload.value : this.editedPayload,
        dedupeKey: dedupeKey ?? this.dedupeKey,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        decidedAt: decidedAt.present ? decidedAt.value : this.decidedAt,
        reviewedRevision: reviewedRevision.present
            ? reviewedRevision.value
            : this.reviewedRevision,
        approvedAtUtc:
            approvedAtUtc.present ? approvedAtUtc.value : this.approvedAtUtc,
        approvedZone:
            approvedZone.present ? approvedZone.value : this.approvedZone,
      );
  ProposalData copyWithCompanion(ProposalCompanion data) {
    return ProposalData(
      id: data.id.present ? data.id.value : this.id,
      runId: data.runId.present ? data.runId.value : this.runId,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      kind: data.kind.present ? data.kind.value : this.kind,
      payload: data.payload.present ? data.payload.value : this.payload,
      editedPayload: data.editedPayload.present
          ? data.editedPayload.value
          : this.editedPayload,
      dedupeKey: data.dedupeKey.present ? data.dedupeKey.value : this.dedupeKey,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      decidedAt: data.decidedAt.present ? data.decidedAt.value : this.decidedAt,
      reviewedRevision: data.reviewedRevision.present
          ? data.reviewedRevision.value
          : this.reviewedRevision,
      approvedAtUtc: data.approvedAtUtc.present
          ? data.approvedAtUtc.value
          : this.approvedAtUtc,
      approvedZone: data.approvedZone.present
          ? data.approvedZone.value
          : this.approvedZone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProposalData(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('episodeId: $episodeId, ')
          ..write('kind: $kind, ')
          ..write('payload: $payload, ')
          ..write('editedPayload: $editedPayload, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('decidedAt: $decidedAt, ')
          ..write('reviewedRevision: $reviewedRevision, ')
          ..write('approvedAtUtc: $approvedAtUtc, ')
          ..write('approvedZone: $approvedZone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      runId,
      episodeId,
      kind,
      payload,
      editedPayload,
      dedupeKey,
      status,
      createdAt,
      decidedAt,
      reviewedRevision,
      approvedAtUtc,
      approvedZone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProposalData &&
          other.id == this.id &&
          other.runId == this.runId &&
          other.episodeId == this.episodeId &&
          other.kind == this.kind &&
          other.payload == this.payload &&
          other.editedPayload == this.editedPayload &&
          other.dedupeKey == this.dedupeKey &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.decidedAt == this.decidedAt &&
          other.reviewedRevision == this.reviewedRevision &&
          other.approvedAtUtc == this.approvedAtUtc &&
          other.approvedZone == this.approvedZone);
}

class ProposalCompanion extends UpdateCompanion<ProposalData> {
  final Value<String> id;
  final Value<String> runId;
  final Value<String> episodeId;
  final Value<String> kind;
  final Value<String> payload;
  final Value<String?> editedPayload;
  final Value<String> dedupeKey;
  final Value<String> status;
  final Value<int> createdAt;
  final Value<int?> decidedAt;
  final Value<int?> reviewedRevision;
  final Value<int?> approvedAtUtc;
  final Value<String?> approvedZone;
  final Value<int> rowid;
  const ProposalCompanion({
    this.id = const Value.absent(),
    this.runId = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.kind = const Value.absent(),
    this.payload = const Value.absent(),
    this.editedPayload = const Value.absent(),
    this.dedupeKey = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.decidedAt = const Value.absent(),
    this.reviewedRevision = const Value.absent(),
    this.approvedAtUtc = const Value.absent(),
    this.approvedZone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProposalCompanion.insert({
    required String id,
    required String runId,
    required String episodeId,
    required String kind,
    required String payload,
    this.editedPayload = const Value.absent(),
    required String dedupeKey,
    this.status = const Value.absent(),
    required int createdAt,
    this.decidedAt = const Value.absent(),
    this.reviewedRevision = const Value.absent(),
    this.approvedAtUtc = const Value.absent(),
    this.approvedZone = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        runId = Value(runId),
        episodeId = Value(episodeId),
        kind = Value(kind),
        payload = Value(payload),
        dedupeKey = Value(dedupeKey),
        createdAt = Value(createdAt);
  static Insertable<ProposalData> custom({
    Expression<String>? id,
    Expression<String>? runId,
    Expression<String>? episodeId,
    Expression<String>? kind,
    Expression<String>? payload,
    Expression<String>? editedPayload,
    Expression<String>? dedupeKey,
    Expression<String>? status,
    Expression<int>? createdAt,
    Expression<int>? decidedAt,
    Expression<int>? reviewedRevision,
    Expression<int>? approvedAtUtc,
    Expression<String>? approvedZone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (runId != null) 'run_id': runId,
      if (episodeId != null) 'episode_id': episodeId,
      if (kind != null) 'kind': kind,
      if (payload != null) 'payload': payload,
      if (editedPayload != null) 'edited_payload': editedPayload,
      if (dedupeKey != null) 'dedupe_key': dedupeKey,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (decidedAt != null) 'decided_at': decidedAt,
      if (reviewedRevision != null) 'reviewed_revision': reviewedRevision,
      if (approvedAtUtc != null) 'approved_at_utc': approvedAtUtc,
      if (approvedZone != null) 'approved_zone': approvedZone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProposalCompanion copyWith(
      {Value<String>? id,
      Value<String>? runId,
      Value<String>? episodeId,
      Value<String>? kind,
      Value<String>? payload,
      Value<String?>? editedPayload,
      Value<String>? dedupeKey,
      Value<String>? status,
      Value<int>? createdAt,
      Value<int?>? decidedAt,
      Value<int?>? reviewedRevision,
      Value<int?>? approvedAtUtc,
      Value<String?>? approvedZone,
      Value<int>? rowid}) {
    return ProposalCompanion(
      id: id ?? this.id,
      runId: runId ?? this.runId,
      episodeId: episodeId ?? this.episodeId,
      kind: kind ?? this.kind,
      payload: payload ?? this.payload,
      editedPayload: editedPayload ?? this.editedPayload,
      dedupeKey: dedupeKey ?? this.dedupeKey,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt ?? this.decidedAt,
      reviewedRevision: reviewedRevision ?? this.reviewedRevision,
      approvedAtUtc: approvedAtUtc ?? this.approvedAtUtc,
      approvedZone: approvedZone ?? this.approvedZone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (editedPayload.present) {
      map['edited_payload'] = Variable<String>(editedPayload.value);
    }
    if (dedupeKey.present) {
      map['dedupe_key'] = Variable<String>(dedupeKey.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (decidedAt.present) {
      map['decided_at'] = Variable<int>(decidedAt.value);
    }
    if (reviewedRevision.present) {
      map['reviewed_revision'] = Variable<int>(reviewedRevision.value);
    }
    if (approvedAtUtc.present) {
      map['approved_at_utc'] = Variable<int>(approvedAtUtc.value);
    }
    if (approvedZone.present) {
      map['approved_zone'] = Variable<String>(approvedZone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProposalCompanion(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('episodeId: $episodeId, ')
          ..write('kind: $kind, ')
          ..write('payload: $payload, ')
          ..write('editedPayload: $editedPayload, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('decidedAt: $decidedAt, ')
          ..write('reviewedRevision: $reviewedRevision, ')
          ..write('approvedAtUtc: $approvedAtUtc, ')
          ..write('approvedZone: $approvedZone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ProposalEvidence extends Table
    with TableInfo<ProposalEvidence, ProposalEvidenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ProposalEvidence(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _proposalIdMeta =
      const VerificationMeta('proposalId');
  late final GeneratedColumn<String> proposalId = GeneratedColumn<String>(
      'proposal_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES proposal(id)ON DELETE CASCADE');
  static const VerificationMeta _utteranceIdMeta =
      const VerificationMeta('utteranceId');
  late final GeneratedColumn<String> utteranceId = GeneratedColumn<String>(
      'utterance_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES utterance(id)ON DELETE CASCADE');
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [proposalId, utteranceId, revision];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proposal_evidence';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProposalEvidenceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('proposal_id')) {
      context.handle(
          _proposalIdMeta,
          proposalId.isAcceptableOrUnknown(
              data['proposal_id']!, _proposalIdMeta));
    } else if (isInserting) {
      context.missing(_proposalIdMeta);
    }
    if (data.containsKey('utterance_id')) {
      context.handle(
          _utteranceIdMeta,
          utteranceId.isAcceptableOrUnknown(
              data['utterance_id']!, _utteranceIdMeta));
    } else if (isInserting) {
      context.missing(_utteranceIdMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    } else if (isInserting) {
      context.missing(_revisionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {proposalId, utteranceId};
  @override
  ProposalEvidenceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProposalEvidenceData(
      proposalId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}proposal_id'])!,
      utteranceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}utterance_id'])!,
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
    );
  }

  @override
  ProposalEvidence createAlias(String alias) {
    return ProposalEvidence(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['PRIMARY KEY(proposal_id, utterance_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class ProposalEvidenceData extends DataClass
    implements Insertable<ProposalEvidenceData> {
  final String proposalId;
  final String utteranceId;
  final int revision;
  const ProposalEvidenceData(
      {required this.proposalId,
      required this.utteranceId,
      required this.revision});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['proposal_id'] = Variable<String>(proposalId);
    map['utterance_id'] = Variable<String>(utteranceId);
    map['revision'] = Variable<int>(revision);
    return map;
  }

  ProposalEvidenceCompanion toCompanion(bool nullToAbsent) {
    return ProposalEvidenceCompanion(
      proposalId: Value(proposalId),
      utteranceId: Value(utteranceId),
      revision: Value(revision),
    );
  }

  factory ProposalEvidenceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProposalEvidenceData(
      proposalId: serializer.fromJson<String>(json['proposal_id']),
      utteranceId: serializer.fromJson<String>(json['utterance_id']),
      revision: serializer.fromJson<int>(json['revision']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'proposal_id': serializer.toJson<String>(proposalId),
      'utterance_id': serializer.toJson<String>(utteranceId),
      'revision': serializer.toJson<int>(revision),
    };
  }

  ProposalEvidenceData copyWith(
          {String? proposalId, String? utteranceId, int? revision}) =>
      ProposalEvidenceData(
        proposalId: proposalId ?? this.proposalId,
        utteranceId: utteranceId ?? this.utteranceId,
        revision: revision ?? this.revision,
      );
  ProposalEvidenceData copyWithCompanion(ProposalEvidenceCompanion data) {
    return ProposalEvidenceData(
      proposalId:
          data.proposalId.present ? data.proposalId.value : this.proposalId,
      utteranceId:
          data.utteranceId.present ? data.utteranceId.value : this.utteranceId,
      revision: data.revision.present ? data.revision.value : this.revision,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProposalEvidenceData(')
          ..write('proposalId: $proposalId, ')
          ..write('utteranceId: $utteranceId, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(proposalId, utteranceId, revision);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProposalEvidenceData &&
          other.proposalId == this.proposalId &&
          other.utteranceId == this.utteranceId &&
          other.revision == this.revision);
}

class ProposalEvidenceCompanion extends UpdateCompanion<ProposalEvidenceData> {
  final Value<String> proposalId;
  final Value<String> utteranceId;
  final Value<int> revision;
  final Value<int> rowid;
  const ProposalEvidenceCompanion({
    this.proposalId = const Value.absent(),
    this.utteranceId = const Value.absent(),
    this.revision = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProposalEvidenceCompanion.insert({
    required String proposalId,
    required String utteranceId,
    required int revision,
    this.rowid = const Value.absent(),
  })  : proposalId = Value(proposalId),
        utteranceId = Value(utteranceId),
        revision = Value(revision);
  static Insertable<ProposalEvidenceData> custom({
    Expression<String>? proposalId,
    Expression<String>? utteranceId,
    Expression<int>? revision,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (proposalId != null) 'proposal_id': proposalId,
      if (utteranceId != null) 'utterance_id': utteranceId,
      if (revision != null) 'revision': revision,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProposalEvidenceCompanion copyWith(
      {Value<String>? proposalId,
      Value<String>? utteranceId,
      Value<int>? revision,
      Value<int>? rowid}) {
    return ProposalEvidenceCompanion(
      proposalId: proposalId ?? this.proposalId,
      utteranceId: utteranceId ?? this.utteranceId,
      revision: revision ?? this.revision,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (proposalId.present) {
      map['proposal_id'] = Variable<String>(proposalId.value);
    }
    if (utteranceId.present) {
      map['utterance_id'] = Variable<String>(utteranceId.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProposalEvidenceCompanion(')
          ..write('proposalId: $proposalId, ')
          ..write('utteranceId: $utteranceId, ')
          ..write('revision: $revision, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Effect extends Table with TableInfo<Effect, EffectData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Effect(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _proposalIdMeta =
      const VerificationMeta('proposalId');
  late final GeneratedColumn<String> proposalId = GeneratedColumn<String>(
      'proposal_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES proposal(id)ON DELETE CASCADE');
  static const VerificationMeta _adapterMeta =
      const VerificationMeta('adapter');
  late final GeneratedColumn<String> adapter = GeneratedColumn<String>(
      'adapter', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _requestPayloadMeta =
      const VerificationMeta('requestPayload');
  late final GeneratedColumn<String> requestPayload = GeneratedColumn<String>(
      'request_payload', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _osRefMeta = const VerificationMeta('osRef');
  late final GeneratedColumn<String> osRef = GeneratedColumn<String>(
      'os_ref', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _attemptedAtMeta =
      const VerificationMeta('attemptedAt');
  late final GeneratedColumn<int> attemptedAt = GeneratedColumn<int>(
      'attempted_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _confirmedAtMeta =
      const VerificationMeta('confirmedAt');
  late final GeneratedColumn<int> confirmedAt = GeneratedColumn<int>(
      'confirmed_at', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        proposalId,
        adapter,
        requestPayload,
        osRef,
        status,
        attemptedAt,
        confirmedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'effect';
  @override
  VerificationContext validateIntegrity(Insertable<EffectData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('proposal_id')) {
      context.handle(
          _proposalIdMeta,
          proposalId.isAcceptableOrUnknown(
              data['proposal_id']!, _proposalIdMeta));
    } else if (isInserting) {
      context.missing(_proposalIdMeta);
    }
    if (data.containsKey('adapter')) {
      context.handle(_adapterMeta,
          adapter.isAcceptableOrUnknown(data['adapter']!, _adapterMeta));
    } else if (isInserting) {
      context.missing(_adapterMeta);
    }
    if (data.containsKey('request_payload')) {
      context.handle(
          _requestPayloadMeta,
          requestPayload.isAcceptableOrUnknown(
              data['request_payload']!, _requestPayloadMeta));
    } else if (isInserting) {
      context.missing(_requestPayloadMeta);
    }
    if (data.containsKey('os_ref')) {
      context.handle(
          _osRefMeta, osRef.isAcceptableOrUnknown(data['os_ref']!, _osRefMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('attempted_at')) {
      context.handle(
          _attemptedAtMeta,
          attemptedAt.isAcceptableOrUnknown(
              data['attempted_at']!, _attemptedAtMeta));
    } else if (isInserting) {
      context.missing(_attemptedAtMeta);
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
          _confirmedAtMeta,
          confirmedAt.isAcceptableOrUnknown(
              data['confirmed_at']!, _confirmedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EffectData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EffectData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      proposalId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}proposal_id'])!,
      adapter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}adapter'])!,
      requestPayload: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}request_payload'])!,
      osRef: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}os_ref']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attemptedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempted_at'])!,
      confirmedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}confirmed_at']),
    );
  }

  @override
  Effect createAlias(String alias) {
    return Effect(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class EffectData extends DataClass implements Insertable<EffectData> {
  final String id;
  final String proposalId;
  final String adapter;

  /// calendar | reminder
  final String requestPayload;
  final String? osRef;
  final String status;

  /// attempted | confirmed | failed | cancelled
  final int attemptedAt;
  final int? confirmedAt;
  const EffectData(
      {required this.id,
      required this.proposalId,
      required this.adapter,
      required this.requestPayload,
      this.osRef,
      required this.status,
      required this.attemptedAt,
      this.confirmedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['proposal_id'] = Variable<String>(proposalId);
    map['adapter'] = Variable<String>(adapter);
    map['request_payload'] = Variable<String>(requestPayload);
    if (!nullToAbsent || osRef != null) {
      map['os_ref'] = Variable<String>(osRef);
    }
    map['status'] = Variable<String>(status);
    map['attempted_at'] = Variable<int>(attemptedAt);
    if (!nullToAbsent || confirmedAt != null) {
      map['confirmed_at'] = Variable<int>(confirmedAt);
    }
    return map;
  }

  EffectCompanion toCompanion(bool nullToAbsent) {
    return EffectCompanion(
      id: Value(id),
      proposalId: Value(proposalId),
      adapter: Value(adapter),
      requestPayload: Value(requestPayload),
      osRef:
          osRef == null && nullToAbsent ? const Value.absent() : Value(osRef),
      status: Value(status),
      attemptedAt: Value(attemptedAt),
      confirmedAt: confirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedAt),
    );
  }

  factory EffectData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EffectData(
      id: serializer.fromJson<String>(json['id']),
      proposalId: serializer.fromJson<String>(json['proposal_id']),
      adapter: serializer.fromJson<String>(json['adapter']),
      requestPayload: serializer.fromJson<String>(json['request_payload']),
      osRef: serializer.fromJson<String?>(json['os_ref']),
      status: serializer.fromJson<String>(json['status']),
      attemptedAt: serializer.fromJson<int>(json['attempted_at']),
      confirmedAt: serializer.fromJson<int?>(json['confirmed_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'proposal_id': serializer.toJson<String>(proposalId),
      'adapter': serializer.toJson<String>(adapter),
      'request_payload': serializer.toJson<String>(requestPayload),
      'os_ref': serializer.toJson<String?>(osRef),
      'status': serializer.toJson<String>(status),
      'attempted_at': serializer.toJson<int>(attemptedAt),
      'confirmed_at': serializer.toJson<int?>(confirmedAt),
    };
  }

  EffectData copyWith(
          {String? id,
          String? proposalId,
          String? adapter,
          String? requestPayload,
          Value<String?> osRef = const Value.absent(),
          String? status,
          int? attemptedAt,
          Value<int?> confirmedAt = const Value.absent()}) =>
      EffectData(
        id: id ?? this.id,
        proposalId: proposalId ?? this.proposalId,
        adapter: adapter ?? this.adapter,
        requestPayload: requestPayload ?? this.requestPayload,
        osRef: osRef.present ? osRef.value : this.osRef,
        status: status ?? this.status,
        attemptedAt: attemptedAt ?? this.attemptedAt,
        confirmedAt: confirmedAt.present ? confirmedAt.value : this.confirmedAt,
      );
  EffectData copyWithCompanion(EffectCompanion data) {
    return EffectData(
      id: data.id.present ? data.id.value : this.id,
      proposalId:
          data.proposalId.present ? data.proposalId.value : this.proposalId,
      adapter: data.adapter.present ? data.adapter.value : this.adapter,
      requestPayload: data.requestPayload.present
          ? data.requestPayload.value
          : this.requestPayload,
      osRef: data.osRef.present ? data.osRef.value : this.osRef,
      status: data.status.present ? data.status.value : this.status,
      attemptedAt:
          data.attemptedAt.present ? data.attemptedAt.value : this.attemptedAt,
      confirmedAt:
          data.confirmedAt.present ? data.confirmedAt.value : this.confirmedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EffectData(')
          ..write('id: $id, ')
          ..write('proposalId: $proposalId, ')
          ..write('adapter: $adapter, ')
          ..write('requestPayload: $requestPayload, ')
          ..write('osRef: $osRef, ')
          ..write('status: $status, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('confirmedAt: $confirmedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, proposalId, adapter, requestPayload,
      osRef, status, attemptedAt, confirmedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EffectData &&
          other.id == this.id &&
          other.proposalId == this.proposalId &&
          other.adapter == this.adapter &&
          other.requestPayload == this.requestPayload &&
          other.osRef == this.osRef &&
          other.status == this.status &&
          other.attemptedAt == this.attemptedAt &&
          other.confirmedAt == this.confirmedAt);
}

class EffectCompanion extends UpdateCompanion<EffectData> {
  final Value<String> id;
  final Value<String> proposalId;
  final Value<String> adapter;
  final Value<String> requestPayload;
  final Value<String?> osRef;
  final Value<String> status;
  final Value<int> attemptedAt;
  final Value<int?> confirmedAt;
  final Value<int> rowid;
  const EffectCompanion({
    this.id = const Value.absent(),
    this.proposalId = const Value.absent(),
    this.adapter = const Value.absent(),
    this.requestPayload = const Value.absent(),
    this.osRef = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptedAt = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EffectCompanion.insert({
    required String id,
    required String proposalId,
    required String adapter,
    required String requestPayload,
    this.osRef = const Value.absent(),
    required String status,
    required int attemptedAt,
    this.confirmedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        proposalId = Value(proposalId),
        adapter = Value(adapter),
        requestPayload = Value(requestPayload),
        status = Value(status),
        attemptedAt = Value(attemptedAt);
  static Insertable<EffectData> custom({
    Expression<String>? id,
    Expression<String>? proposalId,
    Expression<String>? adapter,
    Expression<String>? requestPayload,
    Expression<String>? osRef,
    Expression<String>? status,
    Expression<int>? attemptedAt,
    Expression<int>? confirmedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (proposalId != null) 'proposal_id': proposalId,
      if (adapter != null) 'adapter': adapter,
      if (requestPayload != null) 'request_payload': requestPayload,
      if (osRef != null) 'os_ref': osRef,
      if (status != null) 'status': status,
      if (attemptedAt != null) 'attempted_at': attemptedAt,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EffectCompanion copyWith(
      {Value<String>? id,
      Value<String>? proposalId,
      Value<String>? adapter,
      Value<String>? requestPayload,
      Value<String?>? osRef,
      Value<String>? status,
      Value<int>? attemptedAt,
      Value<int?>? confirmedAt,
      Value<int>? rowid}) {
    return EffectCompanion(
      id: id ?? this.id,
      proposalId: proposalId ?? this.proposalId,
      adapter: adapter ?? this.adapter,
      requestPayload: requestPayload ?? this.requestPayload,
      osRef: osRef ?? this.osRef,
      status: status ?? this.status,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (proposalId.present) {
      map['proposal_id'] = Variable<String>(proposalId.value);
    }
    if (adapter.present) {
      map['adapter'] = Variable<String>(adapter.value);
    }
    if (requestPayload.present) {
      map['request_payload'] = Variable<String>(requestPayload.value);
    }
    if (osRef.present) {
      map['os_ref'] = Variable<String>(osRef.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptedAt.present) {
      map['attempted_at'] = Variable<int>(attemptedAt.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<int>(confirmedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EffectCompanion(')
          ..write('id: $id, ')
          ..write('proposalId: $proposalId, ')
          ..write('adapter: $adapter, ')
          ..write('requestPayload: $requestPayload, ')
          ..write('osRef: $osRef, ')
          ..write('status: $status, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$LarpStore extends GeneratedDatabase {
  _$LarpStore(QueryExecutor e) : super(e);
  $LarpStoreManager get managers => $LarpStoreManager(this);
  late final Recording recording = Recording(this);
  late final Utterance utterance = Utterance(this);
  late final Index utteranceRecordingIdx = Index('utterance_recording_idx',
      'CREATE INDEX utterance_recording_idx ON utterance (recording_id, t0_ms)');
  late final UtteranceFts utteranceFts = UtteranceFts(this);
  late final Trigger utteranceAi = Trigger(
      'CREATE TRIGGER utterance_ai AFTER INSERT ON utterance BEGIN INSERT INTO utterance_fts ("rowid", body, body_norm) VALUES (new."rowid", new.body, new.body_norm);END',
      'utterance_ai');
  late final Trigger utteranceAd = Trigger(
      'CREATE TRIGGER utterance_ad AFTER DELETE ON utterance BEGIN INSERT INTO utterance_fts (utterance_fts, "rowid", body, body_norm) VALUES (\'delete\', old."rowid", old.body, old.body_norm);END',
      'utterance_ad');
  late final Trigger utteranceAu = Trigger(
      'CREATE TRIGGER utterance_au AFTER UPDATE OF body, body_norm ON utterance BEGIN INSERT INTO utterance_fts (utterance_fts, "rowid", body, body_norm) VALUES (\'delete\', old."rowid", old.body, old.body_norm);INSERT INTO utterance_fts ("rowid", body, body_norm) VALUES (new."rowid", new.body, new.body_norm);END',
      'utterance_au');
  late final Embedding embedding = Embedding(this);
  late final Episode episode = Episode(this);
  late final EpisodeUtterance episodeUtterance = EpisodeUtterance(this);
  late final Poi poi = Poi(this);
  late final ExtractionRun extractionRun = ExtractionRun(this);
  late final Proposal proposal = Proposal(this);
  late final Index proposalKindStatusIdx = Index('proposal_kind_status_idx',
      'CREATE INDEX proposal_kind_status_idx ON proposal (kind, status, created_at)');
  late final Index proposalDedupeIdx = Index('proposal_dedupe_idx',
      'CREATE INDEX proposal_dedupe_idx ON proposal (kind, dedupe_key)');
  late final ProposalEvidence proposalEvidence = ProposalEvidence(this);
  late final Effect effect = Effect(this);
  late final Index effectProposalIdx = Index('effect_proposal_idx',
      'CREATE INDEX effect_proposal_idx ON effect (proposal_id, adapter, status)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        recording,
        utterance,
        utteranceRecordingIdx,
        utteranceFts,
        utteranceAi,
        utteranceAd,
        utteranceAu,
        embedding,
        episode,
        episodeUtterance,
        poi,
        extractionRun,
        proposal,
        proposalKindStatusIdx,
        proposalDedupeIdx,
        proposalEvidence,
        effect,
        effectProposalIdx
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('recording',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('utterance', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.insert),
            result: [
              TableUpdate('utterance_fts', kind: UpdateKind.insert),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('utterance_fts', kind: UpdateKind.insert),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.update),
            result: [
              TableUpdate('utterance_fts', kind: UpdateKind.insert),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('embedding', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recording',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('episode', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('episode',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('episode_utterance', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('episode_utterance', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recording',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('poi', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('episode',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('poi', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('episode',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('extraction_run', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('extraction_run',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('proposal', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('episode',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('proposal', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('proposal',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('proposal_evidence', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('utterance',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('proposal_evidence', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('proposal',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('effect', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $RecordingCreateCompanionBuilder = RecordingCompanion Function({
  required String id,
  required String source,
  required int startedAtUtc,
  Value<String> clockTrust,
  required String codec,
  required int sampleRate,
  Value<int?> durationMs,
  Value<String?> path,
  required String status,
  Value<int> deletionEpoch,
  Value<String?> audioSha256,
  Value<String?> captureZone,
  Value<int> rowid,
});
typedef $RecordingUpdateCompanionBuilder = RecordingCompanion Function({
  Value<String> id,
  Value<String> source,
  Value<int> startedAtUtc,
  Value<String> clockTrust,
  Value<String> codec,
  Value<int> sampleRate,
  Value<int?> durationMs,
  Value<String?> path,
  Value<String> status,
  Value<int> deletionEpoch,
  Value<String?> audioSha256,
  Value<String?> captureZone,
  Value<int> rowid,
});

final class $RecordingReferences
    extends BaseReferences<_$LarpStore, Recording, RecordingData> {
  $RecordingReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Utterance, List<UtteranceData>>
      _utteranceRefsTable(_$LarpStore db) => MultiTypedResultKey.fromTable(
          db.utterance,
          aliasName:
              $_aliasNameGenerator(db.recording.id, db.utterance.recordingId));

  $UtteranceProcessedTableManager get utteranceRefs {
    final manager = $UtteranceTableManager($_db, $_db.utterance)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_utteranceRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Episode, List<EpisodeData>> _episodeRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.episode,
          aliasName:
              $_aliasNameGenerator(db.recording.id, db.episode.recordingId));

  $EpisodeProcessedTableManager get episodeRefs {
    final manager = $EpisodeTableManager($_db, $_db.episode)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_episodeRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Poi, List<PoiData>> _poiRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.poi,
          aliasName: $_aliasNameGenerator(db.recording.id, db.poi.recordingId));

  $PoiProcessedTableManager get poiRefs {
    final manager = $PoiTableManager($_db, $_db.poi)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_poiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $RecordingFilterComposer extends Composer<_$LarpStore, Recording> {
  $RecordingFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clockTrust => $composableBuilder(
      column: $table.clockTrust, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get codec => $composableBuilder(
      column: $table.codec, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sampleRate => $composableBuilder(
      column: $table.sampleRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletionEpoch => $composableBuilder(
      column: $table.deletionEpoch, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioSha256 => $composableBuilder(
      column: $table.audioSha256, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get captureZone => $composableBuilder(
      column: $table.captureZone, builder: (column) => ColumnFilters(column));

  Expression<bool> utteranceRefs(
      Expression<bool> Function($UtteranceFilterComposer f) f) {
    final $UtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceFilterComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> episodeRefs(
      Expression<bool> Function($EpisodeFilterComposer f) f) {
    final $EpisodeFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeFilterComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> poiRefs(Expression<bool> Function($PoiFilterComposer f) f) {
    final $PoiFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.poi,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PoiFilterComposer(
              $db: $db,
              $table: $db.poi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $RecordingOrderingComposer extends Composer<_$LarpStore, Recording> {
  $RecordingOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clockTrust => $composableBuilder(
      column: $table.clockTrust, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get codec => $composableBuilder(
      column: $table.codec, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sampleRate => $composableBuilder(
      column: $table.sampleRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletionEpoch => $composableBuilder(
      column: $table.deletionEpoch,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioSha256 => $composableBuilder(
      column: $table.audioSha256, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get captureZone => $composableBuilder(
      column: $table.captureZone, builder: (column) => ColumnOrderings(column));
}

class $RecordingAnnotationComposer extends Composer<_$LarpStore, Recording> {
  $RecordingAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => column);

  GeneratedColumn<String> get clockTrust => $composableBuilder(
      column: $table.clockTrust, builder: (column) => column);

  GeneratedColumn<String> get codec =>
      $composableBuilder(column: $table.codec, builder: (column) => column);

  GeneratedColumn<int> get sampleRate => $composableBuilder(
      column: $table.sampleRate, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get deletionEpoch => $composableBuilder(
      column: $table.deletionEpoch, builder: (column) => column);

  GeneratedColumn<String> get audioSha256 => $composableBuilder(
      column: $table.audioSha256, builder: (column) => column);

  GeneratedColumn<String> get captureZone => $composableBuilder(
      column: $table.captureZone, builder: (column) => column);

  Expression<T> utteranceRefs<T extends Object>(
      Expression<T> Function($UtteranceAnnotationComposer a) f) {
    final $UtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceAnnotationComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> episodeRefs<T extends Object>(
      Expression<T> Function($EpisodeAnnotationComposer a) f) {
    final $EpisodeAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeAnnotationComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> poiRefs<T extends Object>(
      Expression<T> Function($PoiAnnotationComposer a) f) {
    final $PoiAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.poi,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PoiAnnotationComposer(
              $db: $db,
              $table: $db.poi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $RecordingTableManager extends RootTableManager<
    _$LarpStore,
    Recording,
    RecordingData,
    $RecordingFilterComposer,
    $RecordingOrderingComposer,
    $RecordingAnnotationComposer,
    $RecordingCreateCompanionBuilder,
    $RecordingUpdateCompanionBuilder,
    (RecordingData, $RecordingReferences),
    RecordingData,
    PrefetchHooks Function(
        {bool utteranceRefs, bool episodeRefs, bool poiRefs})> {
  $RecordingTableManager(_$LarpStore db, Recording table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RecordingFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RecordingOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RecordingAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<int> startedAtUtc = const Value.absent(),
            Value<String> clockTrust = const Value.absent(),
            Value<String> codec = const Value.absent(),
            Value<int> sampleRate = const Value.absent(),
            Value<int?> durationMs = const Value.absent(),
            Value<String?> path = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> deletionEpoch = const Value.absent(),
            Value<String?> audioSha256 = const Value.absent(),
            Value<String?> captureZone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingCompanion(
            id: id,
            source: source,
            startedAtUtc: startedAtUtc,
            clockTrust: clockTrust,
            codec: codec,
            sampleRate: sampleRate,
            durationMs: durationMs,
            path: path,
            status: status,
            deletionEpoch: deletionEpoch,
            audioSha256: audioSha256,
            captureZone: captureZone,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String source,
            required int startedAtUtc,
            Value<String> clockTrust = const Value.absent(),
            required String codec,
            required int sampleRate,
            Value<int?> durationMs = const Value.absent(),
            Value<String?> path = const Value.absent(),
            required String status,
            Value<int> deletionEpoch = const Value.absent(),
            Value<String?> audioSha256 = const Value.absent(),
            Value<String?> captureZone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingCompanion.insert(
            id: id,
            source: source,
            startedAtUtc: startedAtUtc,
            clockTrust: clockTrust,
            codec: codec,
            sampleRate: sampleRate,
            durationMs: durationMs,
            path: path,
            status: status,
            deletionEpoch: deletionEpoch,
            audioSha256: audioSha256,
            captureZone: captureZone,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $RecordingReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {utteranceRefs = false, episodeRefs = false, poiRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (utteranceRefs) db.utterance,
                if (episodeRefs) db.episode,
                if (poiRefs) db.poi
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (utteranceRefs)
                    await $_getPrefetchedData<RecordingData, Recording,
                            UtteranceData>(
                        currentTable: table,
                        referencedTable:
                            $RecordingReferences._utteranceRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $RecordingReferences(db, table, p0).utteranceRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (episodeRefs)
                    await $_getPrefetchedData<RecordingData, Recording,
                            EpisodeData>(
                        currentTable: table,
                        referencedTable:
                            $RecordingReferences._episodeRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $RecordingReferences(db, table, p0).episodeRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (poiRefs)
                    await $_getPrefetchedData<RecordingData, Recording,
                            PoiData>(
                        currentTable: table,
                        referencedTable: $RecordingReferences._poiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $RecordingReferences(db, table, p0).poiRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $RecordingProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Recording,
    RecordingData,
    $RecordingFilterComposer,
    $RecordingOrderingComposer,
    $RecordingAnnotationComposer,
    $RecordingCreateCompanionBuilder,
    $RecordingUpdateCompanionBuilder,
    (RecordingData, $RecordingReferences),
    RecordingData,
    PrefetchHooks Function(
        {bool utteranceRefs, bool episodeRefs, bool poiRefs})>;
typedef $UtteranceCreateCompanionBuilder = UtteranceCompanion Function({
  required String id,
  required String recordingId,
  Value<int> revision,
  Value<String?> supersededBy,
  required int t0Ms,
  required int t1Ms,
  Value<String?> speakerCluster,
  Value<String?> speakerId,
  required String body,
  required String bodyNorm,
  Value<String?> lang,
  Value<String?> script,
  Value<String?> asrModel,
  Value<double?> confidence,
  required int createdAt,
  Value<int> rowid,
});
typedef $UtteranceUpdateCompanionBuilder = UtteranceCompanion Function({
  Value<String> id,
  Value<String> recordingId,
  Value<int> revision,
  Value<String?> supersededBy,
  Value<int> t0Ms,
  Value<int> t1Ms,
  Value<String?> speakerCluster,
  Value<String?> speakerId,
  Value<String> body,
  Value<String> bodyNorm,
  Value<String?> lang,
  Value<String?> script,
  Value<String?> asrModel,
  Value<double?> confidence,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $UtteranceReferences
    extends BaseReferences<_$LarpStore, Utterance, UtteranceData> {
  $UtteranceReferences(super.$_db, super.$_table, super.$_typedResult);

  static Recording _recordingIdTable(_$LarpStore db) =>
      db.recording.createAlias(
          $_aliasNameGenerator(db.utterance.recordingId, db.recording.id));

  $RecordingProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $RecordingTableManager($_db, $_db.recording)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<Embedding, List<EmbeddingData>>
      _embeddingRefsTable(_$LarpStore db) => MultiTypedResultKey.fromTable(
          db.embedding,
          aliasName:
              $_aliasNameGenerator(db.utterance.id, db.embedding.utteranceId));

  $EmbeddingProcessedTableManager get embeddingRefs {
    final manager = $EmbeddingTableManager($_db, $_db.embedding)
        .filter((f) => f.utteranceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_embeddingRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<EpisodeUtterance, List<EpisodeUtteranceData>>
      _episodeUtteranceRefsTable(_$LarpStore db) =>
          MultiTypedResultKey.fromTable(db.episodeUtterance,
              aliasName: $_aliasNameGenerator(
                  db.utterance.id, db.episodeUtterance.utteranceId));

  $EpisodeUtteranceProcessedTableManager get episodeUtteranceRefs {
    final manager = $EpisodeUtteranceTableManager($_db, $_db.episodeUtterance)
        .filter((f) => f.utteranceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_episodeUtteranceRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<ProposalEvidence, List<ProposalEvidenceData>>
      _proposalEvidenceRefsTable(_$LarpStore db) =>
          MultiTypedResultKey.fromTable(db.proposalEvidence,
              aliasName: $_aliasNameGenerator(
                  db.utterance.id, db.proposalEvidence.utteranceId));

  $ProposalEvidenceProcessedTableManager get proposalEvidenceRefs {
    final manager = $ProposalEvidenceTableManager($_db, $_db.proposalEvidence)
        .filter((f) => f.utteranceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_proposalEvidenceRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $UtteranceFilterComposer extends Composer<_$LarpStore, Utterance> {
  $UtteranceFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get supersededBy => $composableBuilder(
      column: $table.supersededBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get t0Ms => $composableBuilder(
      column: $table.t0Ms, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get t1Ms => $composableBuilder(
      column: $table.t1Ms, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get speakerCluster => $composableBuilder(
      column: $table.speakerCluster,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get speakerId => $composableBuilder(
      column: $table.speakerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyNorm => $composableBuilder(
      column: $table.bodyNorm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lang => $composableBuilder(
      column: $table.lang, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get script => $composableBuilder(
      column: $table.script, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get asrModel => $composableBuilder(
      column: $table.asrModel, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $RecordingFilterComposer get recordingId {
    final $RecordingFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingFilterComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> embeddingRefs(
      Expression<bool> Function($EmbeddingFilterComposer f) f) {
    final $EmbeddingFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.embedding,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EmbeddingFilterComposer(
              $db: $db,
              $table: $db.embedding,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> episodeUtteranceRefs(
      Expression<bool> Function($EpisodeUtteranceFilterComposer f) f) {
    final $EpisodeUtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episodeUtterance,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeUtteranceFilterComposer(
              $db: $db,
              $table: $db.episodeUtterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> proposalEvidenceRefs(
      Expression<bool> Function($ProposalEvidenceFilterComposer f) f) {
    final $ProposalEvidenceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposalEvidence,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalEvidenceFilterComposer(
              $db: $db,
              $table: $db.proposalEvidence,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $UtteranceOrderingComposer extends Composer<_$LarpStore, Utterance> {
  $UtteranceOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get supersededBy => $composableBuilder(
      column: $table.supersededBy,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get t0Ms => $composableBuilder(
      column: $table.t0Ms, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get t1Ms => $composableBuilder(
      column: $table.t1Ms, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get speakerCluster => $composableBuilder(
      column: $table.speakerCluster,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get speakerId => $composableBuilder(
      column: $table.speakerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyNorm => $composableBuilder(
      column: $table.bodyNorm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lang => $composableBuilder(
      column: $table.lang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get script => $composableBuilder(
      column: $table.script, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get asrModel => $composableBuilder(
      column: $table.asrModel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $RecordingOrderingComposer get recordingId {
    final $RecordingOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingOrderingComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $UtteranceAnnotationComposer extends Composer<_$LarpStore, Utterance> {
  $UtteranceAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get supersededBy => $composableBuilder(
      column: $table.supersededBy, builder: (column) => column);

  GeneratedColumn<int> get t0Ms =>
      $composableBuilder(column: $table.t0Ms, builder: (column) => column);

  GeneratedColumn<int> get t1Ms =>
      $composableBuilder(column: $table.t1Ms, builder: (column) => column);

  GeneratedColumn<String> get speakerCluster => $composableBuilder(
      column: $table.speakerCluster, builder: (column) => column);

  GeneratedColumn<String> get speakerId =>
      $composableBuilder(column: $table.speakerId, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get bodyNorm =>
      $composableBuilder(column: $table.bodyNorm, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get script =>
      $composableBuilder(column: $table.script, builder: (column) => column);

  GeneratedColumn<String> get asrModel =>
      $composableBuilder(column: $table.asrModel, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $RecordingAnnotationComposer get recordingId {
    final $RecordingAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingAnnotationComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> embeddingRefs<T extends Object>(
      Expression<T> Function($EmbeddingAnnotationComposer a) f) {
    final $EmbeddingAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.embedding,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EmbeddingAnnotationComposer(
              $db: $db,
              $table: $db.embedding,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> episodeUtteranceRefs<T extends Object>(
      Expression<T> Function($EpisodeUtteranceAnnotationComposer a) f) {
    final $EpisodeUtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episodeUtterance,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeUtteranceAnnotationComposer(
              $db: $db,
              $table: $db.episodeUtterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> proposalEvidenceRefs<T extends Object>(
      Expression<T> Function($ProposalEvidenceAnnotationComposer a) f) {
    final $ProposalEvidenceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposalEvidence,
        getReferencedColumn: (t) => t.utteranceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalEvidenceAnnotationComposer(
              $db: $db,
              $table: $db.proposalEvidence,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $UtteranceTableManager extends RootTableManager<
    _$LarpStore,
    Utterance,
    UtteranceData,
    $UtteranceFilterComposer,
    $UtteranceOrderingComposer,
    $UtteranceAnnotationComposer,
    $UtteranceCreateCompanionBuilder,
    $UtteranceUpdateCompanionBuilder,
    (UtteranceData, $UtteranceReferences),
    UtteranceData,
    PrefetchHooks Function(
        {bool recordingId,
        bool embeddingRefs,
        bool episodeUtteranceRefs,
        bool proposalEvidenceRefs})> {
  $UtteranceTableManager(_$LarpStore db, Utterance table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UtteranceFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UtteranceOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UtteranceAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String?> supersededBy = const Value.absent(),
            Value<int> t0Ms = const Value.absent(),
            Value<int> t1Ms = const Value.absent(),
            Value<String?> speakerCluster = const Value.absent(),
            Value<String?> speakerId = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<String> bodyNorm = const Value.absent(),
            Value<String?> lang = const Value.absent(),
            Value<String?> script = const Value.absent(),
            Value<String?> asrModel = const Value.absent(),
            Value<double?> confidence = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UtteranceCompanion(
            id: id,
            recordingId: recordingId,
            revision: revision,
            supersededBy: supersededBy,
            t0Ms: t0Ms,
            t1Ms: t1Ms,
            speakerCluster: speakerCluster,
            speakerId: speakerId,
            body: body,
            bodyNorm: bodyNorm,
            lang: lang,
            script: script,
            asrModel: asrModel,
            confidence: confidence,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            Value<int> revision = const Value.absent(),
            Value<String?> supersededBy = const Value.absent(),
            required int t0Ms,
            required int t1Ms,
            Value<String?> speakerCluster = const Value.absent(),
            Value<String?> speakerId = const Value.absent(),
            required String body,
            required String bodyNorm,
            Value<String?> lang = const Value.absent(),
            Value<String?> script = const Value.absent(),
            Value<String?> asrModel = const Value.absent(),
            Value<double?> confidence = const Value.absent(),
            required int createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              UtteranceCompanion.insert(
            id: id,
            recordingId: recordingId,
            revision: revision,
            supersededBy: supersededBy,
            t0Ms: t0Ms,
            t1Ms: t1Ms,
            speakerCluster: speakerCluster,
            speakerId: speakerId,
            body: body,
            bodyNorm: bodyNorm,
            lang: lang,
            script: script,
            asrModel: asrModel,
            confidence: confidence,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $UtteranceReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {recordingId = false,
              embeddingRefs = false,
              episodeUtteranceRefs = false,
              proposalEvidenceRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (embeddingRefs) db.embedding,
                if (episodeUtteranceRefs) db.episodeUtterance,
                if (proposalEvidenceRefs) db.proposalEvidence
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
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable: $UtteranceReferences._recordingIdTable(db),
                    referencedColumn:
                        $UtteranceReferences._recordingIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (embeddingRefs)
                    await $_getPrefetchedData<UtteranceData, Utterance,
                            EmbeddingData>(
                        currentTable: table,
                        referencedTable:
                            $UtteranceReferences._embeddingRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $UtteranceReferences(db, table, p0).embeddingRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.utteranceId == item.id),
                        typedResults: items),
                  if (episodeUtteranceRefs)
                    await $_getPrefetchedData<UtteranceData, Utterance,
                            EpisodeUtteranceData>(
                        currentTable: table,
                        referencedTable:
                            $UtteranceReferences._episodeUtteranceRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $UtteranceReferences(db, table, p0)
                                .episodeUtteranceRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.utteranceId == item.id),
                        typedResults: items),
                  if (proposalEvidenceRefs)
                    await $_getPrefetchedData<UtteranceData, Utterance,
                            ProposalEvidenceData>(
                        currentTable: table,
                        referencedTable:
                            $UtteranceReferences._proposalEvidenceRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $UtteranceReferences(db, table, p0)
                                .proposalEvidenceRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.utteranceId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $UtteranceProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Utterance,
    UtteranceData,
    $UtteranceFilterComposer,
    $UtteranceOrderingComposer,
    $UtteranceAnnotationComposer,
    $UtteranceCreateCompanionBuilder,
    $UtteranceUpdateCompanionBuilder,
    (UtteranceData, $UtteranceReferences),
    UtteranceData,
    PrefetchHooks Function(
        {bool recordingId,
        bool embeddingRefs,
        bool episodeUtteranceRefs,
        bool proposalEvidenceRefs})>;
typedef $UtteranceFtsCreateCompanionBuilder = UtteranceFtsCompanion Function({
  required String body,
  required String bodyNorm,
  Value<int> rowid,
});
typedef $UtteranceFtsUpdateCompanionBuilder = UtteranceFtsCompanion Function({
  Value<String> body,
  Value<String> bodyNorm,
  Value<int> rowid,
});

class $UtteranceFtsFilterComposer extends Composer<_$LarpStore, UtteranceFts> {
  $UtteranceFtsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyNorm => $composableBuilder(
      column: $table.bodyNorm, builder: (column) => ColumnFilters(column));
}

class $UtteranceFtsOrderingComposer
    extends Composer<_$LarpStore, UtteranceFts> {
  $UtteranceFtsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyNorm => $composableBuilder(
      column: $table.bodyNorm, builder: (column) => ColumnOrderings(column));
}

class $UtteranceFtsAnnotationComposer
    extends Composer<_$LarpStore, UtteranceFts> {
  $UtteranceFtsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get bodyNorm =>
      $composableBuilder(column: $table.bodyNorm, builder: (column) => column);
}

class $UtteranceFtsTableManager extends RootTableManager<
    _$LarpStore,
    UtteranceFts,
    UtteranceFt,
    $UtteranceFtsFilterComposer,
    $UtteranceFtsOrderingComposer,
    $UtteranceFtsAnnotationComposer,
    $UtteranceFtsCreateCompanionBuilder,
    $UtteranceFtsUpdateCompanionBuilder,
    (UtteranceFt, BaseReferences<_$LarpStore, UtteranceFts, UtteranceFt>),
    UtteranceFt,
    PrefetchHooks Function()> {
  $UtteranceFtsTableManager(_$LarpStore db, UtteranceFts table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UtteranceFtsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UtteranceFtsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UtteranceFtsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> body = const Value.absent(),
            Value<String> bodyNorm = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UtteranceFtsCompanion(
            body: body,
            bodyNorm: bodyNorm,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String body,
            required String bodyNorm,
            Value<int> rowid = const Value.absent(),
          }) =>
              UtteranceFtsCompanion.insert(
            body: body,
            bodyNorm: bodyNorm,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $UtteranceFtsProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    UtteranceFts,
    UtteranceFt,
    $UtteranceFtsFilterComposer,
    $UtteranceFtsOrderingComposer,
    $UtteranceFtsAnnotationComposer,
    $UtteranceFtsCreateCompanionBuilder,
    $UtteranceFtsUpdateCompanionBuilder,
    (UtteranceFt, BaseReferences<_$LarpStore, UtteranceFts, UtteranceFt>),
    UtteranceFt,
    PrefetchHooks Function()>;
typedef $EmbeddingCreateCompanionBuilder = EmbeddingCompanion Function({
  required String utteranceId,
  required String modelId,
  required int dim,
  required Uint8List vector,
  required int createdAt,
  Value<int> rowid,
});
typedef $EmbeddingUpdateCompanionBuilder = EmbeddingCompanion Function({
  Value<String> utteranceId,
  Value<String> modelId,
  Value<int> dim,
  Value<Uint8List> vector,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $EmbeddingReferences
    extends BaseReferences<_$LarpStore, Embedding, EmbeddingData> {
  $EmbeddingReferences(super.$_db, super.$_table, super.$_typedResult);

  static Utterance _utteranceIdTable(_$LarpStore db) =>
      db.utterance.createAlias(
          $_aliasNameGenerator(db.embedding.utteranceId, db.utterance.id));

  $UtteranceProcessedTableManager get utteranceId {
    final $_column = $_itemColumn<String>('utterance_id')!;

    final manager = $UtteranceTableManager($_db, $_db.utterance)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_utteranceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $EmbeddingFilterComposer extends Composer<_$LarpStore, Embedding> {
  $EmbeddingFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get modelId => $composableBuilder(
      column: $table.modelId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dim => $composableBuilder(
      column: $table.dim, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get vector => $composableBuilder(
      column: $table.vector, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $UtteranceFilterComposer get utteranceId {
    final $UtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceFilterComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EmbeddingOrderingComposer extends Composer<_$LarpStore, Embedding> {
  $EmbeddingOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get modelId => $composableBuilder(
      column: $table.modelId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dim => $composableBuilder(
      column: $table.dim, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get vector => $composableBuilder(
      column: $table.vector, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $UtteranceOrderingComposer get utteranceId {
    final $UtteranceOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceOrderingComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EmbeddingAnnotationComposer extends Composer<_$LarpStore, Embedding> {
  $EmbeddingAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<int> get dim =>
      $composableBuilder(column: $table.dim, builder: (column) => column);

  GeneratedColumn<Uint8List> get vector =>
      $composableBuilder(column: $table.vector, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $UtteranceAnnotationComposer get utteranceId {
    final $UtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceAnnotationComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EmbeddingTableManager extends RootTableManager<
    _$LarpStore,
    Embedding,
    EmbeddingData,
    $EmbeddingFilterComposer,
    $EmbeddingOrderingComposer,
    $EmbeddingAnnotationComposer,
    $EmbeddingCreateCompanionBuilder,
    $EmbeddingUpdateCompanionBuilder,
    (EmbeddingData, $EmbeddingReferences),
    EmbeddingData,
    PrefetchHooks Function({bool utteranceId})> {
  $EmbeddingTableManager(_$LarpStore db, Embedding table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EmbeddingFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EmbeddingOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EmbeddingAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> utteranceId = const Value.absent(),
            Value<String> modelId = const Value.absent(),
            Value<int> dim = const Value.absent(),
            Value<Uint8List> vector = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EmbeddingCompanion(
            utteranceId: utteranceId,
            modelId: modelId,
            dim: dim,
            vector: vector,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String utteranceId,
            required String modelId,
            required int dim,
            required Uint8List vector,
            required int createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              EmbeddingCompanion.insert(
            utteranceId: utteranceId,
            modelId: modelId,
            dim: dim,
            vector: vector,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $EmbeddingReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({utteranceId = false}) {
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
                if (utteranceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.utteranceId,
                    referencedTable: $EmbeddingReferences._utteranceIdTable(db),
                    referencedColumn:
                        $EmbeddingReferences._utteranceIdTable(db).id,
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

typedef $EmbeddingProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Embedding,
    EmbeddingData,
    $EmbeddingFilterComposer,
    $EmbeddingOrderingComposer,
    $EmbeddingAnnotationComposer,
    $EmbeddingCreateCompanionBuilder,
    $EmbeddingUpdateCompanionBuilder,
    (EmbeddingData, $EmbeddingReferences),
    EmbeddingData,
    PrefetchHooks Function({bool utteranceId})>;
typedef $EpisodeCreateCompanionBuilder = EpisodeCompanion Function({
  required String id,
  required String recordingId,
  required int startedAtUtc,
  required int endedAtUtc,
  required String detector,
  Value<int> revision,
  Value<double?> confidence,
  Value<int> rowid,
});
typedef $EpisodeUpdateCompanionBuilder = EpisodeCompanion Function({
  Value<String> id,
  Value<String> recordingId,
  Value<int> startedAtUtc,
  Value<int> endedAtUtc,
  Value<String> detector,
  Value<int> revision,
  Value<double?> confidence,
  Value<int> rowid,
});

final class $EpisodeReferences
    extends BaseReferences<_$LarpStore, Episode, EpisodeData> {
  $EpisodeReferences(super.$_db, super.$_table, super.$_typedResult);

  static Recording _recordingIdTable(_$LarpStore db) =>
      db.recording.createAlias(
          $_aliasNameGenerator(db.episode.recordingId, db.recording.id));

  $RecordingProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $RecordingTableManager($_db, $_db.recording)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<EpisodeUtterance, List<EpisodeUtteranceData>>
      _episodeUtteranceRefsTable(_$LarpStore db) =>
          MultiTypedResultKey.fromTable(db.episodeUtterance,
              aliasName: $_aliasNameGenerator(
                  db.episode.id, db.episodeUtterance.episodeId));

  $EpisodeUtteranceProcessedTableManager get episodeUtteranceRefs {
    final manager = $EpisodeUtteranceTableManager($_db, $_db.episodeUtterance)
        .filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_episodeUtteranceRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Poi, List<PoiData>> _poiRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.poi,
          aliasName: $_aliasNameGenerator(db.episode.id, db.poi.episodeId));

  $PoiProcessedTableManager get poiRefs {
    final manager = $PoiTableManager($_db, $_db.poi)
        .filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_poiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<ExtractionRun, List<ExtractionRunData>>
      _extractionRunRefsTable(_$LarpStore db) => MultiTypedResultKey.fromTable(
          db.extractionRun,
          aliasName:
              $_aliasNameGenerator(db.episode.id, db.extractionRun.episodeId));

  $ExtractionRunProcessedTableManager get extractionRunRefs {
    final manager = $ExtractionRunTableManager($_db, $_db.extractionRun)
        .filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_extractionRunRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Proposal, List<ProposalData>> _proposalRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.proposal,
          aliasName:
              $_aliasNameGenerator(db.episode.id, db.proposal.episodeId));

  $ProposalProcessedTableManager get proposalRefs {
    final manager = $ProposalTableManager($_db, $_db.proposal)
        .filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_proposalRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $EpisodeFilterComposer extends Composer<_$LarpStore, Episode> {
  $EpisodeFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detector => $composableBuilder(
      column: $table.detector, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnFilters(column));

  $RecordingFilterComposer get recordingId {
    final $RecordingFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingFilterComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> episodeUtteranceRefs(
      Expression<bool> Function($EpisodeUtteranceFilterComposer f) f) {
    final $EpisodeUtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episodeUtterance,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeUtteranceFilterComposer(
              $db: $db,
              $table: $db.episodeUtterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> poiRefs(Expression<bool> Function($PoiFilterComposer f) f) {
    final $PoiFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.poi,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PoiFilterComposer(
              $db: $db,
              $table: $db.poi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> extractionRunRefs(
      Expression<bool> Function($ExtractionRunFilterComposer f) f) {
    final $ExtractionRunFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.extractionRun,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExtractionRunFilterComposer(
              $db: $db,
              $table: $db.extractionRun,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> proposalRefs(
      Expression<bool> Function($ProposalFilterComposer f) f) {
    final $ProposalFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalFilterComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $EpisodeOrderingComposer extends Composer<_$LarpStore, Episode> {
  $EpisodeOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detector => $composableBuilder(
      column: $table.detector, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnOrderings(column));

  $RecordingOrderingComposer get recordingId {
    final $RecordingOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingOrderingComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EpisodeAnnotationComposer extends Composer<_$LarpStore, Episode> {
  $EpisodeAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => column);

  GeneratedColumn<String> get detector =>
      $composableBuilder(column: $table.detector, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => column);

  $RecordingAnnotationComposer get recordingId {
    final $RecordingAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingAnnotationComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> episodeUtteranceRefs<T extends Object>(
      Expression<T> Function($EpisodeUtteranceAnnotationComposer a) f) {
    final $EpisodeUtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.episodeUtterance,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeUtteranceAnnotationComposer(
              $db: $db,
              $table: $db.episodeUtterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> poiRefs<T extends Object>(
      Expression<T> Function($PoiAnnotationComposer a) f) {
    final $PoiAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.poi,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PoiAnnotationComposer(
              $db: $db,
              $table: $db.poi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> extractionRunRefs<T extends Object>(
      Expression<T> Function($ExtractionRunAnnotationComposer a) f) {
    final $ExtractionRunAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.extractionRun,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExtractionRunAnnotationComposer(
              $db: $db,
              $table: $db.extractionRun,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> proposalRefs<T extends Object>(
      Expression<T> Function($ProposalAnnotationComposer a) f) {
    final $ProposalAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.episodeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalAnnotationComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $EpisodeTableManager extends RootTableManager<
    _$LarpStore,
    Episode,
    EpisodeData,
    $EpisodeFilterComposer,
    $EpisodeOrderingComposer,
    $EpisodeAnnotationComposer,
    $EpisodeCreateCompanionBuilder,
    $EpisodeUpdateCompanionBuilder,
    (EpisodeData, $EpisodeReferences),
    EpisodeData,
    PrefetchHooks Function(
        {bool recordingId,
        bool episodeUtteranceRefs,
        bool poiRefs,
        bool extractionRunRefs,
        bool proposalRefs})> {
  $EpisodeTableManager(_$LarpStore db, Episode table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EpisodeFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EpisodeOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EpisodeAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<int> startedAtUtc = const Value.absent(),
            Value<int> endedAtUtc = const Value.absent(),
            Value<String> detector = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<double?> confidence = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EpisodeCompanion(
            id: id,
            recordingId: recordingId,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            detector: detector,
            revision: revision,
            confidence: confidence,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            required int startedAtUtc,
            required int endedAtUtc,
            required String detector,
            Value<int> revision = const Value.absent(),
            Value<double?> confidence = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EpisodeCompanion.insert(
            id: id,
            recordingId: recordingId,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            detector: detector,
            revision: revision,
            confidence: confidence,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map(
                  (e) => (e.readTable(table), $EpisodeReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {recordingId = false,
              episodeUtteranceRefs = false,
              poiRefs = false,
              extractionRunRefs = false,
              proposalRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (episodeUtteranceRefs) db.episodeUtterance,
                if (poiRefs) db.poi,
                if (extractionRunRefs) db.extractionRun,
                if (proposalRefs) db.proposal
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
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable: $EpisodeReferences._recordingIdTable(db),
                    referencedColumn:
                        $EpisodeReferences._recordingIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (episodeUtteranceRefs)
                    await $_getPrefetchedData<EpisodeData, Episode,
                            EpisodeUtteranceData>(
                        currentTable: table,
                        referencedTable:
                            $EpisodeReferences._episodeUtteranceRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $EpisodeReferences(db, table, p0)
                                .episodeUtteranceRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.episodeId == item.id),
                        typedResults: items),
                  if (poiRefs)
                    await $_getPrefetchedData<EpisodeData, Episode, PoiData>(
                        currentTable: table,
                        referencedTable: $EpisodeReferences._poiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $EpisodeReferences(db, table, p0).poiRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.episodeId == item.id),
                        typedResults: items),
                  if (extractionRunRefs)
                    await $_getPrefetchedData<EpisodeData, Episode,
                            ExtractionRunData>(
                        currentTable: table,
                        referencedTable:
                            $EpisodeReferences._extractionRunRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $EpisodeReferences(db, table, p0).extractionRunRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.episodeId == item.id),
                        typedResults: items),
                  if (proposalRefs)
                    await $_getPrefetchedData<EpisodeData, Episode,
                            ProposalData>(
                        currentTable: table,
                        referencedTable:
                            $EpisodeReferences._proposalRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $EpisodeReferences(db, table, p0).proposalRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.episodeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $EpisodeProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Episode,
    EpisodeData,
    $EpisodeFilterComposer,
    $EpisodeOrderingComposer,
    $EpisodeAnnotationComposer,
    $EpisodeCreateCompanionBuilder,
    $EpisodeUpdateCompanionBuilder,
    (EpisodeData, $EpisodeReferences),
    EpisodeData,
    PrefetchHooks Function(
        {bool recordingId,
        bool episodeUtteranceRefs,
        bool poiRefs,
        bool extractionRunRefs,
        bool proposalRefs})>;
typedef $EpisodeUtteranceCreateCompanionBuilder = EpisodeUtteranceCompanion
    Function({
  required String episodeId,
  required String utteranceId,
  Value<int> rowid,
});
typedef $EpisodeUtteranceUpdateCompanionBuilder = EpisodeUtteranceCompanion
    Function({
  Value<String> episodeId,
  Value<String> utteranceId,
  Value<int> rowid,
});

final class $EpisodeUtteranceReferences extends BaseReferences<_$LarpStore,
    EpisodeUtterance, EpisodeUtteranceData> {
  $EpisodeUtteranceReferences(super.$_db, super.$_table, super.$_typedResult);

  static Episode _episodeIdTable(_$LarpStore db) => db.episode.createAlias(
      $_aliasNameGenerator(db.episodeUtterance.episodeId, db.episode.id));

  $EpisodeProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $EpisodeTableManager($_db, $_db.episode)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Utterance _utteranceIdTable(_$LarpStore db) =>
      db.utterance.createAlias($_aliasNameGenerator(
          db.episodeUtterance.utteranceId, db.utterance.id));

  $UtteranceProcessedTableManager get utteranceId {
    final $_column = $_itemColumn<String>('utterance_id')!;

    final manager = $UtteranceTableManager($_db, $_db.utterance)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_utteranceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $EpisodeUtteranceFilterComposer
    extends Composer<_$LarpStore, EpisodeUtterance> {
  $EpisodeUtteranceFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $EpisodeFilterComposer get episodeId {
    final $EpisodeFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeFilterComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceFilterComposer get utteranceId {
    final $UtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceFilterComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EpisodeUtteranceOrderingComposer
    extends Composer<_$LarpStore, EpisodeUtterance> {
  $EpisodeUtteranceOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $EpisodeOrderingComposer get episodeId {
    final $EpisodeOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeOrderingComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceOrderingComposer get utteranceId {
    final $UtteranceOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceOrderingComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EpisodeUtteranceAnnotationComposer
    extends Composer<_$LarpStore, EpisodeUtterance> {
  $EpisodeUtteranceAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $EpisodeAnnotationComposer get episodeId {
    final $EpisodeAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeAnnotationComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceAnnotationComposer get utteranceId {
    final $UtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceAnnotationComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EpisodeUtteranceTableManager extends RootTableManager<
    _$LarpStore,
    EpisodeUtterance,
    EpisodeUtteranceData,
    $EpisodeUtteranceFilterComposer,
    $EpisodeUtteranceOrderingComposer,
    $EpisodeUtteranceAnnotationComposer,
    $EpisodeUtteranceCreateCompanionBuilder,
    $EpisodeUtteranceUpdateCompanionBuilder,
    (EpisodeUtteranceData, $EpisodeUtteranceReferences),
    EpisodeUtteranceData,
    PrefetchHooks Function({bool episodeId, bool utteranceId})> {
  $EpisodeUtteranceTableManager(_$LarpStore db, EpisodeUtterance table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EpisodeUtteranceFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EpisodeUtteranceOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EpisodeUtteranceAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> episodeId = const Value.absent(),
            Value<String> utteranceId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EpisodeUtteranceCompanion(
            episodeId: episodeId,
            utteranceId: utteranceId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String episodeId,
            required String utteranceId,
            Value<int> rowid = const Value.absent(),
          }) =>
              EpisodeUtteranceCompanion.insert(
            episodeId: episodeId,
            utteranceId: utteranceId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $EpisodeUtteranceReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({episodeId = false, utteranceId = false}) {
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
                if (episodeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.episodeId,
                    referencedTable:
                        $EpisodeUtteranceReferences._episodeIdTable(db),
                    referencedColumn:
                        $EpisodeUtteranceReferences._episodeIdTable(db).id,
                  ) as T;
                }
                if (utteranceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.utteranceId,
                    referencedTable:
                        $EpisodeUtteranceReferences._utteranceIdTable(db),
                    referencedColumn:
                        $EpisodeUtteranceReferences._utteranceIdTable(db).id,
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

typedef $EpisodeUtteranceProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    EpisodeUtterance,
    EpisodeUtteranceData,
    $EpisodeUtteranceFilterComposer,
    $EpisodeUtteranceOrderingComposer,
    $EpisodeUtteranceAnnotationComposer,
    $EpisodeUtteranceCreateCompanionBuilder,
    $EpisodeUtteranceUpdateCompanionBuilder,
    (EpisodeUtteranceData, $EpisodeUtteranceReferences),
    EpisodeUtteranceData,
    PrefetchHooks Function({bool episodeId, bool utteranceId})>;
typedef $PoiCreateCompanionBuilder = PoiCompanion Function({
  required String id,
  required String recordingId,
  Value<String?> episodeId,
  required int atUtc,
  required String kind,
  required String detector,
  Value<String?> payload,
  Value<int> revision,
  Value<int> rowid,
});
typedef $PoiUpdateCompanionBuilder = PoiCompanion Function({
  Value<String> id,
  Value<String> recordingId,
  Value<String?> episodeId,
  Value<int> atUtc,
  Value<String> kind,
  Value<String> detector,
  Value<String?> payload,
  Value<int> revision,
  Value<int> rowid,
});

final class $PoiReferences extends BaseReferences<_$LarpStore, Poi, PoiData> {
  $PoiReferences(super.$_db, super.$_table, super.$_typedResult);

  static Recording _recordingIdTable(_$LarpStore db) => db.recording
      .createAlias($_aliasNameGenerator(db.poi.recordingId, db.recording.id));

  $RecordingProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $RecordingTableManager($_db, $_db.recording)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Episode _episodeIdTable(_$LarpStore db) => db.episode
      .createAlias($_aliasNameGenerator(db.poi.episodeId, db.episode.id));

  $EpisodeProcessedTableManager? get episodeId {
    final $_column = $_itemColumn<String>('episode_id');
    if ($_column == null) return null;
    final manager = $EpisodeTableManager($_db, $_db.episode)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $PoiFilterComposer extends Composer<_$LarpStore, Poi> {
  $PoiFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get atUtc => $composableBuilder(
      column: $table.atUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detector => $composableBuilder(
      column: $table.detector, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  $RecordingFilterComposer get recordingId {
    final $RecordingFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingFilterComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeFilterComposer get episodeId {
    final $EpisodeFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeFilterComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PoiOrderingComposer extends Composer<_$LarpStore, Poi> {
  $PoiOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get atUtc => $composableBuilder(
      column: $table.atUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detector => $composableBuilder(
      column: $table.detector, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  $RecordingOrderingComposer get recordingId {
    final $RecordingOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingOrderingComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeOrderingComposer get episodeId {
    final $EpisodeOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeOrderingComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PoiAnnotationComposer extends Composer<_$LarpStore, Poi> {
  $PoiAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get atUtc =>
      $composableBuilder(column: $table.atUtc, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get detector =>
      $composableBuilder(column: $table.detector, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  $RecordingAnnotationComposer get recordingId {
    final $RecordingAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recording,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $RecordingAnnotationComposer(
              $db: $db,
              $table: $db.recording,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeAnnotationComposer get episodeId {
    final $EpisodeAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeAnnotationComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PoiTableManager extends RootTableManager<
    _$LarpStore,
    Poi,
    PoiData,
    $PoiFilterComposer,
    $PoiOrderingComposer,
    $PoiAnnotationComposer,
    $PoiCreateCompanionBuilder,
    $PoiUpdateCompanionBuilder,
    (PoiData, $PoiReferences),
    PoiData,
    PrefetchHooks Function({bool recordingId, bool episodeId})> {
  $PoiTableManager(_$LarpStore db, Poi table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PoiFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PoiOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PoiAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<String?> episodeId = const Value.absent(),
            Value<int> atUtc = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> detector = const Value.absent(),
            Value<String?> payload = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PoiCompanion(
            id: id,
            recordingId: recordingId,
            episodeId: episodeId,
            atUtc: atUtc,
            kind: kind,
            detector: detector,
            payload: payload,
            revision: revision,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            Value<String?> episodeId = const Value.absent(),
            required int atUtc,
            required String kind,
            required String detector,
            Value<String?> payload = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PoiCompanion.insert(
            id: id,
            recordingId: recordingId,
            episodeId: episodeId,
            atUtc: atUtc,
            kind: kind,
            detector: detector,
            payload: payload,
            revision: revision,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), $PoiReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({recordingId = false, episodeId = false}) {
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
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable: $PoiReferences._recordingIdTable(db),
                    referencedColumn: $PoiReferences._recordingIdTable(db).id,
                  ) as T;
                }
                if (episodeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.episodeId,
                    referencedTable: $PoiReferences._episodeIdTable(db),
                    referencedColumn: $PoiReferences._episodeIdTable(db).id,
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

typedef $PoiProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Poi,
    PoiData,
    $PoiFilterComposer,
    $PoiOrderingComposer,
    $PoiAnnotationComposer,
    $PoiCreateCompanionBuilder,
    $PoiUpdateCompanionBuilder,
    (PoiData, $PoiReferences),
    PoiData,
    PrefetchHooks Function({bool recordingId, bool episodeId})>;
typedef $ExtractionRunCreateCompanionBuilder = ExtractionRunCompanion Function({
  required String id,
  required String episodeId,
  required String inputSha256,
  required int schemaVersion,
  Value<String?> modelId,
  required String status,
  Value<int> attempts,
  Value<String?> reason,
  required int createdAt,
  Value<int?> startedAt,
  Value<int?> finishedAt,
  Value<int> rowid,
});
typedef $ExtractionRunUpdateCompanionBuilder = ExtractionRunCompanion Function({
  Value<String> id,
  Value<String> episodeId,
  Value<String> inputSha256,
  Value<int> schemaVersion,
  Value<String?> modelId,
  Value<String> status,
  Value<int> attempts,
  Value<String?> reason,
  Value<int> createdAt,
  Value<int?> startedAt,
  Value<int?> finishedAt,
  Value<int> rowid,
});

final class $ExtractionRunReferences
    extends BaseReferences<_$LarpStore, ExtractionRun, ExtractionRunData> {
  $ExtractionRunReferences(super.$_db, super.$_table, super.$_typedResult);

  static Episode _episodeIdTable(_$LarpStore db) => db.episode.createAlias(
      $_aliasNameGenerator(db.extractionRun.episodeId, db.episode.id));

  $EpisodeProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $EpisodeTableManager($_db, $_db.episode)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<Proposal, List<ProposalData>> _proposalRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.proposal,
          aliasName:
              $_aliasNameGenerator(db.extractionRun.id, db.proposal.runId));

  $ProposalProcessedTableManager get proposalRefs {
    final manager = $ProposalTableManager($_db, $_db.proposal)
        .filter((f) => f.runId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_proposalRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $ExtractionRunFilterComposer
    extends Composer<_$LarpStore, ExtractionRun> {
  $ExtractionRunFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get inputSha256 => $composableBuilder(
      column: $table.inputSha256, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get schemaVersion => $composableBuilder(
      column: $table.schemaVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelId => $composableBuilder(
      column: $table.modelId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnFilters(column));

  $EpisodeFilterComposer get episodeId {
    final $EpisodeFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeFilterComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> proposalRefs(
      Expression<bool> Function($ProposalFilterComposer f) f) {
    final $ProposalFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.runId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalFilterComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ExtractionRunOrderingComposer
    extends Composer<_$LarpStore, ExtractionRun> {
  $ExtractionRunOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get inputSha256 => $composableBuilder(
      column: $table.inputSha256, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
      column: $table.schemaVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelId => $composableBuilder(
      column: $table.modelId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnOrderings(column));

  $EpisodeOrderingComposer get episodeId {
    final $EpisodeOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeOrderingComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ExtractionRunAnnotationComposer
    extends Composer<_$LarpStore, ExtractionRun> {
  $ExtractionRunAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get inputSha256 => $composableBuilder(
      column: $table.inputSha256, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
      column: $table.schemaVersion, builder: (column) => column);

  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => column);

  $EpisodeAnnotationComposer get episodeId {
    final $EpisodeAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeAnnotationComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> proposalRefs<T extends Object>(
      Expression<T> Function($ProposalAnnotationComposer a) f) {
    final $ProposalAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.runId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalAnnotationComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ExtractionRunTableManager extends RootTableManager<
    _$LarpStore,
    ExtractionRun,
    ExtractionRunData,
    $ExtractionRunFilterComposer,
    $ExtractionRunOrderingComposer,
    $ExtractionRunAnnotationComposer,
    $ExtractionRunCreateCompanionBuilder,
    $ExtractionRunUpdateCompanionBuilder,
    (ExtractionRunData, $ExtractionRunReferences),
    ExtractionRunData,
    PrefetchHooks Function({bool episodeId, bool proposalRefs})> {
  $ExtractionRunTableManager(_$LarpStore db, ExtractionRun table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExtractionRunFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExtractionRunOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExtractionRunAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> episodeId = const Value.absent(),
            Value<String> inputSha256 = const Value.absent(),
            Value<int> schemaVersion = const Value.absent(),
            Value<String?> modelId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int?> startedAt = const Value.absent(),
            Value<int?> finishedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExtractionRunCompanion(
            id: id,
            episodeId: episodeId,
            inputSha256: inputSha256,
            schemaVersion: schemaVersion,
            modelId: modelId,
            status: status,
            attempts: attempts,
            reason: reason,
            createdAt: createdAt,
            startedAt: startedAt,
            finishedAt: finishedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String episodeId,
            required String inputSha256,
            required int schemaVersion,
            Value<String?> modelId = const Value.absent(),
            required String status,
            Value<int> attempts = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            required int createdAt,
            Value<int?> startedAt = const Value.absent(),
            Value<int?> finishedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExtractionRunCompanion.insert(
            id: id,
            episodeId: episodeId,
            inputSha256: inputSha256,
            schemaVersion: schemaVersion,
            modelId: modelId,
            status: status,
            attempts: attempts,
            reason: reason,
            createdAt: createdAt,
            startedAt: startedAt,
            finishedAt: finishedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $ExtractionRunReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({episodeId = false, proposalRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (proposalRefs) db.proposal],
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
                if (episodeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.episodeId,
                    referencedTable:
                        $ExtractionRunReferences._episodeIdTable(db),
                    referencedColumn:
                        $ExtractionRunReferences._episodeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proposalRefs)
                    await $_getPrefetchedData<ExtractionRunData, ExtractionRun,
                            ProposalData>(
                        currentTable: table,
                        referencedTable:
                            $ExtractionRunReferences._proposalRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $ExtractionRunReferences(db, table, p0)
                                .proposalRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.runId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $ExtractionRunProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    ExtractionRun,
    ExtractionRunData,
    $ExtractionRunFilterComposer,
    $ExtractionRunOrderingComposer,
    $ExtractionRunAnnotationComposer,
    $ExtractionRunCreateCompanionBuilder,
    $ExtractionRunUpdateCompanionBuilder,
    (ExtractionRunData, $ExtractionRunReferences),
    ExtractionRunData,
    PrefetchHooks Function({bool episodeId, bool proposalRefs})>;
typedef $ProposalCreateCompanionBuilder = ProposalCompanion Function({
  required String id,
  required String runId,
  required String episodeId,
  required String kind,
  required String payload,
  Value<String?> editedPayload,
  required String dedupeKey,
  Value<String> status,
  required int createdAt,
  Value<int?> decidedAt,
  Value<int?> reviewedRevision,
  Value<int?> approvedAtUtc,
  Value<String?> approvedZone,
  Value<int> rowid,
});
typedef $ProposalUpdateCompanionBuilder = ProposalCompanion Function({
  Value<String> id,
  Value<String> runId,
  Value<String> episodeId,
  Value<String> kind,
  Value<String> payload,
  Value<String?> editedPayload,
  Value<String> dedupeKey,
  Value<String> status,
  Value<int> createdAt,
  Value<int?> decidedAt,
  Value<int?> reviewedRevision,
  Value<int?> approvedAtUtc,
  Value<String?> approvedZone,
  Value<int> rowid,
});

final class $ProposalReferences
    extends BaseReferences<_$LarpStore, Proposal, ProposalData> {
  $ProposalReferences(super.$_db, super.$_table, super.$_typedResult);

  static ExtractionRun _runIdTable(_$LarpStore db) =>
      db.extractionRun.createAlias(
          $_aliasNameGenerator(db.proposal.runId, db.extractionRun.id));

  $ExtractionRunProcessedTableManager get runId {
    final $_column = $_itemColumn<String>('run_id')!;

    final manager = $ExtractionRunTableManager($_db, $_db.extractionRun)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_runIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Episode _episodeIdTable(_$LarpStore db) => db.episode
      .createAlias($_aliasNameGenerator(db.proposal.episodeId, db.episode.id));

  $EpisodeProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $EpisodeTableManager($_db, $_db.episode)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<ProposalEvidence, List<ProposalEvidenceData>>
      _proposalEvidenceRefsTable(_$LarpStore db) =>
          MultiTypedResultKey.fromTable(db.proposalEvidence,
              aliasName: $_aliasNameGenerator(
                  db.proposal.id, db.proposalEvidence.proposalId));

  $ProposalEvidenceProcessedTableManager get proposalEvidenceRefs {
    final manager = $ProposalEvidenceTableManager($_db, $_db.proposalEvidence)
        .filter((f) => f.proposalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_proposalEvidenceRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Effect, List<EffectData>> _effectRefsTable(
          _$LarpStore db) =>
      MultiTypedResultKey.fromTable(db.effect,
          aliasName:
              $_aliasNameGenerator(db.proposal.id, db.effect.proposalId));

  $EffectProcessedTableManager get effectRefs {
    final manager = $EffectTableManager($_db, $_db.effect)
        .filter((f) => f.proposalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_effectRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $ProposalFilterComposer extends Composer<_$LarpStore, Proposal> {
  $ProposalFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get editedPayload => $composableBuilder(
      column: $table.editedPayload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dedupeKey => $composableBuilder(
      column: $table.dedupeKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get decidedAt => $composableBuilder(
      column: $table.decidedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewedRevision => $composableBuilder(
      column: $table.reviewedRevision,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get approvedAtUtc => $composableBuilder(
      column: $table.approvedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get approvedZone => $composableBuilder(
      column: $table.approvedZone, builder: (column) => ColumnFilters(column));

  $ExtractionRunFilterComposer get runId {
    final $ExtractionRunFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runId,
        referencedTable: $db.extractionRun,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExtractionRunFilterComposer(
              $db: $db,
              $table: $db.extractionRun,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeFilterComposer get episodeId {
    final $EpisodeFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeFilterComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> proposalEvidenceRefs(
      Expression<bool> Function($ProposalEvidenceFilterComposer f) f) {
    final $ProposalEvidenceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposalEvidence,
        getReferencedColumn: (t) => t.proposalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalEvidenceFilterComposer(
              $db: $db,
              $table: $db.proposalEvidence,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> effectRefs(
      Expression<bool> Function($EffectFilterComposer f) f) {
    final $EffectFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.effect,
        getReferencedColumn: (t) => t.proposalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EffectFilterComposer(
              $db: $db,
              $table: $db.effect,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ProposalOrderingComposer extends Composer<_$LarpStore, Proposal> {
  $ProposalOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get editedPayload => $composableBuilder(
      column: $table.editedPayload,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dedupeKey => $composableBuilder(
      column: $table.dedupeKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get decidedAt => $composableBuilder(
      column: $table.decidedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewedRevision => $composableBuilder(
      column: $table.reviewedRevision,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get approvedAtUtc => $composableBuilder(
      column: $table.approvedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get approvedZone => $composableBuilder(
      column: $table.approvedZone,
      builder: (column) => ColumnOrderings(column));

  $ExtractionRunOrderingComposer get runId {
    final $ExtractionRunOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runId,
        referencedTable: $db.extractionRun,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExtractionRunOrderingComposer(
              $db: $db,
              $table: $db.extractionRun,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeOrderingComposer get episodeId {
    final $EpisodeOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeOrderingComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ProposalAnnotationComposer extends Composer<_$LarpStore, Proposal> {
  $ProposalAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get editedPayload => $composableBuilder(
      column: $table.editedPayload, builder: (column) => column);

  GeneratedColumn<String> get dedupeKey =>
      $composableBuilder(column: $table.dedupeKey, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get decidedAt =>
      $composableBuilder(column: $table.decidedAt, builder: (column) => column);

  GeneratedColumn<int> get reviewedRevision => $composableBuilder(
      column: $table.reviewedRevision, builder: (column) => column);

  GeneratedColumn<int> get approvedAtUtc => $composableBuilder(
      column: $table.approvedAtUtc, builder: (column) => column);

  GeneratedColumn<String> get approvedZone => $composableBuilder(
      column: $table.approvedZone, builder: (column) => column);

  $ExtractionRunAnnotationComposer get runId {
    final $ExtractionRunAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runId,
        referencedTable: $db.extractionRun,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExtractionRunAnnotationComposer(
              $db: $db,
              $table: $db.extractionRun,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $EpisodeAnnotationComposer get episodeId {
    final $EpisodeAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.episodeId,
        referencedTable: $db.episode,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EpisodeAnnotationComposer(
              $db: $db,
              $table: $db.episode,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> proposalEvidenceRefs<T extends Object>(
      Expression<T> Function($ProposalEvidenceAnnotationComposer a) f) {
    final $ProposalEvidenceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.proposalEvidence,
        getReferencedColumn: (t) => t.proposalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalEvidenceAnnotationComposer(
              $db: $db,
              $table: $db.proposalEvidence,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> effectRefs<T extends Object>(
      Expression<T> Function($EffectAnnotationComposer a) f) {
    final $EffectAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.effect,
        getReferencedColumn: (t) => t.proposalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $EffectAnnotationComposer(
              $db: $db,
              $table: $db.effect,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ProposalTableManager extends RootTableManager<
    _$LarpStore,
    Proposal,
    ProposalData,
    $ProposalFilterComposer,
    $ProposalOrderingComposer,
    $ProposalAnnotationComposer,
    $ProposalCreateCompanionBuilder,
    $ProposalUpdateCompanionBuilder,
    (ProposalData, $ProposalReferences),
    ProposalData,
    PrefetchHooks Function(
        {bool runId,
        bool episodeId,
        bool proposalEvidenceRefs,
        bool effectRefs})> {
  $ProposalTableManager(_$LarpStore db, Proposal table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ProposalFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ProposalOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ProposalAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> runId = const Value.absent(),
            Value<String> episodeId = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<String?> editedPayload = const Value.absent(),
            Value<String> dedupeKey = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int?> decidedAt = const Value.absent(),
            Value<int?> reviewedRevision = const Value.absent(),
            Value<int?> approvedAtUtc = const Value.absent(),
            Value<String?> approvedZone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProposalCompanion(
            id: id,
            runId: runId,
            episodeId: episodeId,
            kind: kind,
            payload: payload,
            editedPayload: editedPayload,
            dedupeKey: dedupeKey,
            status: status,
            createdAt: createdAt,
            decidedAt: decidedAt,
            reviewedRevision: reviewedRevision,
            approvedAtUtc: approvedAtUtc,
            approvedZone: approvedZone,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String runId,
            required String episodeId,
            required String kind,
            required String payload,
            Value<String?> editedPayload = const Value.absent(),
            required String dedupeKey,
            Value<String> status = const Value.absent(),
            required int createdAt,
            Value<int?> decidedAt = const Value.absent(),
            Value<int?> reviewedRevision = const Value.absent(),
            Value<int?> approvedAtUtc = const Value.absent(),
            Value<String?> approvedZone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProposalCompanion.insert(
            id: id,
            runId: runId,
            episodeId: episodeId,
            kind: kind,
            payload: payload,
            editedPayload: editedPayload,
            dedupeKey: dedupeKey,
            status: status,
            createdAt: createdAt,
            decidedAt: decidedAt,
            reviewedRevision: reviewedRevision,
            approvedAtUtc: approvedAtUtc,
            approvedZone: approvedZone,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $ProposalReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {runId = false,
              episodeId = false,
              proposalEvidenceRefs = false,
              effectRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (proposalEvidenceRefs) db.proposalEvidence,
                if (effectRefs) db.effect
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
                if (runId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.runId,
                    referencedTable: $ProposalReferences._runIdTable(db),
                    referencedColumn: $ProposalReferences._runIdTable(db).id,
                  ) as T;
                }
                if (episodeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.episodeId,
                    referencedTable: $ProposalReferences._episodeIdTable(db),
                    referencedColumn:
                        $ProposalReferences._episodeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proposalEvidenceRefs)
                    await $_getPrefetchedData<ProposalData, Proposal,
                            ProposalEvidenceData>(
                        currentTable: table,
                        referencedTable:
                            $ProposalReferences._proposalEvidenceRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $ProposalReferences(db, table, p0)
                                .proposalEvidenceRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.proposalId == item.id),
                        typedResults: items),
                  if (effectRefs)
                    await $_getPrefetchedData<ProposalData, Proposal,
                            EffectData>(
                        currentTable: table,
                        referencedTable:
                            $ProposalReferences._effectRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $ProposalReferences(db, table, p0).effectRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.proposalId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $ProposalProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Proposal,
    ProposalData,
    $ProposalFilterComposer,
    $ProposalOrderingComposer,
    $ProposalAnnotationComposer,
    $ProposalCreateCompanionBuilder,
    $ProposalUpdateCompanionBuilder,
    (ProposalData, $ProposalReferences),
    ProposalData,
    PrefetchHooks Function(
        {bool runId,
        bool episodeId,
        bool proposalEvidenceRefs,
        bool effectRefs})>;
typedef $ProposalEvidenceCreateCompanionBuilder = ProposalEvidenceCompanion
    Function({
  required String proposalId,
  required String utteranceId,
  required int revision,
  Value<int> rowid,
});
typedef $ProposalEvidenceUpdateCompanionBuilder = ProposalEvidenceCompanion
    Function({
  Value<String> proposalId,
  Value<String> utteranceId,
  Value<int> revision,
  Value<int> rowid,
});

final class $ProposalEvidenceReferences extends BaseReferences<_$LarpStore,
    ProposalEvidence, ProposalEvidenceData> {
  $ProposalEvidenceReferences(super.$_db, super.$_table, super.$_typedResult);

  static Proposal _proposalIdTable(_$LarpStore db) => db.proposal.createAlias(
      $_aliasNameGenerator(db.proposalEvidence.proposalId, db.proposal.id));

  $ProposalProcessedTableManager get proposalId {
    final $_column = $_itemColumn<String>('proposal_id')!;

    final manager = $ProposalTableManager($_db, $_db.proposal)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_proposalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Utterance _utteranceIdTable(_$LarpStore db) =>
      db.utterance.createAlias($_aliasNameGenerator(
          db.proposalEvidence.utteranceId, db.utterance.id));

  $UtteranceProcessedTableManager get utteranceId {
    final $_column = $_itemColumn<String>('utterance_id')!;

    final manager = $UtteranceTableManager($_db, $_db.utterance)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_utteranceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $ProposalEvidenceFilterComposer
    extends Composer<_$LarpStore, ProposalEvidence> {
  $ProposalEvidenceFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  $ProposalFilterComposer get proposalId {
    final $ProposalFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalFilterComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceFilterComposer get utteranceId {
    final $UtteranceFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceFilterComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ProposalEvidenceOrderingComposer
    extends Composer<_$LarpStore, ProposalEvidence> {
  $ProposalEvidenceOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  $ProposalOrderingComposer get proposalId {
    final $ProposalOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalOrderingComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceOrderingComposer get utteranceId {
    final $UtteranceOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceOrderingComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ProposalEvidenceAnnotationComposer
    extends Composer<_$LarpStore, ProposalEvidence> {
  $ProposalEvidenceAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  $ProposalAnnotationComposer get proposalId {
    final $ProposalAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalAnnotationComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UtteranceAnnotationComposer get utteranceId {
    final $UtteranceAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utteranceId,
        referencedTable: $db.utterance,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UtteranceAnnotationComposer(
              $db: $db,
              $table: $db.utterance,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ProposalEvidenceTableManager extends RootTableManager<
    _$LarpStore,
    ProposalEvidence,
    ProposalEvidenceData,
    $ProposalEvidenceFilterComposer,
    $ProposalEvidenceOrderingComposer,
    $ProposalEvidenceAnnotationComposer,
    $ProposalEvidenceCreateCompanionBuilder,
    $ProposalEvidenceUpdateCompanionBuilder,
    (ProposalEvidenceData, $ProposalEvidenceReferences),
    ProposalEvidenceData,
    PrefetchHooks Function({bool proposalId, bool utteranceId})> {
  $ProposalEvidenceTableManager(_$LarpStore db, ProposalEvidence table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ProposalEvidenceFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ProposalEvidenceOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ProposalEvidenceAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> proposalId = const Value.absent(),
            Value<String> utteranceId = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProposalEvidenceCompanion(
            proposalId: proposalId,
            utteranceId: utteranceId,
            revision: revision,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String proposalId,
            required String utteranceId,
            required int revision,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProposalEvidenceCompanion.insert(
            proposalId: proposalId,
            utteranceId: utteranceId,
            revision: revision,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $ProposalEvidenceReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({proposalId = false, utteranceId = false}) {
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
                if (proposalId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.proposalId,
                    referencedTable:
                        $ProposalEvidenceReferences._proposalIdTable(db),
                    referencedColumn:
                        $ProposalEvidenceReferences._proposalIdTable(db).id,
                  ) as T;
                }
                if (utteranceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.utteranceId,
                    referencedTable:
                        $ProposalEvidenceReferences._utteranceIdTable(db),
                    referencedColumn:
                        $ProposalEvidenceReferences._utteranceIdTable(db).id,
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

typedef $ProposalEvidenceProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    ProposalEvidence,
    ProposalEvidenceData,
    $ProposalEvidenceFilterComposer,
    $ProposalEvidenceOrderingComposer,
    $ProposalEvidenceAnnotationComposer,
    $ProposalEvidenceCreateCompanionBuilder,
    $ProposalEvidenceUpdateCompanionBuilder,
    (ProposalEvidenceData, $ProposalEvidenceReferences),
    ProposalEvidenceData,
    PrefetchHooks Function({bool proposalId, bool utteranceId})>;
typedef $EffectCreateCompanionBuilder = EffectCompanion Function({
  required String id,
  required String proposalId,
  required String adapter,
  required String requestPayload,
  Value<String?> osRef,
  required String status,
  required int attemptedAt,
  Value<int?> confirmedAt,
  Value<int> rowid,
});
typedef $EffectUpdateCompanionBuilder = EffectCompanion Function({
  Value<String> id,
  Value<String> proposalId,
  Value<String> adapter,
  Value<String> requestPayload,
  Value<String?> osRef,
  Value<String> status,
  Value<int> attemptedAt,
  Value<int?> confirmedAt,
  Value<int> rowid,
});

final class $EffectReferences
    extends BaseReferences<_$LarpStore, Effect, EffectData> {
  $EffectReferences(super.$_db, super.$_table, super.$_typedResult);

  static Proposal _proposalIdTable(_$LarpStore db) => db.proposal
      .createAlias($_aliasNameGenerator(db.effect.proposalId, db.proposal.id));

  $ProposalProcessedTableManager get proposalId {
    final $_column = $_itemColumn<String>('proposal_id')!;

    final manager = $ProposalTableManager($_db, $_db.proposal)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_proposalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $EffectFilterComposer extends Composer<_$LarpStore, Effect> {
  $EffectFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get adapter => $composableBuilder(
      column: $table.adapter, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get requestPayload => $composableBuilder(
      column: $table.requestPayload,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get osRef => $composableBuilder(
      column: $table.osRef, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attemptedAt => $composableBuilder(
      column: $table.attemptedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnFilters(column));

  $ProposalFilterComposer get proposalId {
    final $ProposalFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalFilterComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EffectOrderingComposer extends Composer<_$LarpStore, Effect> {
  $EffectOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get adapter => $composableBuilder(
      column: $table.adapter, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get requestPayload => $composableBuilder(
      column: $table.requestPayload,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get osRef => $composableBuilder(
      column: $table.osRef, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attemptedAt => $composableBuilder(
      column: $table.attemptedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnOrderings(column));

  $ProposalOrderingComposer get proposalId {
    final $ProposalOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalOrderingComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EffectAnnotationComposer extends Composer<_$LarpStore, Effect> {
  $EffectAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get adapter =>
      $composableBuilder(column: $table.adapter, builder: (column) => column);

  GeneratedColumn<String> get requestPayload => $composableBuilder(
      column: $table.requestPayload, builder: (column) => column);

  GeneratedColumn<String> get osRef =>
      $composableBuilder(column: $table.osRef, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptedAt => $composableBuilder(
      column: $table.attemptedAt, builder: (column) => column);

  GeneratedColumn<int> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => column);

  $ProposalAnnotationComposer get proposalId {
    final $ProposalAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.proposalId,
        referencedTable: $db.proposal,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ProposalAnnotationComposer(
              $db: $db,
              $table: $db.proposal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $EffectTableManager extends RootTableManager<
    _$LarpStore,
    Effect,
    EffectData,
    $EffectFilterComposer,
    $EffectOrderingComposer,
    $EffectAnnotationComposer,
    $EffectCreateCompanionBuilder,
    $EffectUpdateCompanionBuilder,
    (EffectData, $EffectReferences),
    EffectData,
    PrefetchHooks Function({bool proposalId})> {
  $EffectTableManager(_$LarpStore db, Effect table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EffectFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EffectOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EffectAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> proposalId = const Value.absent(),
            Value<String> adapter = const Value.absent(),
            Value<String> requestPayload = const Value.absent(),
            Value<String?> osRef = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attemptedAt = const Value.absent(),
            Value<int?> confirmedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EffectCompanion(
            id: id,
            proposalId: proposalId,
            adapter: adapter,
            requestPayload: requestPayload,
            osRef: osRef,
            status: status,
            attemptedAt: attemptedAt,
            confirmedAt: confirmedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String proposalId,
            required String adapter,
            required String requestPayload,
            Value<String?> osRef = const Value.absent(),
            required String status,
            required int attemptedAt,
            Value<int?> confirmedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EffectCompanion.insert(
            id: id,
            proposalId: proposalId,
            adapter: adapter,
            requestPayload: requestPayload,
            osRef: osRef,
            status: status,
            attemptedAt: attemptedAt,
            confirmedAt: confirmedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), $EffectReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({proposalId = false}) {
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
                if (proposalId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.proposalId,
                    referencedTable: $EffectReferences._proposalIdTable(db),
                    referencedColumn: $EffectReferences._proposalIdTable(db).id,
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

typedef $EffectProcessedTableManager = ProcessedTableManager<
    _$LarpStore,
    Effect,
    EffectData,
    $EffectFilterComposer,
    $EffectOrderingComposer,
    $EffectAnnotationComposer,
    $EffectCreateCompanionBuilder,
    $EffectUpdateCompanionBuilder,
    (EffectData, $EffectReferences),
    EffectData,
    PrefetchHooks Function({bool proposalId})>;

class $LarpStoreManager {
  final _$LarpStore _db;
  $LarpStoreManager(this._db);
  $RecordingTableManager get recording =>
      $RecordingTableManager(_db, _db.recording);
  $UtteranceTableManager get utterance =>
      $UtteranceTableManager(_db, _db.utterance);
  $UtteranceFtsTableManager get utteranceFts =>
      $UtteranceFtsTableManager(_db, _db.utteranceFts);
  $EmbeddingTableManager get embedding =>
      $EmbeddingTableManager(_db, _db.embedding);
  $EpisodeTableManager get episode => $EpisodeTableManager(_db, _db.episode);
  $EpisodeUtteranceTableManager get episodeUtterance =>
      $EpisodeUtteranceTableManager(_db, _db.episodeUtterance);
  $PoiTableManager get poi => $PoiTableManager(_db, _db.poi);
  $ExtractionRunTableManager get extractionRun =>
      $ExtractionRunTableManager(_db, _db.extractionRun);
  $ProposalTableManager get proposal =>
      $ProposalTableManager(_db, _db.proposal);
  $ProposalEvidenceTableManager get proposalEvidence =>
      $ProposalEvidenceTableManager(_db, _db.proposalEvidence);
  $EffectTableManager get effect => $EffectTableManager(_db, _db.effect);
}
