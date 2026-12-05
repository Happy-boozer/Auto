// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto/data/datasources/car_brand_local_datasource.dart' as _i570;
import 'package:auto/data/local/app_database.dart' as _i818;
import 'package:auto/data/repositories/car_brand_repository_impl.dart' as _i380;
import 'package:auto/domain/repositories/car_brand_repository.dart' as _i664;
import 'package:auto/pages/home/bloc/home_bloc.dart' as _i735;
import 'package:auto/theme/theme_cubit.dart' as _i762;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i762.ThemeCubit>(() => _i762.ThemeCubit());
    gh.lazySingleton<_i818.AppDatabase>(() => _i818.AppDatabase());
    gh.lazySingleton<_i570.CarBrandLocalDataSource>(
      () => _i570.CarBrandLocalDataSource(gh<_i818.AppDatabase>()),
    );
    gh.lazySingleton<_i664.CarBrandRepository>(
      () => _i380.CarBrandRepositoryImpl(gh<_i570.CarBrandLocalDataSource>()),
    );
    gh.factory<_i735.HomeBloc>(
      () => _i735.HomeBloc(gh<_i664.CarBrandRepository>()),
    );
    return this;
  }
}
