// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AchievementsTable extends Achievements
    with TableInfo<$AchievementsTable, Achievement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkMeta = const VerificationMeta('link');
  @override
  late final GeneratedColumn<String> link = GeneratedColumn<String>(
    'link',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [id, title, description, link, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Achievement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('link')) {
      context.handle(
        _linkMeta,
        link.isAcceptableOrUnknown(data['link']!, _linkMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Achievement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Achievement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      link: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $AchievementsTable createAlias(String alias) {
    return $AchievementsTable(attachedDatabase, alias);
  }
}

class Achievement extends DataClass implements Insertable<Achievement> {
  final int id;
  final String title;
  final String? description;
  final String? link;
  final DateTime date;
  const Achievement({
    required this.id,
    required this.title,
    this.description,
    this.link,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || link != null) {
      map['link'] = Variable<String>(link);
    }
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  AchievementsCompanion toCompanion(bool nullToAbsent) {
    return AchievementsCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      link: link == null && nullToAbsent ? const Value.absent() : Value(link),
      date: Value(date),
    );
  }

  factory Achievement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Achievement(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      link: serializer.fromJson<String?>(json['link']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'link': serializer.toJson<String?>(link),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  Achievement copyWith({
    int? id,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> link = const Value.absent(),
    DateTime? date,
  }) => Achievement(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    link: link.present ? link.value : this.link,
    date: date ?? this.date,
  );
  Achievement copyWithCompanion(AchievementsCompanion data) {
    return Achievement(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      link: data.link.present ? data.link.value : this.link,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Achievement(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('link: $link, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, link, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Achievement &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.link == this.link &&
          other.date == this.date);
}

class AchievementsCompanion extends UpdateCompanion<Achievement> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> link;
  final Value<DateTime> date;
  const AchievementsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.link = const Value.absent(),
    this.date = const Value.absent(),
  });
  AchievementsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.link = const Value.absent(),
    required DateTime date,
  }) : title = Value(title),
       date = Value(date);
  static Insertable<Achievement> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? link,
    Expression<DateTime>? date,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (link != null) 'link': link,
      if (date != null) 'date': date,
    });
  }

  AchievementsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? link,
    Value<DateTime>? date,
  }) {
    return AchievementsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      link: link ?? this.link,
      date: date ?? this.date,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (link.present) {
      map['link'] = Variable<String>(link.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('link: $link, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }
}

class $BirthdaysTable extends Birthdays
    with TableInfo<$BirthdaysTable, Birthday> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirthdaysTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthdayReminderMeta = const VerificationMeta(
    'birthdayReminder',
  );
  @override
  late final GeneratedColumn<bool> birthdayReminder = GeneratedColumn<bool>(
    'birthday_reminder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("birthday_reminder" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _dayBeforeReminderMeta = const VerificationMeta(
    'dayBeforeReminder',
  );
  @override
  late final GeneratedColumn<bool> dayBeforeReminder = GeneratedColumn<bool>(
    'day_before_reminder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("day_before_reminder" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    dateOfBirth,
    phone,
    category,
    notes,
    birthdayReminder,
    dayBeforeReminder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'birthdays';
  @override
  VerificationContext validateIntegrity(
    Insertable<Birthday> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateOfBirthMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('birthday_reminder')) {
      context.handle(
        _birthdayReminderMeta,
        birthdayReminder.isAcceptableOrUnknown(
          data['birthday_reminder']!,
          _birthdayReminderMeta,
        ),
      );
    }
    if (data.containsKey('day_before_reminder')) {
      context.handle(
        _dayBeforeReminderMeta,
        dayBeforeReminder.isAcceptableOrUnknown(
          data['day_before_reminder']!,
          _dayBeforeReminderMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Birthday map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Birthday(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      birthdayReminder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}birthday_reminder'],
      )!,
      dayBeforeReminder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}day_before_reminder'],
      )!,
    );
  }

  @override
  $BirthdaysTable createAlias(String alias) {
    return $BirthdaysTable(attachedDatabase, alias);
  }
}

class Birthday extends DataClass implements Insertable<Birthday> {
  final int id;
  final String name;
  final DateTime dateOfBirth;
  final String? phone;
  final String? category;
  final String? notes;
  final bool birthdayReminder;
  final bool dayBeforeReminder;
  const Birthday({
    required this.id,
    required this.name,
    required this.dateOfBirth,
    this.phone,
    this.category,
    this.notes,
    required this.birthdayReminder,
    required this.dayBeforeReminder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['birthday_reminder'] = Variable<bool>(birthdayReminder);
    map['day_before_reminder'] = Variable<bool>(dayBeforeReminder);
    return map;
  }

  BirthdaysCompanion toCompanion(bool nullToAbsent) {
    return BirthdaysCompanion(
      id: Value(id),
      name: Value(name),
      dateOfBirth: Value(dateOfBirth),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      birthdayReminder: Value(birthdayReminder),
      dayBeforeReminder: Value(dayBeforeReminder),
    );
  }

  factory Birthday.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Birthday(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      dateOfBirth: serializer.fromJson<DateTime>(json['dateOfBirth']),
      phone: serializer.fromJson<String?>(json['phone']),
      category: serializer.fromJson<String?>(json['category']),
      notes: serializer.fromJson<String?>(json['notes']),
      birthdayReminder: serializer.fromJson<bool>(json['birthdayReminder']),
      dayBeforeReminder: serializer.fromJson<bool>(json['dayBeforeReminder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'dateOfBirth': serializer.toJson<DateTime>(dateOfBirth),
      'phone': serializer.toJson<String?>(phone),
      'category': serializer.toJson<String?>(category),
      'notes': serializer.toJson<String?>(notes),
      'birthdayReminder': serializer.toJson<bool>(birthdayReminder),
      'dayBeforeReminder': serializer.toJson<bool>(dayBeforeReminder),
    };
  }

  Birthday copyWith({
    int? id,
    String? name,
    DateTime? dateOfBirth,
    Value<String?> phone = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? birthdayReminder,
    bool? dayBeforeReminder,
  }) => Birthday(
    id: id ?? this.id,
    name: name ?? this.name,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    phone: phone.present ? phone.value : this.phone,
    category: category.present ? category.value : this.category,
    notes: notes.present ? notes.value : this.notes,
    birthdayReminder: birthdayReminder ?? this.birthdayReminder,
    dayBeforeReminder: dayBeforeReminder ?? this.dayBeforeReminder,
  );
  Birthday copyWithCompanion(BirthdaysCompanion data) {
    return Birthday(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      phone: data.phone.present ? data.phone.value : this.phone,
      category: data.category.present ? data.category.value : this.category,
      notes: data.notes.present ? data.notes.value : this.notes,
      birthdayReminder: data.birthdayReminder.present
          ? data.birthdayReminder.value
          : this.birthdayReminder,
      dayBeforeReminder: data.dayBeforeReminder.present
          ? data.dayBeforeReminder.value
          : this.dayBeforeReminder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Birthday(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('phone: $phone, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('birthdayReminder: $birthdayReminder, ')
          ..write('dayBeforeReminder: $dayBeforeReminder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    dateOfBirth,
    phone,
    category,
    notes,
    birthdayReminder,
    dayBeforeReminder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Birthday &&
          other.id == this.id &&
          other.name == this.name &&
          other.dateOfBirth == this.dateOfBirth &&
          other.phone == this.phone &&
          other.category == this.category &&
          other.notes == this.notes &&
          other.birthdayReminder == this.birthdayReminder &&
          other.dayBeforeReminder == this.dayBeforeReminder);
}

class BirthdaysCompanion extends UpdateCompanion<Birthday> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> dateOfBirth;
  final Value<String?> phone;
  final Value<String?> category;
  final Value<String?> notes;
  final Value<bool> birthdayReminder;
  final Value<bool> dayBeforeReminder;
  const BirthdaysCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.phone = const Value.absent(),
    this.category = const Value.absent(),
    this.notes = const Value.absent(),
    this.birthdayReminder = const Value.absent(),
    this.dayBeforeReminder = const Value.absent(),
  });
  BirthdaysCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime dateOfBirth,
    this.phone = const Value.absent(),
    this.category = const Value.absent(),
    this.notes = const Value.absent(),
    this.birthdayReminder = const Value.absent(),
    this.dayBeforeReminder = const Value.absent(),
  }) : name = Value(name),
       dateOfBirth = Value(dateOfBirth);
  static Insertable<Birthday> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? phone,
    Expression<String>? category,
    Expression<String>? notes,
    Expression<bool>? birthdayReminder,
    Expression<bool>? dayBeforeReminder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (phone != null) 'phone': phone,
      if (category != null) 'category': category,
      if (notes != null) 'notes': notes,
      if (birthdayReminder != null) 'birthday_reminder': birthdayReminder,
      if (dayBeforeReminder != null) 'day_before_reminder': dayBeforeReminder,
    });
  }

  BirthdaysCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? dateOfBirth,
    Value<String?>? phone,
    Value<String?>? category,
    Value<String?>? notes,
    Value<bool>? birthdayReminder,
    Value<bool>? dayBeforeReminder,
  }) {
    return BirthdaysCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phone: phone ?? this.phone,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      birthdayReminder: birthdayReminder ?? this.birthdayReminder,
      dayBeforeReminder: dayBeforeReminder ?? this.dayBeforeReminder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (birthdayReminder.present) {
      map['birthday_reminder'] = Variable<bool>(birthdayReminder.value);
    }
    if (dayBeforeReminder.present) {
      map['day_before_reminder'] = Variable<bool>(dayBeforeReminder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirthdaysCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('phone: $phone, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('birthdayReminder: $birthdayReminder, ')
          ..write('dayBeforeReminder: $dayBeforeReminder')
          ..write(')'))
        .toString();
  }
}

class $BikesTable extends Bikes with TableInfo<$BikesTable, Bike> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BikesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manufacturingYearMeta = const VerificationMeta(
    'manufacturingYear',
  );
  @override
  late final GeneratedColumn<int> manufacturingYear = GeneratedColumn<int>(
    'manufacturing_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _registrationNumberMeta =
      const VerificationMeta('registrationNumber');
  @override
  late final GeneratedColumn<String> registrationNumber =
      GeneratedColumn<String>(
        'registration_number',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _insuranceExpiryMeta = const VerificationMeta(
    'insuranceExpiry',
  );
  @override
  late final GeneratedColumn<DateTime> insuranceExpiry =
      GeneratedColumn<DateTime>(
        'insurance_expiry',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _pucExpiryMeta = const VerificationMeta(
    'pucExpiry',
  );
  @override
  late final GeneratedColumn<DateTime> pucExpiry = GeneratedColumn<DateTime>(
    'puc_expiry',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brand,
    model,
    color,
    manufacturingYear,
    registrationNumber,
    purchaseDate,
    insuranceExpiry,
    pucExpiry,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bikes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bike> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    } else if (isInserting) {
      context.missing(_brandMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('manufacturing_year')) {
      context.handle(
        _manufacturingYearMeta,
        manufacturingYear.isAcceptableOrUnknown(
          data['manufacturing_year']!,
          _manufacturingYearMeta,
        ),
      );
    }
    if (data.containsKey('registration_number')) {
      context.handle(
        _registrationNumberMeta,
        registrationNumber.isAcceptableOrUnknown(
          data['registration_number']!,
          _registrationNumberMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('insurance_expiry')) {
      context.handle(
        _insuranceExpiryMeta,
        insuranceExpiry.isAcceptableOrUnknown(
          data['insurance_expiry']!,
          _insuranceExpiryMeta,
        ),
      );
    }
    if (data.containsKey('puc_expiry')) {
      context.handle(
        _pucExpiryMeta,
        pucExpiry.isAcceptableOrUnknown(data['puc_expiry']!, _pucExpiryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bike map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bike(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      manufacturingYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manufacturing_year'],
      ),
      registrationNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_number'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      insuranceExpiry: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}insurance_expiry'],
      ),
      pucExpiry: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}puc_expiry'],
      ),
    );
  }

  @override
  $BikesTable createAlias(String alias) {
    return $BikesTable(attachedDatabase, alias);
  }
}

class Bike extends DataClass implements Insertable<Bike> {
  final int id;
  final String brand;
  final String model;
  final String? color;
  final int? manufacturingYear;
  final String? registrationNumber;
  final DateTime? purchaseDate;
  final DateTime? insuranceExpiry;
  final DateTime? pucExpiry;
  const Bike({
    required this.id,
    required this.brand,
    required this.model,
    this.color,
    this.manufacturingYear,
    this.registrationNumber,
    this.purchaseDate,
    this.insuranceExpiry,
    this.pucExpiry,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['brand'] = Variable<String>(brand);
    map['model'] = Variable<String>(model);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || manufacturingYear != null) {
      map['manufacturing_year'] = Variable<int>(manufacturingYear);
    }
    if (!nullToAbsent || registrationNumber != null) {
      map['registration_number'] = Variable<String>(registrationNumber);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || insuranceExpiry != null) {
      map['insurance_expiry'] = Variable<DateTime>(insuranceExpiry);
    }
    if (!nullToAbsent || pucExpiry != null) {
      map['puc_expiry'] = Variable<DateTime>(pucExpiry);
    }
    return map;
  }

  BikesCompanion toCompanion(bool nullToAbsent) {
    return BikesCompanion(
      id: Value(id),
      brand: Value(brand),
      model: Value(model),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      manufacturingYear: manufacturingYear == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturingYear),
      registrationNumber: registrationNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(registrationNumber),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      insuranceExpiry: insuranceExpiry == null && nullToAbsent
          ? const Value.absent()
          : Value(insuranceExpiry),
      pucExpiry: pucExpiry == null && nullToAbsent
          ? const Value.absent()
          : Value(pucExpiry),
    );
  }

  factory Bike.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bike(
      id: serializer.fromJson<int>(json['id']),
      brand: serializer.fromJson<String>(json['brand']),
      model: serializer.fromJson<String>(json['model']),
      color: serializer.fromJson<String?>(json['color']),
      manufacturingYear: serializer.fromJson<int?>(json['manufacturingYear']),
      registrationNumber: serializer.fromJson<String?>(
        json['registrationNumber'],
      ),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      insuranceExpiry: serializer.fromJson<DateTime?>(json['insuranceExpiry']),
      pucExpiry: serializer.fromJson<DateTime?>(json['pucExpiry']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brand': serializer.toJson<String>(brand),
      'model': serializer.toJson<String>(model),
      'color': serializer.toJson<String?>(color),
      'manufacturingYear': serializer.toJson<int?>(manufacturingYear),
      'registrationNumber': serializer.toJson<String?>(registrationNumber),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'insuranceExpiry': serializer.toJson<DateTime?>(insuranceExpiry),
      'pucExpiry': serializer.toJson<DateTime?>(pucExpiry),
    };
  }

  Bike copyWith({
    int? id,
    String? brand,
    String? model,
    Value<String?> color = const Value.absent(),
    Value<int?> manufacturingYear = const Value.absent(),
    Value<String?> registrationNumber = const Value.absent(),
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<DateTime?> insuranceExpiry = const Value.absent(),
    Value<DateTime?> pucExpiry = const Value.absent(),
  }) => Bike(
    id: id ?? this.id,
    brand: brand ?? this.brand,
    model: model ?? this.model,
    color: color.present ? color.value : this.color,
    manufacturingYear: manufacturingYear.present
        ? manufacturingYear.value
        : this.manufacturingYear,
    registrationNumber: registrationNumber.present
        ? registrationNumber.value
        : this.registrationNumber,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    insuranceExpiry: insuranceExpiry.present
        ? insuranceExpiry.value
        : this.insuranceExpiry,
    pucExpiry: pucExpiry.present ? pucExpiry.value : this.pucExpiry,
  );
  Bike copyWithCompanion(BikesCompanion data) {
    return Bike(
      id: data.id.present ? data.id.value : this.id,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      color: data.color.present ? data.color.value : this.color,
      manufacturingYear: data.manufacturingYear.present
          ? data.manufacturingYear.value
          : this.manufacturingYear,
      registrationNumber: data.registrationNumber.present
          ? data.registrationNumber.value
          : this.registrationNumber,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      insuranceExpiry: data.insuranceExpiry.present
          ? data.insuranceExpiry.value
          : this.insuranceExpiry,
      pucExpiry: data.pucExpiry.present ? data.pucExpiry.value : this.pucExpiry,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bike(')
          ..write('id: $id, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('color: $color, ')
          ..write('manufacturingYear: $manufacturingYear, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('insuranceExpiry: $insuranceExpiry, ')
          ..write('pucExpiry: $pucExpiry')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    brand,
    model,
    color,
    manufacturingYear,
    registrationNumber,
    purchaseDate,
    insuranceExpiry,
    pucExpiry,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bike &&
          other.id == this.id &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.color == this.color &&
          other.manufacturingYear == this.manufacturingYear &&
          other.registrationNumber == this.registrationNumber &&
          other.purchaseDate == this.purchaseDate &&
          other.insuranceExpiry == this.insuranceExpiry &&
          other.pucExpiry == this.pucExpiry);
}

class BikesCompanion extends UpdateCompanion<Bike> {
  final Value<int> id;
  final Value<String> brand;
  final Value<String> model;
  final Value<String?> color;
  final Value<int?> manufacturingYear;
  final Value<String?> registrationNumber;
  final Value<DateTime?> purchaseDate;
  final Value<DateTime?> insuranceExpiry;
  final Value<DateTime?> pucExpiry;
  const BikesCompanion({
    this.id = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.color = const Value.absent(),
    this.manufacturingYear = const Value.absent(),
    this.registrationNumber = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.insuranceExpiry = const Value.absent(),
    this.pucExpiry = const Value.absent(),
  });
  BikesCompanion.insert({
    this.id = const Value.absent(),
    required String brand,
    required String model,
    this.color = const Value.absent(),
    this.manufacturingYear = const Value.absent(),
    this.registrationNumber = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.insuranceExpiry = const Value.absent(),
    this.pucExpiry = const Value.absent(),
  }) : brand = Value(brand),
       model = Value(model);
  static Insertable<Bike> custom({
    Expression<int>? id,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? color,
    Expression<int>? manufacturingYear,
    Expression<String>? registrationNumber,
    Expression<DateTime>? purchaseDate,
    Expression<DateTime>? insuranceExpiry,
    Expression<DateTime>? pucExpiry,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (color != null) 'color': color,
      if (manufacturingYear != null) 'manufacturing_year': manufacturingYear,
      if (registrationNumber != null) 'registration_number': registrationNumber,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (insuranceExpiry != null) 'insurance_expiry': insuranceExpiry,
      if (pucExpiry != null) 'puc_expiry': pucExpiry,
    });
  }

  BikesCompanion copyWith({
    Value<int>? id,
    Value<String>? brand,
    Value<String>? model,
    Value<String?>? color,
    Value<int?>? manufacturingYear,
    Value<String?>? registrationNumber,
    Value<DateTime?>? purchaseDate,
    Value<DateTime?>? insuranceExpiry,
    Value<DateTime?>? pucExpiry,
  }) {
    return BikesCompanion(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      color: color ?? this.color,
      manufacturingYear: manufacturingYear ?? this.manufacturingYear,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      insuranceExpiry: insuranceExpiry ?? this.insuranceExpiry,
      pucExpiry: pucExpiry ?? this.pucExpiry,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (manufacturingYear.present) {
      map['manufacturing_year'] = Variable<int>(manufacturingYear.value);
    }
    if (registrationNumber.present) {
      map['registration_number'] = Variable<String>(registrationNumber.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (insuranceExpiry.present) {
      map['insurance_expiry'] = Variable<DateTime>(insuranceExpiry.value);
    }
    if (pucExpiry.present) {
      map['puc_expiry'] = Variable<DateTime>(pucExpiry.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BikesCompanion(')
          ..write('id: $id, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('color: $color, ')
          ..write('manufacturingYear: $manufacturingYear, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('insuranceExpiry: $insuranceExpiry, ')
          ..write('pucExpiry: $pucExpiry')
          ..write(')'))
        .toString();
  }
}

class $BikeServiceRecordsTable extends BikeServiceRecords
    with TableInfo<$BikeServiceRecordsTable, BikeServiceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BikeServiceRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bikeIdMeta = const VerificationMeta('bikeId');
  @override
  late final GeneratedColumn<int> bikeId = GeneratedColumn<int>(
    'bike_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bikes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _workPerformedMeta = const VerificationMeta(
    'workPerformed',
  );
  @override
  late final GeneratedColumn<String> workPerformed = GeneratedColumn<String>(
    'work_performed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceDateMeta = const VerificationMeta(
    'serviceDate',
  );
  @override
  late final GeneratedColumn<DateTime> serviceDate = GeneratedColumn<DateTime>(
    'service_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerReadingMeta = const VerificationMeta(
    'odometerReading',
  );
  @override
  late final GeneratedColumn<int> odometerReading = GeneratedColumn<int>(
    'odometer_reading',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueDateMeta = const VerificationMeta(
    'nextDueDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueDate = GeneratedColumn<DateTime>(
    'next_due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bikeId,
    workPerformed,
    serviceDate,
    odometerReading,
    amount,
    nextDueDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bike_service_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BikeServiceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bike_id')) {
      context.handle(
        _bikeIdMeta,
        bikeId.isAcceptableOrUnknown(data['bike_id']!, _bikeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bikeIdMeta);
    }
    if (data.containsKey('work_performed')) {
      context.handle(
        _workPerformedMeta,
        workPerformed.isAcceptableOrUnknown(
          data['work_performed']!,
          _workPerformedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workPerformedMeta);
    }
    if (data.containsKey('service_date')) {
      context.handle(
        _serviceDateMeta,
        serviceDate.isAcceptableOrUnknown(
          data['service_date']!,
          _serviceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceDateMeta);
    }
    if (data.containsKey('odometer_reading')) {
      context.handle(
        _odometerReadingMeta,
        odometerReading.isAcceptableOrUnknown(
          data['odometer_reading']!,
          _odometerReadingMeta,
        ),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
        _nextDueDateMeta,
        nextDueDate.isAcceptableOrUnknown(
          data['next_due_date']!,
          _nextDueDateMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BikeServiceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BikeServiceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bikeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bike_id'],
      )!,
      workPerformed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_performed'],
      )!,
      serviceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}service_date'],
      )!,
      odometerReading: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_reading'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      nextDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_date'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $BikeServiceRecordsTable createAlias(String alias) {
    return $BikeServiceRecordsTable(attachedDatabase, alias);
  }
}

class BikeServiceRecord extends DataClass
    implements Insertable<BikeServiceRecord> {
  final int id;
  final int bikeId;
  final String workPerformed;
  final DateTime serviceDate;
  final int? odometerReading;
  final double? amount;
  final DateTime? nextDueDate;
  final String? notes;
  const BikeServiceRecord({
    required this.id,
    required this.bikeId,
    required this.workPerformed,
    required this.serviceDate,
    this.odometerReading,
    this.amount,
    this.nextDueDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bike_id'] = Variable<int>(bikeId);
    map['work_performed'] = Variable<String>(workPerformed);
    map['service_date'] = Variable<DateTime>(serviceDate);
    if (!nullToAbsent || odometerReading != null) {
      map['odometer_reading'] = Variable<int>(odometerReading);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || nextDueDate != null) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  BikeServiceRecordsCompanion toCompanion(bool nullToAbsent) {
    return BikeServiceRecordsCompanion(
      id: Value(id),
      bikeId: Value(bikeId),
      workPerformed: Value(workPerformed),
      serviceDate: Value(serviceDate),
      odometerReading: odometerReading == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerReading),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      nextDueDate: nextDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory BikeServiceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BikeServiceRecord(
      id: serializer.fromJson<int>(json['id']),
      bikeId: serializer.fromJson<int>(json['bikeId']),
      workPerformed: serializer.fromJson<String>(json['workPerformed']),
      serviceDate: serializer.fromJson<DateTime>(json['serviceDate']),
      odometerReading: serializer.fromJson<int?>(json['odometerReading']),
      amount: serializer.fromJson<double?>(json['amount']),
      nextDueDate: serializer.fromJson<DateTime?>(json['nextDueDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bikeId': serializer.toJson<int>(bikeId),
      'workPerformed': serializer.toJson<String>(workPerformed),
      'serviceDate': serializer.toJson<DateTime>(serviceDate),
      'odometerReading': serializer.toJson<int?>(odometerReading),
      'amount': serializer.toJson<double?>(amount),
      'nextDueDate': serializer.toJson<DateTime?>(nextDueDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  BikeServiceRecord copyWith({
    int? id,
    int? bikeId,
    String? workPerformed,
    DateTime? serviceDate,
    Value<int?> odometerReading = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<DateTime?> nextDueDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => BikeServiceRecord(
    id: id ?? this.id,
    bikeId: bikeId ?? this.bikeId,
    workPerformed: workPerformed ?? this.workPerformed,
    serviceDate: serviceDate ?? this.serviceDate,
    odometerReading: odometerReading.present
        ? odometerReading.value
        : this.odometerReading,
    amount: amount.present ? amount.value : this.amount,
    nextDueDate: nextDueDate.present ? nextDueDate.value : this.nextDueDate,
    notes: notes.present ? notes.value : this.notes,
  );
  BikeServiceRecord copyWithCompanion(BikeServiceRecordsCompanion data) {
    return BikeServiceRecord(
      id: data.id.present ? data.id.value : this.id,
      bikeId: data.bikeId.present ? data.bikeId.value : this.bikeId,
      workPerformed: data.workPerformed.present
          ? data.workPerformed.value
          : this.workPerformed,
      serviceDate: data.serviceDate.present
          ? data.serviceDate.value
          : this.serviceDate,
      odometerReading: data.odometerReading.present
          ? data.odometerReading.value
          : this.odometerReading,
      amount: data.amount.present ? data.amount.value : this.amount,
      nextDueDate: data.nextDueDate.present
          ? data.nextDueDate.value
          : this.nextDueDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BikeServiceRecord(')
          ..write('id: $id, ')
          ..write('bikeId: $bikeId, ')
          ..write('workPerformed: $workPerformed, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometerReading: $odometerReading, ')
          ..write('amount: $amount, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bikeId,
    workPerformed,
    serviceDate,
    odometerReading,
    amount,
    nextDueDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BikeServiceRecord &&
          other.id == this.id &&
          other.bikeId == this.bikeId &&
          other.workPerformed == this.workPerformed &&
          other.serviceDate == this.serviceDate &&
          other.odometerReading == this.odometerReading &&
          other.amount == this.amount &&
          other.nextDueDate == this.nextDueDate &&
          other.notes == this.notes);
}

class BikeServiceRecordsCompanion extends UpdateCompanion<BikeServiceRecord> {
  final Value<int> id;
  final Value<int> bikeId;
  final Value<String> workPerformed;
  final Value<DateTime> serviceDate;
  final Value<int?> odometerReading;
  final Value<double?> amount;
  final Value<DateTime?> nextDueDate;
  final Value<String?> notes;
  const BikeServiceRecordsCompanion({
    this.id = const Value.absent(),
    this.bikeId = const Value.absent(),
    this.workPerformed = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.odometerReading = const Value.absent(),
    this.amount = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  BikeServiceRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int bikeId,
    required String workPerformed,
    required DateTime serviceDate,
    this.odometerReading = const Value.absent(),
    this.amount = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.notes = const Value.absent(),
  }) : bikeId = Value(bikeId),
       workPerformed = Value(workPerformed),
       serviceDate = Value(serviceDate);
  static Insertable<BikeServiceRecord> custom({
    Expression<int>? id,
    Expression<int>? bikeId,
    Expression<String>? workPerformed,
    Expression<DateTime>? serviceDate,
    Expression<int>? odometerReading,
    Expression<double>? amount,
    Expression<DateTime>? nextDueDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bikeId != null) 'bike_id': bikeId,
      if (workPerformed != null) 'work_performed': workPerformed,
      if (serviceDate != null) 'service_date': serviceDate,
      if (odometerReading != null) 'odometer_reading': odometerReading,
      if (amount != null) 'amount': amount,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (notes != null) 'notes': notes,
    });
  }

  BikeServiceRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? bikeId,
    Value<String>? workPerformed,
    Value<DateTime>? serviceDate,
    Value<int?>? odometerReading,
    Value<double?>? amount,
    Value<DateTime?>? nextDueDate,
    Value<String?>? notes,
  }) {
    return BikeServiceRecordsCompanion(
      id: id ?? this.id,
      bikeId: bikeId ?? this.bikeId,
      workPerformed: workPerformed ?? this.workPerformed,
      serviceDate: serviceDate ?? this.serviceDate,
      odometerReading: odometerReading ?? this.odometerReading,
      amount: amount ?? this.amount,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bikeId.present) {
      map['bike_id'] = Variable<int>(bikeId.value);
    }
    if (workPerformed.present) {
      map['work_performed'] = Variable<String>(workPerformed.value);
    }
    if (serviceDate.present) {
      map['service_date'] = Variable<DateTime>(serviceDate.value);
    }
    if (odometerReading.present) {
      map['odometer_reading'] = Variable<int>(odometerReading.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BikeServiceRecordsCompanion(')
          ..write('id: $id, ')
          ..write('bikeId: $bikeId, ')
          ..write('workPerformed: $workPerformed, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometerReading: $odometerReading, ')
          ..write('amount: $amount, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $BikeExpensesTable extends BikeExpenses
    with TableInfo<$BikeExpensesTable, BikeExpense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BikeExpensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bikeIdMeta = const VerificationMeta('bikeId');
  @override
  late final GeneratedColumn<int> bikeId = GeneratedColumn<int>(
    'bike_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bikes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expenseDateMeta = const VerificationMeta(
    'expenseDate',
  );
  @override
  late final GeneratedColumn<DateTime> expenseDate = GeneratedColumn<DateTime>(
    'expense_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerReadingMeta = const VerificationMeta(
    'odometerReading',
  );
  @override
  late final GeneratedColumn<int> odometerReading = GeneratedColumn<int>(
    'odometer_reading',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bikeId,
    category,
    description,
    amount,
    expenseDate,
    odometerReading,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bike_expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<BikeExpense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bike_id')) {
      context.handle(
        _bikeIdMeta,
        bikeId.isAcceptableOrUnknown(data['bike_id']!, _bikeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bikeIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('expense_date')) {
      context.handle(
        _expenseDateMeta,
        expenseDate.isAcceptableOrUnknown(
          data['expense_date']!,
          _expenseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    if (data.containsKey('odometer_reading')) {
      context.handle(
        _odometerReadingMeta,
        odometerReading.isAcceptableOrUnknown(
          data['odometer_reading']!,
          _odometerReadingMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BikeExpense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BikeExpense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bikeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bike_id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      expenseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expense_date'],
      )!,
      odometerReading: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_reading'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $BikeExpensesTable createAlias(String alias) {
    return $BikeExpensesTable(attachedDatabase, alias);
  }
}

class BikeExpense extends DataClass implements Insertable<BikeExpense> {
  final int id;
  final int bikeId;
  final String category;
  final String description;
  final double amount;
  final DateTime expenseDate;
  final int? odometerReading;
  final String? notes;
  const BikeExpense({
    required this.id,
    required this.bikeId,
    required this.category,
    required this.description,
    required this.amount,
    required this.expenseDate,
    this.odometerReading,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bike_id'] = Variable<int>(bikeId);
    map['category'] = Variable<String>(category);
    map['description'] = Variable<String>(description);
    map['amount'] = Variable<double>(amount);
    map['expense_date'] = Variable<DateTime>(expenseDate);
    if (!nullToAbsent || odometerReading != null) {
      map['odometer_reading'] = Variable<int>(odometerReading);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  BikeExpensesCompanion toCompanion(bool nullToAbsent) {
    return BikeExpensesCompanion(
      id: Value(id),
      bikeId: Value(bikeId),
      category: Value(category),
      description: Value(description),
      amount: Value(amount),
      expenseDate: Value(expenseDate),
      odometerReading: odometerReading == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerReading),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory BikeExpense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BikeExpense(
      id: serializer.fromJson<int>(json['id']),
      bikeId: serializer.fromJson<int>(json['bikeId']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String>(json['description']),
      amount: serializer.fromJson<double>(json['amount']),
      expenseDate: serializer.fromJson<DateTime>(json['expenseDate']),
      odometerReading: serializer.fromJson<int?>(json['odometerReading']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bikeId': serializer.toJson<int>(bikeId),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String>(description),
      'amount': serializer.toJson<double>(amount),
      'expenseDate': serializer.toJson<DateTime>(expenseDate),
      'odometerReading': serializer.toJson<int?>(odometerReading),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  BikeExpense copyWith({
    int? id,
    int? bikeId,
    String? category,
    String? description,
    double? amount,
    DateTime? expenseDate,
    Value<int?> odometerReading = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => BikeExpense(
    id: id ?? this.id,
    bikeId: bikeId ?? this.bikeId,
    category: category ?? this.category,
    description: description ?? this.description,
    amount: amount ?? this.amount,
    expenseDate: expenseDate ?? this.expenseDate,
    odometerReading: odometerReading.present
        ? odometerReading.value
        : this.odometerReading,
    notes: notes.present ? notes.value : this.notes,
  );
  BikeExpense copyWithCompanion(BikeExpensesCompanion data) {
    return BikeExpense(
      id: data.id.present ? data.id.value : this.id,
      bikeId: data.bikeId.present ? data.bikeId.value : this.bikeId,
      category: data.category.present ? data.category.value : this.category,
      description: data.description.present
          ? data.description.value
          : this.description,
      amount: data.amount.present ? data.amount.value : this.amount,
      expenseDate: data.expenseDate.present
          ? data.expenseDate.value
          : this.expenseDate,
      odometerReading: data.odometerReading.present
          ? data.odometerReading.value
          : this.odometerReading,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BikeExpense(')
          ..write('id: $id, ')
          ..write('bikeId: $bikeId, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('odometerReading: $odometerReading, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bikeId,
    category,
    description,
    amount,
    expenseDate,
    odometerReading,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BikeExpense &&
          other.id == this.id &&
          other.bikeId == this.bikeId &&
          other.category == this.category &&
          other.description == this.description &&
          other.amount == this.amount &&
          other.expenseDate == this.expenseDate &&
          other.odometerReading == this.odometerReading &&
          other.notes == this.notes);
}

class BikeExpensesCompanion extends UpdateCompanion<BikeExpense> {
  final Value<int> id;
  final Value<int> bikeId;
  final Value<String> category;
  final Value<String> description;
  final Value<double> amount;
  final Value<DateTime> expenseDate;
  final Value<int?> odometerReading;
  final Value<String?> notes;
  const BikeExpensesCompanion({
    this.id = const Value.absent(),
    this.bikeId = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.amount = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.odometerReading = const Value.absent(),
    this.notes = const Value.absent(),
  });
  BikeExpensesCompanion.insert({
    this.id = const Value.absent(),
    required int bikeId,
    required String category,
    required String description,
    required double amount,
    required DateTime expenseDate,
    this.odometerReading = const Value.absent(),
    this.notes = const Value.absent(),
  }) : bikeId = Value(bikeId),
       category = Value(category),
       description = Value(description),
       amount = Value(amount),
       expenseDate = Value(expenseDate);
  static Insertable<BikeExpense> custom({
    Expression<int>? id,
    Expression<int>? bikeId,
    Expression<String>? category,
    Expression<String>? description,
    Expression<double>? amount,
    Expression<DateTime>? expenseDate,
    Expression<int>? odometerReading,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bikeId != null) 'bike_id': bikeId,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (amount != null) 'amount': amount,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (odometerReading != null) 'odometer_reading': odometerReading,
      if (notes != null) 'notes': notes,
    });
  }

  BikeExpensesCompanion copyWith({
    Value<int>? id,
    Value<int>? bikeId,
    Value<String>? category,
    Value<String>? description,
    Value<double>? amount,
    Value<DateTime>? expenseDate,
    Value<int?>? odometerReading,
    Value<String?>? notes,
  }) {
    return BikeExpensesCompanion(
      id: id ?? this.id,
      bikeId: bikeId ?? this.bikeId,
      category: category ?? this.category,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      expenseDate: expenseDate ?? this.expenseDate,
      odometerReading: odometerReading ?? this.odometerReading,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bikeId.present) {
      map['bike_id'] = Variable<int>(bikeId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<DateTime>(expenseDate.value);
    }
    if (odometerReading.present) {
      map['odometer_reading'] = Variable<int>(odometerReading.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BikeExpensesCompanion(')
          ..write('id: $id, ')
          ..write('bikeId: $bikeId, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('odometerReading: $odometerReading, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $LessonsTable extends Lessons with TableInfo<$LessonsTable, Lesson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [id, title, content, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lessons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Lesson> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lesson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lesson(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $LessonsTable createAlias(String alias) {
    return $LessonsTable(attachedDatabase, alias);
  }
}

class Lesson extends DataClass implements Insertable<Lesson> {
  final int id;
  final String title;
  final String content;
  final DateTime date;
  const Lesson({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  LessonsCompanion toCompanion(bool nullToAbsent) {
    return LessonsCompanion(
      id: Value(id),
      title: Value(title),
      content: Value(content),
      date: Value(date),
    );
  }

  factory Lesson.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lesson(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  Lesson copyWith({int? id, String? title, String? content, DateTime? date}) =>
      Lesson(
        id: id ?? this.id,
        title: title ?? this.title,
        content: content ?? this.content,
        date: date ?? this.date,
      );
  Lesson copyWithCompanion(LessonsCompanion data) {
    return Lesson(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lesson(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, content, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lesson &&
          other.id == this.id &&
          other.title == this.title &&
          other.content == this.content &&
          other.date == this.date);
}

class LessonsCompanion extends UpdateCompanion<Lesson> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> content;
  final Value<DateTime> date;
  const LessonsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.date = const Value.absent(),
  });
  LessonsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String content,
    required DateTime date,
  }) : title = Value(title),
       content = Value(content),
       date = Value(date);
  static Insertable<Lesson> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? content,
    Expression<DateTime>? date,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (date != null) 'date': date,
    });
  }

  LessonsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? content,
    Value<DateTime>? date,
  }) {
    return LessonsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }
}

class $IncomeRecordsTable extends IncomeRecords
    with TableInfo<$IncomeRecordsTable, IncomeRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncomeRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [id, type, title, amountPaise, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'income_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncomeRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncomeRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncomeRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $IncomeRecordsTable createAlias(String alias) {
    return $IncomeRecordsTable(attachedDatabase, alias);
  }
}

class IncomeRecord extends DataClass implements Insertable<IncomeRecord> {
  final int id;
  final String type;
  final String title;
  final int amountPaise;
  final DateTime date;
  const IncomeRecord({
    required this.id,
    required this.type,
    required this.title,
    required this.amountPaise,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    map['title'] = Variable<String>(title);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  IncomeRecordsCompanion toCompanion(bool nullToAbsent) {
    return IncomeRecordsCompanion(
      id: Value(id),
      type: Value(type),
      title: Value(title),
      amountPaise: Value(amountPaise),
      date: Value(date),
    );
  }

  factory IncomeRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncomeRecord(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      title: serializer.fromJson<String>(json['title']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'title': serializer.toJson<String>(title),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  IncomeRecord copyWith({
    int? id,
    String? type,
    String? title,
    int? amountPaise,
    DateTime? date,
  }) => IncomeRecord(
    id: id ?? this.id,
    type: type ?? this.type,
    title: title ?? this.title,
    amountPaise: amountPaise ?? this.amountPaise,
    date: date ?? this.date,
  );
  IncomeRecord copyWithCompanion(IncomeRecordsCompanion data) {
    return IncomeRecord(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncomeRecord(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, title, amountPaise, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeRecord &&
          other.id == this.id &&
          other.type == this.type &&
          other.title == this.title &&
          other.amountPaise == this.amountPaise &&
          other.date == this.date);
}

class IncomeRecordsCompanion extends UpdateCompanion<IncomeRecord> {
  final Value<int> id;
  final Value<String> type;
  final Value<String> title;
  final Value<int> amountPaise;
  final Value<DateTime> date;
  const IncomeRecordsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.date = const Value.absent(),
  });
  IncomeRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    required String title,
    required int amountPaise,
    required DateTime date,
  }) : type = Value(type),
       title = Value(title),
       amountPaise = Value(amountPaise),
       date = Value(date);
  static Insertable<IncomeRecord> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? title,
    Expression<int>? amountPaise,
    Expression<DateTime>? date,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (date != null) 'date': date,
    });
  }

  IncomeRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String>? title,
    Value<int>? amountPaise,
    Value<DateTime>? date,
  }) {
    return IncomeRecordsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      amountPaise: amountPaise ?? this.amountPaise,
      date: date ?? this.date,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncomeRecordsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }
}

class $SpendingEntriesTable extends SpendingEntries
    with TableInfo<$SpendingEntriesTable, SpendingEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpendingEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _incomeIdMeta = const VerificationMeta(
    'incomeId',
  );
  @override
  late final GeneratedColumn<int> incomeId = GeneratedColumn<int>(
    'income_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES income_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    incomeId,
    description,
    amountPaise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spending_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpendingEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('income_id')) {
      context.handle(
        _incomeIdMeta,
        incomeId.isAcceptableOrUnknown(data['income_id']!, _incomeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incomeIdMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpendingEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpendingEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      incomeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}income_id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
    );
  }

  @override
  $SpendingEntriesTable createAlias(String alias) {
    return $SpendingEntriesTable(attachedDatabase, alias);
  }
}

class SpendingEntry extends DataClass implements Insertable<SpendingEntry> {
  final int id;
  final int incomeId;
  final String description;
  final int amountPaise;
  const SpendingEntry({
    required this.id,
    required this.incomeId,
    required this.description,
    required this.amountPaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['income_id'] = Variable<int>(incomeId);
    map['description'] = Variable<String>(description);
    map['amount_paise'] = Variable<int>(amountPaise);
    return map;
  }

  SpendingEntriesCompanion toCompanion(bool nullToAbsent) {
    return SpendingEntriesCompanion(
      id: Value(id),
      incomeId: Value(incomeId),
      description: Value(description),
      amountPaise: Value(amountPaise),
    );
  }

  factory SpendingEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpendingEntry(
      id: serializer.fromJson<int>(json['id']),
      incomeId: serializer.fromJson<int>(json['incomeId']),
      description: serializer.fromJson<String>(json['description']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'incomeId': serializer.toJson<int>(incomeId),
      'description': serializer.toJson<String>(description),
      'amountPaise': serializer.toJson<int>(amountPaise),
    };
  }

  SpendingEntry copyWith({
    int? id,
    int? incomeId,
    String? description,
    int? amountPaise,
  }) => SpendingEntry(
    id: id ?? this.id,
    incomeId: incomeId ?? this.incomeId,
    description: description ?? this.description,
    amountPaise: amountPaise ?? this.amountPaise,
  );
  SpendingEntry copyWithCompanion(SpendingEntriesCompanion data) {
    return SpendingEntry(
      id: data.id.present ? data.id.value : this.id,
      incomeId: data.incomeId.present ? data.incomeId.value : this.incomeId,
      description: data.description.present
          ? data.description.value
          : this.description,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpendingEntry(')
          ..write('id: $id, ')
          ..write('incomeId: $incomeId, ')
          ..write('description: $description, ')
          ..write('amountPaise: $amountPaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, incomeId, description, amountPaise);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpendingEntry &&
          other.id == this.id &&
          other.incomeId == this.incomeId &&
          other.description == this.description &&
          other.amountPaise == this.amountPaise);
}

class SpendingEntriesCompanion extends UpdateCompanion<SpendingEntry> {
  final Value<int> id;
  final Value<int> incomeId;
  final Value<String> description;
  final Value<int> amountPaise;
  const SpendingEntriesCompanion({
    this.id = const Value.absent(),
    this.incomeId = const Value.absent(),
    this.description = const Value.absent(),
    this.amountPaise = const Value.absent(),
  });
  SpendingEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int incomeId,
    required String description,
    required int amountPaise,
  }) : incomeId = Value(incomeId),
       description = Value(description),
       amountPaise = Value(amountPaise);
  static Insertable<SpendingEntry> custom({
    Expression<int>? id,
    Expression<int>? incomeId,
    Expression<String>? description,
    Expression<int>? amountPaise,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (incomeId != null) 'income_id': incomeId,
      if (description != null) 'description': description,
      if (amountPaise != null) 'amount_paise': amountPaise,
    });
  }

  SpendingEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? incomeId,
    Value<String>? description,
    Value<int>? amountPaise,
  }) {
    return SpendingEntriesCompanion(
      id: id ?? this.id,
      incomeId: incomeId ?? this.incomeId,
      description: description ?? this.description,
      amountPaise: amountPaise ?? this.amountPaise,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (incomeId.present) {
      map['income_id'] = Variable<int>(incomeId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpendingEntriesCompanion(')
          ..write('id: $id, ')
          ..write('incomeId: $incomeId, ')
          ..write('description: $description, ')
          ..write('amountPaise: $amountPaise')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AchievementsTable achievements = $AchievementsTable(this);
  late final $BirthdaysTable birthdays = $BirthdaysTable(this);
  late final $BikesTable bikes = $BikesTable(this);
  late final $BikeServiceRecordsTable bikeServiceRecords =
      $BikeServiceRecordsTable(this);
  late final $BikeExpensesTable bikeExpenses = $BikeExpensesTable(this);
  late final $LessonsTable lessons = $LessonsTable(this);
  late final $IncomeRecordsTable incomeRecords = $IncomeRecordsTable(this);
  late final $SpendingEntriesTable spendingEntries = $SpendingEntriesTable(
    this,
  );
  late final AchievementsDao achievementsDao = AchievementsDao(
    this as AppDatabase,
  );
  late final BirthdaysDao birthdaysDao = BirthdaysDao(this as AppDatabase);
  late final BikesDao bikesDao = BikesDao(this as AppDatabase);
  late final BikeServiceRecordsDao bikeServiceRecordsDao =
      BikeServiceRecordsDao(this as AppDatabase);
  late final BikeExpensesDao bikeExpensesDao = BikeExpensesDao(
    this as AppDatabase,
  );
  late final LessonsDao lessonsDao = LessonsDao(this as AppDatabase);
  late final IncomeRecordsDao incomeRecordsDao = IncomeRecordsDao(
    this as AppDatabase,
  );
  late final SpendingEntriesDao spendingEntriesDao = SpendingEntriesDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    achievements,
    birthdays,
    bikes,
    bikeServiceRecords,
    bikeExpenses,
    lessons,
    incomeRecords,
    spendingEntries,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bikes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bike_service_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bikes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bike_expenses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'income_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('spending_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AchievementsTableCreateCompanionBuilder =
    AchievementsCompanion Function({
      Value<int> id,
      required String title,
      Value<String?> description,
      Value<String?> link,
      required DateTime date,
    });
typedef $$AchievementsTableUpdateCompanionBuilder =
    AchievementsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> description,
      Value<String?> link,
      Value<DateTime> date,
    });

class $$AchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get link =>
      $composableBuilder(column: $table.link, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$AchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AchievementsTable,
          Achievement,
          $$AchievementsTableFilterComposer,
          $$AchievementsTableOrderingComposer,
          $$AchievementsTableAnnotationComposer,
          $$AchievementsTableCreateCompanionBuilder,
          $$AchievementsTableUpdateCompanionBuilder,
          (
            Achievement,
            BaseReferences<_$AppDatabase, $AchievementsTable, Achievement>,
          ),
          Achievement,
          PrefetchHooks Function()
        > {
  $$AchievementsTableTableManager(_$AppDatabase db, $AchievementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> link = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
              }) => AchievementsCompanion(
                id: id,
                title: title,
                description: description,
                link: link,
                date: date,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> link = const Value.absent(),
                required DateTime date,
              }) => AchievementsCompanion.insert(
                id: id,
                title: title,
                description: description,
                link: link,
                date: date,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AchievementsTable, Achievement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AchievementsTable,
                    Achievement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AchievementsTable,
      Achievement,
      $$AchievementsTableFilterComposer,
      $$AchievementsTableOrderingComposer,
      $$AchievementsTableAnnotationComposer,
      $$AchievementsTableCreateCompanionBuilder,
      $$AchievementsTableUpdateCompanionBuilder,
      (
        Achievement,
        BaseReferences<_$AppDatabase, $AchievementsTable, Achievement>,
      ),
      Achievement,
      PrefetchHooks Function()
    >;
typedef $$BirthdaysTableCreateCompanionBuilder =
    BirthdaysCompanion Function({
      Value<int> id,
      required String name,
      required DateTime dateOfBirth,
      Value<String?> phone,
      Value<String?> category,
      Value<String?> notes,
      Value<bool> birthdayReminder,
      Value<bool> dayBeforeReminder,
    });
typedef $$BirthdaysTableUpdateCompanionBuilder =
    BirthdaysCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> dateOfBirth,
      Value<String?> phone,
      Value<String?> category,
      Value<String?> notes,
      Value<bool> birthdayReminder,
      Value<bool> dayBeforeReminder,
    });

class $$BirthdaysTableFilterComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get birthdayReminder => $composableBuilder(
    column: $table.birthdayReminder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dayBeforeReminder => $composableBuilder(
    column: $table.dayBeforeReminder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BirthdaysTableOrderingComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get birthdayReminder => $composableBuilder(
    column: $table.birthdayReminder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dayBeforeReminder => $composableBuilder(
    column: $table.dayBeforeReminder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BirthdaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get birthdayReminder => $composableBuilder(
    column: $table.birthdayReminder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dayBeforeReminder => $composableBuilder(
    column: $table.dayBeforeReminder,
    builder: (column) => column,
  );
}

class $$BirthdaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BirthdaysTable,
          Birthday,
          $$BirthdaysTableFilterComposer,
          $$BirthdaysTableOrderingComposer,
          $$BirthdaysTableAnnotationComposer,
          $$BirthdaysTableCreateCompanionBuilder,
          $$BirthdaysTableUpdateCompanionBuilder,
          (Birthday, BaseReferences<_$AppDatabase, $BirthdaysTable, Birthday>),
          Birthday,
          PrefetchHooks Function()
        > {
  $$BirthdaysTableTableManager(_$AppDatabase db, $BirthdaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirthdaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirthdaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirthdaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> dateOfBirth = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> birthdayReminder = const Value.absent(),
                Value<bool> dayBeforeReminder = const Value.absent(),
              }) => BirthdaysCompanion(
                id: id,
                name: name,
                dateOfBirth: dateOfBirth,
                phone: phone,
                category: category,
                notes: notes,
                birthdayReminder: birthdayReminder,
                dayBeforeReminder: dayBeforeReminder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime dateOfBirth,
                Value<String?> phone = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> birthdayReminder = const Value.absent(),
                Value<bool> dayBeforeReminder = const Value.absent(),
              }) => BirthdaysCompanion.insert(
                id: id,
                name: name,
                dateOfBirth: dateOfBirth,
                phone: phone,
                category: category,
                notes: notes,
                birthdayReminder: birthdayReminder,
                dayBeforeReminder: dayBeforeReminder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BirthdaysTable, Birthday>(table),
                  BaseReferences<_$AppDatabase, $BirthdaysTable, Birthday>(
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

typedef $$BirthdaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BirthdaysTable,
      Birthday,
      $$BirthdaysTableFilterComposer,
      $$BirthdaysTableOrderingComposer,
      $$BirthdaysTableAnnotationComposer,
      $$BirthdaysTableCreateCompanionBuilder,
      $$BirthdaysTableUpdateCompanionBuilder,
      (Birthday, BaseReferences<_$AppDatabase, $BirthdaysTable, Birthday>),
      Birthday,
      PrefetchHooks Function()
    >;
typedef $$BikesTableCreateCompanionBuilder =
    BikesCompanion Function({
      Value<int> id,
      required String brand,
      required String model,
      Value<String?> color,
      Value<int?> manufacturingYear,
      Value<String?> registrationNumber,
      Value<DateTime?> purchaseDate,
      Value<DateTime?> insuranceExpiry,
      Value<DateTime?> pucExpiry,
    });
typedef $$BikesTableUpdateCompanionBuilder =
    BikesCompanion Function({
      Value<int> id,
      Value<String> brand,
      Value<String> model,
      Value<String?> color,
      Value<int?> manufacturingYear,
      Value<String?> registrationNumber,
      Value<DateTime?> purchaseDate,
      Value<DateTime?> insuranceExpiry,
      Value<DateTime?> pucExpiry,
    });

final class $$BikesTableReferences
    extends BaseReferences<_$AppDatabase, $BikesTable, Bike> {
  $$BikesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BikeServiceRecordsTable, List<BikeServiceRecord>>
  _bikeServiceRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.bikeServiceRecords,
        aliasName: 'bikes__id__bike_service_records__bike_id',
      );

  $$BikeServiceRecordsTableProcessedTableManager get bikeServiceRecordsRefs {
    final manager = $$BikeServiceRecordsTableTableManager(
      $_db,
      $_db.bikeServiceRecords,
    ).filter((f) => f.bikeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _bikeServiceRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BikeExpensesTable, List<BikeExpense>>
  _bikeExpensesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.bikeExpenses,
    aliasName: 'bikes__id__bike_expenses__bike_id',
  );

  $$BikeExpensesTableProcessedTableManager get bikeExpensesRefs {
    final manager = $$BikeExpensesTableTableManager(
      $_db,
      $_db.bikeExpenses,
    ).filter((f) => f.bikeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bikeExpensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BikesTableFilterComposer extends Composer<_$AppDatabase, $BikesTable> {
  $$BikesTableFilterComposer({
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

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manufacturingYear => $composableBuilder(
    column: $table.manufacturingYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get insuranceExpiry => $composableBuilder(
    column: $table.insuranceExpiry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pucExpiry => $composableBuilder(
    column: $table.pucExpiry,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> bikeServiceRecordsRefs(
    Expression<bool> Function($$BikeServiceRecordsTableFilterComposer f) f,
  ) {
    final $$BikeServiceRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bikeServiceRecords,
      getReferencedColumn: (t) => t.bikeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikeServiceRecordsTableFilterComposer(
            $db: $db,
            $table: $db.bikeServiceRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> bikeExpensesRefs(
    Expression<bool> Function($$BikeExpensesTableFilterComposer f) f,
  ) {
    final $$BikeExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bikeExpenses,
      getReferencedColumn: (t) => t.bikeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikeExpensesTableFilterComposer(
            $db: $db,
            $table: $db.bikeExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BikesTableOrderingComposer
    extends Composer<_$AppDatabase, $BikesTable> {
  $$BikesTableOrderingComposer({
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

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manufacturingYear => $composableBuilder(
    column: $table.manufacturingYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get insuranceExpiry => $composableBuilder(
    column: $table.insuranceExpiry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pucExpiry => $composableBuilder(
    column: $table.pucExpiry,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BikesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BikesTable> {
  $$BikesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get manufacturingYear => $composableBuilder(
    column: $table.manufacturingYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get insuranceExpiry => $composableBuilder(
    column: $table.insuranceExpiry,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pucExpiry =>
      $composableBuilder(column: $table.pucExpiry, builder: (column) => column);

  Expression<T> bikeServiceRecordsRefs<T extends Object>(
    Expression<T> Function($$BikeServiceRecordsTableAnnotationComposer a) f,
  ) {
    final $$BikeServiceRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.bikeServiceRecords,
          getReferencedColumn: (t) => t.bikeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BikeServiceRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.bikeServiceRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> bikeExpensesRefs<T extends Object>(
    Expression<T> Function($$BikeExpensesTableAnnotationComposer a) f,
  ) {
    final $$BikeExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bikeExpenses,
      getReferencedColumn: (t) => t.bikeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikeExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.bikeExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BikesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BikesTable,
          Bike,
          $$BikesTableFilterComposer,
          $$BikesTableOrderingComposer,
          $$BikesTableAnnotationComposer,
          $$BikesTableCreateCompanionBuilder,
          $$BikesTableUpdateCompanionBuilder,
          (Bike, $$BikesTableReferences),
          Bike,
          PrefetchHooks Function({
            bool bikeServiceRecordsRefs,
            bool bikeExpensesRefs,
          })
        > {
  $$BikesTableTableManager(_$AppDatabase db, $BikesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BikesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BikesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BikesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<int?> manufacturingYear = const Value.absent(),
                Value<String?> registrationNumber = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<DateTime?> insuranceExpiry = const Value.absent(),
                Value<DateTime?> pucExpiry = const Value.absent(),
              }) => BikesCompanion(
                id: id,
                brand: brand,
                model: model,
                color: color,
                manufacturingYear: manufacturingYear,
                registrationNumber: registrationNumber,
                purchaseDate: purchaseDate,
                insuranceExpiry: insuranceExpiry,
                pucExpiry: pucExpiry,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String brand,
                required String model,
                Value<String?> color = const Value.absent(),
                Value<int?> manufacturingYear = const Value.absent(),
                Value<String?> registrationNumber = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<DateTime?> insuranceExpiry = const Value.absent(),
                Value<DateTime?> pucExpiry = const Value.absent(),
              }) => BikesCompanion.insert(
                id: id,
                brand: brand,
                model: model,
                color: color,
                manufacturingYear: manufacturingYear,
                registrationNumber: registrationNumber,
                purchaseDate: purchaseDate,
                insuranceExpiry: insuranceExpiry,
                pucExpiry: pucExpiry,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BikesTable, Bike>(table),
                  $$BikesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({bikeServiceRecordsRefs = false, bikeExpensesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (bikeServiceRecordsRefs) db.bikeServiceRecords,
                    if (bikeExpensesRefs) db.bikeExpenses,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (bikeServiceRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Bike,
                          $BikesTable,
                          BikeServiceRecord,
                          $BikeServiceRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BikesTableReferences
                              ._bikeServiceRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BikesTableReferences(
                                db,
                                table,
                                p0,
                              ).bikeServiceRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bike_id',
                          typedResults: items,
                        ),
                      if (bikeExpensesRefs)
                        await $_getPrefetchedDataByColumns<
                          Bike,
                          $BikesTable,
                          BikeExpense,
                          $BikeExpensesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BikesTableReferences
                              ._bikeExpensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BikesTableReferences(
                                db,
                                table,
                                p0,
                              ).bikeExpensesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bike_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BikesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BikesTable,
      Bike,
      $$BikesTableFilterComposer,
      $$BikesTableOrderingComposer,
      $$BikesTableAnnotationComposer,
      $$BikesTableCreateCompanionBuilder,
      $$BikesTableUpdateCompanionBuilder,
      (Bike, $$BikesTableReferences),
      Bike,
      PrefetchHooks Function({
        bool bikeServiceRecordsRefs,
        bool bikeExpensesRefs,
      })
    >;
typedef $$BikeServiceRecordsTableCreateCompanionBuilder =
    BikeServiceRecordsCompanion Function({
      Value<int> id,
      required int bikeId,
      required String workPerformed,
      required DateTime serviceDate,
      Value<int?> odometerReading,
      Value<double?> amount,
      Value<DateTime?> nextDueDate,
      Value<String?> notes,
    });
typedef $$BikeServiceRecordsTableUpdateCompanionBuilder =
    BikeServiceRecordsCompanion Function({
      Value<int> id,
      Value<int> bikeId,
      Value<String> workPerformed,
      Value<DateTime> serviceDate,
      Value<int?> odometerReading,
      Value<double?> amount,
      Value<DateTime?> nextDueDate,
      Value<String?> notes,
    });

final class $$BikeServiceRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BikeServiceRecordsTable,
          BikeServiceRecord
        > {
  $$BikeServiceRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BikesTable _bikeIdTable(_$AppDatabase db) =>
      db.bikes.createAlias('bike_service_records__bike_id__bikes__id');

  $$BikesTableProcessedTableManager get bikeId {
    final $_column = $_itemColumn<int>('bike_id')!;

    final manager = $$BikesTableTableManager(
      $_db,
      $_db.bikes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bikeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BikeServiceRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BikeServiceRecordsTable> {
  $$BikeServiceRecordsTableFilterComposer({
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

  ColumnFilters<String> get workPerformed => $composableBuilder(
    column: $table.workPerformed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$BikesTableFilterComposer get bikeId {
    final $$BikesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableFilterComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeServiceRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BikeServiceRecordsTable> {
  $$BikeServiceRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get workPerformed => $composableBuilder(
    column: $table.workPerformed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$BikesTableOrderingComposer get bikeId {
    final $$BikesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableOrderingComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeServiceRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BikeServiceRecordsTable> {
  $$BikeServiceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workPerformed => $composableBuilder(
    column: $table.workPerformed,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$BikesTableAnnotationComposer get bikeId {
    final $$BikesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableAnnotationComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeServiceRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BikeServiceRecordsTable,
          BikeServiceRecord,
          $$BikeServiceRecordsTableFilterComposer,
          $$BikeServiceRecordsTableOrderingComposer,
          $$BikeServiceRecordsTableAnnotationComposer,
          $$BikeServiceRecordsTableCreateCompanionBuilder,
          $$BikeServiceRecordsTableUpdateCompanionBuilder,
          (BikeServiceRecord, $$BikeServiceRecordsTableReferences),
          BikeServiceRecord,
          PrefetchHooks Function({bool bikeId})
        > {
  $$BikeServiceRecordsTableTableManager(
    _$AppDatabase db,
    $BikeServiceRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BikeServiceRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BikeServiceRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BikeServiceRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bikeId = const Value.absent(),
                Value<String> workPerformed = const Value.absent(),
                Value<DateTime> serviceDate = const Value.absent(),
                Value<int?> odometerReading = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BikeServiceRecordsCompanion(
                id: id,
                bikeId: bikeId,
                workPerformed: workPerformed,
                serviceDate: serviceDate,
                odometerReading: odometerReading,
                amount: amount,
                nextDueDate: nextDueDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bikeId,
                required String workPerformed,
                required DateTime serviceDate,
                Value<int?> odometerReading = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BikeServiceRecordsCompanion.insert(
                id: id,
                bikeId: bikeId,
                workPerformed: workPerformed,
                serviceDate: serviceDate,
                odometerReading: odometerReading,
                amount: amount,
                nextDueDate: nextDueDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BikeServiceRecordsTable, BikeServiceRecord>(
                    table,
                  ),
                  $$BikeServiceRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bikeId = false}) {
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
                    if (bikeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bikeId,
                                referencedTable:
                                    $$BikeServiceRecordsTableReferences
                                        ._bikeIdTable(db),
                                referencedColumn:
                                    $$BikeServiceRecordsTableReferences
                                        ._bikeIdTable(db)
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

typedef $$BikeServiceRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BikeServiceRecordsTable,
      BikeServiceRecord,
      $$BikeServiceRecordsTableFilterComposer,
      $$BikeServiceRecordsTableOrderingComposer,
      $$BikeServiceRecordsTableAnnotationComposer,
      $$BikeServiceRecordsTableCreateCompanionBuilder,
      $$BikeServiceRecordsTableUpdateCompanionBuilder,
      (BikeServiceRecord, $$BikeServiceRecordsTableReferences),
      BikeServiceRecord,
      PrefetchHooks Function({bool bikeId})
    >;
typedef $$BikeExpensesTableCreateCompanionBuilder =
    BikeExpensesCompanion Function({
      Value<int> id,
      required int bikeId,
      required String category,
      required String description,
      required double amount,
      required DateTime expenseDate,
      Value<int?> odometerReading,
      Value<String?> notes,
    });
typedef $$BikeExpensesTableUpdateCompanionBuilder =
    BikeExpensesCompanion Function({
      Value<int> id,
      Value<int> bikeId,
      Value<String> category,
      Value<String> description,
      Value<double> amount,
      Value<DateTime> expenseDate,
      Value<int?> odometerReading,
      Value<String?> notes,
    });

final class $$BikeExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $BikeExpensesTable, BikeExpense> {
  $$BikeExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BikesTable _bikeIdTable(_$AppDatabase db) =>
      db.bikes.createAlias('bike_expenses__bike_id__bikes__id');

  $$BikesTableProcessedTableManager get bikeId {
    final $_column = $_itemColumn<int>('bike_id')!;

    final manager = $$BikesTableTableManager(
      $_db,
      $_db.bikes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bikeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BikeExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $BikeExpensesTable> {
  $$BikeExpensesTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$BikesTableFilterComposer get bikeId {
    final $$BikesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableFilterComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $BikeExpensesTable> {
  $$BikeExpensesTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$BikesTableOrderingComposer get bikeId {
    final $$BikesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableOrderingComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BikeExpensesTable> {
  $$BikeExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerReading => $composableBuilder(
    column: $table.odometerReading,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$BikesTableAnnotationComposer get bikeId {
    final $$BikesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bikeId,
      referencedTable: $db.bikes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BikesTableAnnotationComposer(
            $db: $db,
            $table: $db.bikes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BikeExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BikeExpensesTable,
          BikeExpense,
          $$BikeExpensesTableFilterComposer,
          $$BikeExpensesTableOrderingComposer,
          $$BikeExpensesTableAnnotationComposer,
          $$BikeExpensesTableCreateCompanionBuilder,
          $$BikeExpensesTableUpdateCompanionBuilder,
          (BikeExpense, $$BikeExpensesTableReferences),
          BikeExpense,
          PrefetchHooks Function({bool bikeId})
        > {
  $$BikeExpensesTableTableManager(_$AppDatabase db, $BikeExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BikeExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BikeExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BikeExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bikeId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> expenseDate = const Value.absent(),
                Value<int?> odometerReading = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BikeExpensesCompanion(
                id: id,
                bikeId: bikeId,
                category: category,
                description: description,
                amount: amount,
                expenseDate: expenseDate,
                odometerReading: odometerReading,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bikeId,
                required String category,
                required String description,
                required double amount,
                required DateTime expenseDate,
                Value<int?> odometerReading = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BikeExpensesCompanion.insert(
                id: id,
                bikeId: bikeId,
                category: category,
                description: description,
                amount: amount,
                expenseDate: expenseDate,
                odometerReading: odometerReading,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BikeExpensesTable, BikeExpense>(table),
                  $$BikeExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bikeId = false}) {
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
                    if (bikeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bikeId,
                                referencedTable: $$BikeExpensesTableReferences
                                    ._bikeIdTable(db),
                                referencedColumn: $$BikeExpensesTableReferences
                                    ._bikeIdTable(db)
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

typedef $$BikeExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BikeExpensesTable,
      BikeExpense,
      $$BikeExpensesTableFilterComposer,
      $$BikeExpensesTableOrderingComposer,
      $$BikeExpensesTableAnnotationComposer,
      $$BikeExpensesTableCreateCompanionBuilder,
      $$BikeExpensesTableUpdateCompanionBuilder,
      (BikeExpense, $$BikeExpensesTableReferences),
      BikeExpense,
      PrefetchHooks Function({bool bikeId})
    >;
typedef $$LessonsTableCreateCompanionBuilder =
    LessonsCompanion Function({
      Value<int> id,
      required String title,
      required String content,
      required DateTime date,
    });
typedef $$LessonsTableUpdateCompanionBuilder =
    LessonsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> content,
      Value<DateTime> date,
    });

class $$LessonsTableFilterComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LessonsTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LessonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableAnnotationComposer({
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

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$LessonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonsTable,
          Lesson,
          $$LessonsTableFilterComposer,
          $$LessonsTableOrderingComposer,
          $$LessonsTableAnnotationComposer,
          $$LessonsTableCreateCompanionBuilder,
          $$LessonsTableUpdateCompanionBuilder,
          (Lesson, BaseReferences<_$AppDatabase, $LessonsTable, Lesson>),
          Lesson,
          PrefetchHooks Function()
        > {
  $$LessonsTableTableManager(_$AppDatabase db, $LessonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
              }) => LessonsCompanion(
                id: id,
                title: title,
                content: content,
                date: date,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String content,
                required DateTime date,
              }) => LessonsCompanion.insert(
                id: id,
                title: title,
                content: content,
                date: date,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonsTable, Lesson>(table),
                  BaseReferences<_$AppDatabase, $LessonsTable, Lesson>(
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

typedef $$LessonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonsTable,
      Lesson,
      $$LessonsTableFilterComposer,
      $$LessonsTableOrderingComposer,
      $$LessonsTableAnnotationComposer,
      $$LessonsTableCreateCompanionBuilder,
      $$LessonsTableUpdateCompanionBuilder,
      (Lesson, BaseReferences<_$AppDatabase, $LessonsTable, Lesson>),
      Lesson,
      PrefetchHooks Function()
    >;
typedef $$IncomeRecordsTableCreateCompanionBuilder =
    IncomeRecordsCompanion Function({
      Value<int> id,
      required String type,
      required String title,
      required int amountPaise,
      required DateTime date,
    });
typedef $$IncomeRecordsTableUpdateCompanionBuilder =
    IncomeRecordsCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String> title,
      Value<int> amountPaise,
      Value<DateTime> date,
    });

final class $$IncomeRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $IncomeRecordsTable, IncomeRecord> {
  $$IncomeRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SpendingEntriesTable, List<SpendingEntry>>
  _spendingEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.spendingEntries,
    aliasName: 'income_records__id__spending_entries__income_id',
  );

  $$SpendingEntriesTableProcessedTableManager get spendingEntriesRefs {
    final manager = $$SpendingEntriesTableTableManager(
      $_db,
      $_db.spendingEntries,
    ).filter((f) => f.incomeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _spendingEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IncomeRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $IncomeRecordsTable> {
  $$IncomeRecordsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> spendingEntriesRefs(
    Expression<bool> Function($$SpendingEntriesTableFilterComposer f) f,
  ) {
    final $$SpendingEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.spendingEntries,
      getReferencedColumn: (t) => t.incomeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpendingEntriesTableFilterComposer(
            $db: $db,
            $table: $db.spendingEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IncomeRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $IncomeRecordsTable> {
  $$IncomeRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IncomeRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncomeRecordsTable> {
  $$IncomeRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  Expression<T> spendingEntriesRefs<T extends Object>(
    Expression<T> Function($$SpendingEntriesTableAnnotationComposer a) f,
  ) {
    final $$SpendingEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.spendingEntries,
      getReferencedColumn: (t) => t.incomeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpendingEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.spendingEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IncomeRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IncomeRecordsTable,
          IncomeRecord,
          $$IncomeRecordsTableFilterComposer,
          $$IncomeRecordsTableOrderingComposer,
          $$IncomeRecordsTableAnnotationComposer,
          $$IncomeRecordsTableCreateCompanionBuilder,
          $$IncomeRecordsTableUpdateCompanionBuilder,
          (IncomeRecord, $$IncomeRecordsTableReferences),
          IncomeRecord,
          PrefetchHooks Function({bool spendingEntriesRefs})
        > {
  $$IncomeRecordsTableTableManager(_$AppDatabase db, $IncomeRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncomeRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncomeRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncomeRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
              }) => IncomeRecordsCompanion(
                id: id,
                type: type,
                title: title,
                amountPaise: amountPaise,
                date: date,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                required String title,
                required int amountPaise,
                required DateTime date,
              }) => IncomeRecordsCompanion.insert(
                id: id,
                type: type,
                title: title,
                amountPaise: amountPaise,
                date: date,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IncomeRecordsTable, IncomeRecord>(table),
                  $$IncomeRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({spendingEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (spendingEntriesRefs) db.spendingEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (spendingEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      IncomeRecord,
                      $IncomeRecordsTable,
                      SpendingEntry,
                      $SpendingEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$IncomeRecordsTableReferences
                          ._spendingEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IncomeRecordsTableReferences(
                            db,
                            table,
                            p0,
                          ).spendingEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'income_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IncomeRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IncomeRecordsTable,
      IncomeRecord,
      $$IncomeRecordsTableFilterComposer,
      $$IncomeRecordsTableOrderingComposer,
      $$IncomeRecordsTableAnnotationComposer,
      $$IncomeRecordsTableCreateCompanionBuilder,
      $$IncomeRecordsTableUpdateCompanionBuilder,
      (IncomeRecord, $$IncomeRecordsTableReferences),
      IncomeRecord,
      PrefetchHooks Function({bool spendingEntriesRefs})
    >;
typedef $$SpendingEntriesTableCreateCompanionBuilder =
    SpendingEntriesCompanion Function({
      Value<int> id,
      required int incomeId,
      required String description,
      required int amountPaise,
    });
typedef $$SpendingEntriesTableUpdateCompanionBuilder =
    SpendingEntriesCompanion Function({
      Value<int> id,
      Value<int> incomeId,
      Value<String> description,
      Value<int> amountPaise,
    });

final class $$SpendingEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $SpendingEntriesTable, SpendingEntry> {
  $$SpendingEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IncomeRecordsTable _incomeIdTable(_$AppDatabase db) => db
      .incomeRecords
      .createAlias('spending_entries__income_id__income_records__id');

  $$IncomeRecordsTableProcessedTableManager get incomeId {
    final $_column = $_itemColumn<int>('income_id')!;

    final manager = $$IncomeRecordsTableTableManager(
      $_db,
      $_db.incomeRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_incomeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SpendingEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SpendingEntriesTable> {
  $$SpendingEntriesTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  $$IncomeRecordsTableFilterComposer get incomeId {
    final $$IncomeRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incomeId,
      referencedTable: $db.incomeRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IncomeRecordsTableFilterComposer(
            $db: $db,
            $table: $db.incomeRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpendingEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SpendingEntriesTable> {
  $$SpendingEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  $$IncomeRecordsTableOrderingComposer get incomeId {
    final $$IncomeRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incomeId,
      referencedTable: $db.incomeRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IncomeRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.incomeRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpendingEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpendingEntriesTable> {
  $$SpendingEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  $$IncomeRecordsTableAnnotationComposer get incomeId {
    final $$IncomeRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incomeId,
      referencedTable: $db.incomeRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IncomeRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.incomeRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpendingEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpendingEntriesTable,
          SpendingEntry,
          $$SpendingEntriesTableFilterComposer,
          $$SpendingEntriesTableOrderingComposer,
          $$SpendingEntriesTableAnnotationComposer,
          $$SpendingEntriesTableCreateCompanionBuilder,
          $$SpendingEntriesTableUpdateCompanionBuilder,
          (SpendingEntry, $$SpendingEntriesTableReferences),
          SpendingEntry,
          PrefetchHooks Function({bool incomeId})
        > {
  $$SpendingEntriesTableTableManager(
    _$AppDatabase db,
    $SpendingEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpendingEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpendingEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpendingEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> incomeId = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
              }) => SpendingEntriesCompanion(
                id: id,
                incomeId: incomeId,
                description: description,
                amountPaise: amountPaise,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int incomeId,
                required String description,
                required int amountPaise,
              }) => SpendingEntriesCompanion.insert(
                id: id,
                incomeId: incomeId,
                description: description,
                amountPaise: amountPaise,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpendingEntriesTable, SpendingEntry>(table),
                  $$SpendingEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({incomeId = false}) {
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
                    if (incomeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.incomeId,
                                referencedTable:
                                    $$SpendingEntriesTableReferences
                                        ._incomeIdTable(db),
                                referencedColumn:
                                    $$SpendingEntriesTableReferences
                                        ._incomeIdTable(db)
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

typedef $$SpendingEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpendingEntriesTable,
      SpendingEntry,
      $$SpendingEntriesTableFilterComposer,
      $$SpendingEntriesTableOrderingComposer,
      $$SpendingEntriesTableAnnotationComposer,
      $$SpendingEntriesTableCreateCompanionBuilder,
      $$SpendingEntriesTableUpdateCompanionBuilder,
      (SpendingEntry, $$SpendingEntriesTableReferences),
      SpendingEntry,
      PrefetchHooks Function({bool incomeId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AchievementsTableTableManager get achievements =>
      $$AchievementsTableTableManager(_db, _db.achievements);
  $$BirthdaysTableTableManager get birthdays =>
      $$BirthdaysTableTableManager(_db, _db.birthdays);
  $$BikesTableTableManager get bikes =>
      $$BikesTableTableManager(_db, _db.bikes);
  $$BikeServiceRecordsTableTableManager get bikeServiceRecords =>
      $$BikeServiceRecordsTableTableManager(_db, _db.bikeServiceRecords);
  $$BikeExpensesTableTableManager get bikeExpenses =>
      $$BikeExpensesTableTableManager(_db, _db.bikeExpenses);
  $$LessonsTableTableManager get lessons =>
      $$LessonsTableTableManager(_db, _db.lessons);
  $$IncomeRecordsTableTableManager get incomeRecords =>
      $$IncomeRecordsTableTableManager(_db, _db.incomeRecords);
  $$SpendingEntriesTableTableManager get spendingEntries =>
      $$SpendingEntriesTableTableManager(_db, _db.spendingEntries);
}
