part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

// Событие: загрузить список марок
final class LoadHomeDataEvent extends HomeEvent {
  const LoadHomeDataEvent();
}

// Событие: повторить загрузку после ошибки
final class RefreshHomeDataEvent extends HomeEvent {
  const RefreshHomeDataEvent();
}