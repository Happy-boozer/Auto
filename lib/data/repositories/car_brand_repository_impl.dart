import 'package:injectable/injectable.dart';
import '../../domain/repositories/car_brand_repository.dart';
import '../../models/car_brand.dart';
import '../datasources/car_brand_local_datasource.dart';

@LazySingleton(as: CarBrandRepository)
class CarBrandRepositoryImpl implements CarBrandRepository {
  final CarBrandLocalDataSource localDataSource;
  CarBrandRepositoryImpl(this.localDataSource);

  @override
  Future<List<CarBrand>> getBrands() => localDataSource.fetchAll();

  @override
  Future<void> seedIfEmpty(List<CarBrand> brands) async {
    final existing = await localDataSource.fetchAll();
    if (existing.isEmpty) {
      await localDataSource.insertAll(brands);
    }
  }

  @override
  Future<void> addBrand(CarBrand brand) => localDataSource.insert(brand);

  @override
  Future<void> updateBrand(CarBrand brand) =>
      localDataSource.update(brand, 0 /* id — доработайте */);

  @override
  Future<void> deleteBrand(int id) => localDataSource.delete(id);
}