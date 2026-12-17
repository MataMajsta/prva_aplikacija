import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
part 'baza.g.dart';

/// Tablica zadatci u lokalnoj SQLite bazi.
@DataClassName('ZadatakRed')
class Zadatci extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get naslov => text().withLength(min: 3, max: 200)();
  BoolColumn get zavrsen => boolean().withDefault(const Constant(false))();
  DateTimeColumn get rok => dateTime().nullable()();
}

@DriftDatabase(tables: [Zadatci])
class Baza extends _$Baza {
  /// Bez argumenta otvara datoteku zadatci.sqlite na uređaju;
  /// u testovima se predaje baza u memoriji.
  Baza([QueryExecutor? veza]) : super(veza ?? driftDatabase(name: 'zadatci'));
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(zadatci, zadatci.rok);
      }
    },
  );
}
