import 'package:flutter/material.dart';

class CarBrand {
  final String title;
  final String shortDescription;
  final String fullDescription;
  final IconData icon;

  const CarBrand({
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.icon,
  });
}