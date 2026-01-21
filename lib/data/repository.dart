import 'package:stok_sayur_toko/models/vegetable.dart';
import 'database.dart';

class VegetableRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<int> addVegetable(Vegetable vegetable) async {
    return await _db.insert(vegetable.toMap());
  }

  Future<List<Vegetable>> getAllVegetables() async {
    final list = await _db.queryAll();
    return list.map((map) => Vegetable.fromMap(map)).toList();
  }

  Future<Vegetable?> getVegetable(int id) async {
    final all = await getAllVegetables();
    return all.firstWhere((v) => v.id == id);
  }

  Future<int> updateVegetable(Vegetable vegetable) async {
    return await _db.update(vegetable.toMap());
  }

  Future<int> deleteVegetable(int id) async {
    return await _db.delete(id);
  }

  Future<int> updateStock(int id, int stock) async {
    return await _db.updateStock(id, stock);
  }

  Future<List<Vegetable>> searchVegetables(String query) async {
    final all = await getAllVegetables();
    return all.where((v) => 
      v.name.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  Future<List<Vegetable>> getLowStock(int threshold) async {
    final all = await getAllVegetables();
    return all.where((v) => v.stock <= threshold).toList();
  }

  Future<int> getTotalStock() async {
    return await _db.getTotalStock();
  }
}