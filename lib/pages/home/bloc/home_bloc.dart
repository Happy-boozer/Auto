import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import '../../../cars_brands_data.dart';
import '../../../data/cars_brands_data.dart';
import '../../../domain/repositories/car_brand_repository.dart';
import '../../../models/car_brand.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final CarBrandRepository repository;

  HomeBloc(this.repository) : super(const HomeInitial()) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
    on<RefreshHomeDataEvent>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
      HomeEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(const HomeLoading());
    try {
      await repository.seedIfEmpty(carBrands);
      final brands = await repository.getBrands();
      emit(HomeLoaded(brands));
    } catch (e) {
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}