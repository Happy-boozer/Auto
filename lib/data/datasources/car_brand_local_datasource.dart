import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart' show IconData;
import 'package:injectable/injectable.dart';

import '../local/app_database.dart';
import '../../models/car_brand.dart' as domain;

@lazySingleton
class CarBrandLocalDataSource {
  final AppDatabase db;
  CarBrandLocalDataSource(this.db);

  // Возвращаем доменные модели
  Future<List<domain.CarBrand>> fetchAll() async {
    final rows = await db.getAllBrands();
    return rows.map(_toDomain).toList();
  }

  // Принимаем доменные модели
  Future<void> insertAll(List<domain.CarBrand> brands) async {
    await db.batch((batch) {
      batch.insertAll(
        db.carBrands,
        brands.map((b) => CarBrandsCompanion.insert(
          title: b.title,
          shortDescription: b.shortDescription,
          fullDescription: b.fullDescription,
          iconCode: b.icon.codePoint,
        )),
      );
    });
  }

  Future<void> insert(domain.CarBrand brand) async {
    await db.insertBrand(CarBrandsCompanion.insert(
      title: brand.title,
      shortDescription: brand.shortDescription,
      fullDescription: brand.fullDescription,
      iconCode: brand.icon.codePoint,
    ));
  }

  Future<void> update(domain.CarBrand brand, int id) async {
    await (db.update(db.carBrands)..where((t) => t.id.equals(id))).write(
      CarBrandsCompanion(
        title: Value(brand.title),
        shortDescription: Value(brand.shortDescription),
        fullDescription: Value(brand.fullDescription),
        iconCode: Value(brand.icon.codePoint),
      ),
    );
  }

  Future<void> delete(int id) => db.deleteBrand(id);

  // Типизируем параметр Drift-классом CarBrand (data class из app_database.g.dart)
  domain.CarBrand _toDomain(CarBrand row) {
    return domain.CarBrand(
      title: row.title,
      shortDescription: row.shortDescription,
      fullDescription: row.fullDescription,
      // iconCode — int, восстанавливаем IconData
      icon: IconData(row.iconCode, fontFamily: 'MaterialIcons'),
    );
  }
}