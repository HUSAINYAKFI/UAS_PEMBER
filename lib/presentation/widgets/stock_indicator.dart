import 'package:flutter/material.dart';
import 'package:stok_sayur_toko/utils/helpers.dart';

class StockIndicator extends StatelessWidget {
  final int stock;

  const StockIndicator({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.circle,
          size: 10,
          color: Helpers.getStockColor(stock),
        ),
        const SizedBox(width: 6),
        Text(
          Helpers.getStockStatus(stock),
          style: TextStyle(
            color: Helpers.getStockColor(stock),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}