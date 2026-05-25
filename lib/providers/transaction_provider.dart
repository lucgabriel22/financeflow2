import 'package:flutter/material.dart';
import '../models/transaction.dart' as model;
import '../services/database_service.dart';

class TransactionProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<model.Transaction> _transactions = [];
  String _userId = '';

  List<model.Transaction> get transactions => _transactions;

  double get totalIncome => _transactions
      .where((t) => t.type == 'income')
      .fold(0, (sum, t) => sum + t.value);

  double get totalExpense => _transactions
      .where((t) => t.type == 'expense')
      .fold(0, (sum, t) => sum + t.value);

  double get balance => totalIncome - totalExpense;

  // Transações do mês atual
  List<model.Transaction> get monthTransactions {
    final now = DateTime.now();
    return _transactions
        .where((t) => t.date.month == now.month && t.date.year == now.year)
        .toList();
  }

  double get monthIncome => monthTransactions
      .where((t) => t.type == 'income')
      .fold(0, (sum, t) => sum + t.value);

  double get monthExpense => monthTransactions
      .where((t) => t.type == 'expense')
      .fold(0, (sum, t) => sum + t.value);

  double get monthBalance => monthIncome - monthExpense;

  // Gastos por categoria no mês
  Map<String, double> get expenseByCategory {
    final Map<String, double> map = {};
    for (var t in monthTransactions.where((t) => t.type == 'expense')) {
      map[t.category] = (map[t.category] ?? 0) + t.value;
    }
    return map;
  }

  Future<void> load(String userId) async {
    _userId = userId;
    _transactions = await _db.getTransactions(userId);
    notifyListeners();
  }

  Future<void> add(model.Transaction t) async {
    await _db.insertTransaction(t, _userId);
    _transactions.insert(0, t);
    notifyListeners();
  }

  Future<void> remove(String id) async {
    await _db.deleteTransaction(id);
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
