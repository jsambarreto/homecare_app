import 'package:drift/drift.dart';

mixin SyncMetadataMixin on Table {
  TextColumn get id => text()(); // UUID v4 gerado no app
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  // Controle local: 'synced' | 'pending' | 'error'
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}
