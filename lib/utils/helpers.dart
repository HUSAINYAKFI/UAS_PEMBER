import 'package:flutter/material.dart';

class Helpers {
  static String formatCurrency(int amount) {
    return 'Rp ${amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}';
  }

  static Color getStockColor(int stock) {
    if (stock <= 0) return Colors.red;
    if (stock <= 5) return Colors.orange;
    if (stock <= 10) return Colors.amber;
    return Colors.green;
  }

  static String getStockStatus(int stock) {
    if (stock <= 0) return 'HABIS';
    if (stock <= 5) return 'SEDIKIT';
    if (stock <= 10) return 'CUKUP';
    return 'BAIK';
  }
}