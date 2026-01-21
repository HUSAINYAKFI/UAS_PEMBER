import 'package:flutter/material.dart';
import 'package:stok_sayur_toko/data/repository.dart';
import 'package:stok_sayur_toko/models/vegetable.dart';

class VegetableProvider extends ChangeNotifier {
  final VegetableRepository _repository = VegetableRepository();
  
  List<Vegetable> _vegetables = [];
  bool _isLoading = false;
  String _error = '';

  List<Vegetable> get vegetables => _vegetables;
  bool get isLoading => _isLoading;
  String get error => _error;

  int get totalItems => _vegetables.length;
  int get totalStock => _vegetables.fold(0, (sum, v) => sum + v.stock);

  Future<void> loadVegetables() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _vegetables = await _repository.getAllVegetables();
      _error = '';
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addVegetable(Vegetable vegetable) async {
    try {
      await _repository.addVegetable(vegetable);
      await loadVegetables();
    } catch (e) {
      _error = 'Gagal menambah sayur: $e';
      notifyListeners();
    }
  }

  Future<void> updateVegetable(Vegetable vegetable) async {
    try {
      await _repository.updateVegetable(vegetable);
      await loadVegetables();
    } catch (e) {
      _error = 'Gagal mengupdate sayur: $e';
      notifyListeners();
    }
  }

  Future<void> deleteVegetable(int id) async {
    try {
      await _repository.deleteVegetable(id);
      await loadVegetables();
    } catch (e) {
      _error = 'Gagal menghapus sayur: $e';
      notifyListeners();
    }
  }

  Future<void> updateStock(int id, int stock) async {
    try {
      await _repository.updateStock(id, stock);
      await loadVegetables();
    } catch (e) {
      _error = 'Gagal mengupdate stok: $e';
      notifyListeners();
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}