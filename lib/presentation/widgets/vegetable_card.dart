import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:stok_sayur_toko/models/vegetable.dart';
import 'package:stok_sayur_toko/utils/helpers.dart';

class VegetableCard extends StatelessWidget {
  final Vegetable vegetable;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const VegetableCard({
    super.key,
    required this.vegetable,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) => onEdit(),
            backgroundColor: Colors.blue,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (context) => onDelete(),
            backgroundColor: Colors.red,
            icon: Icons.delete,
            label: 'Hapus',
          ),
        ],
      ),
      child: Card(
        child: ListTile(
          onTap: onTap,
          leading: CircleAvatar(
            backgroundColor: Helpers.getStockColor(vegetable.stock).withOpacity(0.2),
            child: Text(
              vegetable.name[0].toUpperCase(),
              style: TextStyle(
                color: Helpers.getStockColor(vegetable.stock),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            vegetable.name,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(Helpers.formatCurrency(vegetable.price)),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Helpers.getStockColor(vegetable.stock).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Helpers.getStockColor(vegetable.stock),
                    width: 1,
                  ),
                ),
                child: Text(
                  '${vegetable.stock} pcs',
                  style: TextStyle(
                    color: Helpers.getStockColor(vegetable.stock),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}