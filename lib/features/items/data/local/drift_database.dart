import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'drift_database.g.dart';

// Tabla
class Items extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// Conexion
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app_db.sqlite'));
    return NativeDatabase(file, logStatements: true);
  });
}

// ------------ BASE DE DATOS ------------
@DriftDatabase(tables: [Items])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // Trigger de la migración
  @override
  int get schemaVersion => 2;

  // Migración
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },

    onUpgrade: (m, from, to) async {
      if (from == 1) {
        await m.addColumn(items, items.createdAt as GeneratedColumn<Object>);
      }
    },

    beforeOpen: (details) async {
      //Logs
      if (details.hadUpgrade) {
        print('Migración ejecutada: ${details.versionNow}');
      }
    },
  );

  // CRUD
  Future<List<Item>> getItems() => select(items).get();

  Future<int> insertItem(ItemsCompanion entry) =>
      into(items).insert(entry);

  Future<Item?> getItemById(int id) =>
      (select(items)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<int> deleteItem(int id) =>
      (delete(items)..where((tbl) => tbl.id.equals(id))).go();
  Stream<List<Item>> watchItems() =>
      select(items).watch();
}