import 'package:flutter/material.dart';

class MenuItemModel {
  final String icon;
  final String label;
  final Widget page;

  const MenuItemModel({
    required this.icon,
    required this.label,
    required this.page,
  });
}
