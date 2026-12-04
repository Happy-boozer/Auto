import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

// Таблица марок автомобилей
class CarBrands extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
  IntColumn get iconCode => integer()(); // IconData.codePoint
}

@lazySingleton
@DriftDatabase(tables: [CarBrands])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // CRUD-операции
  Future<List<CarBrand>> getAllBrands() => select(carBrands).get();

  Future<int> insertBrand(CarBrandsCompanion brand) =>
      into(carBrands).insert(brand);

  Future<bool> updateBrand(CarBrand brand) =>
      update(carBrands).replace(brand);

  Future<int> deleteBrand(int id) =>
      (delete(carBrands)..where((t) => t.id.equals(id))).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'cars_brands.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}