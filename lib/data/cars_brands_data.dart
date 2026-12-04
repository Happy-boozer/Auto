import 'package:flutter/material.dart';
import '../models/car_brand.dart';

const List<CarBrand> carBrands = [
  CarBrand(
    title: 'Русские',
    shortDescription: 'Надёжные и неприхотливые автомобили',
    fullDescription:
    'Российский автопром: Lada, UAZ, GAZ. Простые в обслуживании, '
        'адаптированы к климату и дорогам.',
    icon: Icons.directions_car,
  ),
  CarBrand(
    title: 'Американцы',
    shortDescription: 'Мощные и комфортабельные машины',
    fullDescription:
    'Ford, Chevrolet, Dodge. Большие двигатели, высокий комфорт, '
        'акцент на дальние поездки.',
    icon: Icons.local_taxi,
  ),
  CarBrand(
    title: 'Японцы',
    shortDescription: 'Экономичные и технологичные авто',
    fullDescription:
    'Toyota, Honda, Nissan. Высокая надёжность, экономичные двигатели, '
        'передовые технологии.',
    icon: Icons.electric_car,
  ),
  CarBrand(
    title: 'Французы',
    shortDescription: 'Стильные и элегантные автомобили',
    fullDescription:
    'Peugeot, Renault, Citroen. Необычный дизайн, комфортная подвеска, '
        'внимание к деталям салона.',
    icon: Icons.airport_shuttle,
  ),
  CarBrand(
    title: 'Немцы',
    shortDescription: 'Качественные и долговечные машины',
    fullDescription:
    'BMW, Mercedes, Audi. Инженерная точность, динамика, '
        'высокое качество сборки.',
    icon: Icons.time_to_leave,
  ),
];