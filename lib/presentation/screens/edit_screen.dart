import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stok_sayur_toko/core/providers/vegetable_provider.dart';
import 'package:stok_sayur_toko/models/vegetable.dart';

class EditScreen extends StatefulWidget {
  final Vegetable vegetable;

  const EditScreen({super.key, required this.vegetable});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.vegetable.name);
    _priceController = TextEditingController(text: widget.vegetable.price.toString());
    _stockController = TextEditingController(text: widget.vegetable.stock.toString());
  }

  void _updateVegetable() {
    final updated = widget.vegetable.copyWith(
      name: _nameController.text,
      price: int.parse(_priceController.text),
      stock: int.parse(_stockController.text),
    );

    context.read<VegetableProvider>().updateVegetable(updated);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data berhasil diperbarui')),
    );
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Sayur'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _updateVegetable,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Current Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Data Saat Ini:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Nama: ${widget.vegetable.name}'),
                    Text('Harga: Rp ${widget.vegetable.price}'),
                    Text('Stok: ${widget.vegetable.stock}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Edit Form
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Sayur',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Harga (Rp)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _stockController,
              decoration: const InputDecoration(
                labelText: 'Stok',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 32),

            // Quick Stock Update
            const Text(
              'Perbarui Stok Cepat:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _updateStock(-1),
                    icon: const Icon(Icons.remove),
                    label: const Text('-1'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[100],
                      foregroundColor: Colors.red,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _updateStock(1),
                    icon: const Icon(Icons.add),
                    label: const Text('+1'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[100],
                      foregroundColor: Colors.green,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _updateStock(5),
                    icon: const Icon(Icons.add),
                    label: const Text('+5'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[100],
                      foregroundColor: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Update Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _updateVegetable,
                icon: const Icon(Icons.update),
                label: const Text('PERBARUI', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateStock(int change) {
    final newStock = widget.vegetable.stock + change;
    if (newStock < 0) return;

    setState(() {
      widget.vegetable.stock = newStock;
      _stockController.text = newStock.toString();
    });

    context.read<VegetableProvider>().updateStock(widget.vegetable.id!, newStock);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }
}