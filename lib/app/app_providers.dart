import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/items/data/local/drift_database.dart';

// Base de datos global
final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

// Items list
final itemsProvider = StreamProvider((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchItems();
});

// Item por ID
final itemByIdProvider = FutureProvider.family((ref, int id) {
  final db = ref.watch(databaseProvider);
  return db.getItemById(id);
});