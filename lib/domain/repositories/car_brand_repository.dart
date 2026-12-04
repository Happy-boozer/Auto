import '../../models/car_brand.dart';

abstract class CarBrandRepository {
  Future<List<CarBrand>> getBrands();
  Future<void> seedIfEmpty(List<CarBrand> brands);
  Future<void> addBrand(CarBrand brand);
  Future<void> updateBrand(CarBrand brand);
  Future<void> deleteBrand(int id);
}