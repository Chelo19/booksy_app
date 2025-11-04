import 'package:flutter/material.dart';

Color hexToColor(String hex) {
  return Color(int.parse(hex.replaceAll('#', '0xFF')));
}