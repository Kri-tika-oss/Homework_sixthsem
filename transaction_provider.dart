import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class TransactionProvider with ChangeNotifier {
  List<Transaction> _transactions = [];
  String _selectedCategory = 'All';

  List<Transaction> get transactions => _transactions;
  String get selectedCategory => _selectedCategory;

  TransactionProvider() {
    loadTransactions();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  List<Transaction> get filteredTransactions {
    if (_selectedCategory == 'All') return _transactions;
    return _transactions.where((t) => t.category == _selectedCategory).toList();
  }

  double get totalIncome =>
      _transactions.where((t) => t.type == 'income').fold(0, (sum, t) => sum + t.amount);

  double get totalExpenses =>
      _transactions.where((t) => t.type == 'expense').fold(0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpenses;

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
    saveTransactions();
    notifyListeners();
  }

  void updateTransaction(int index, Transaction transaction) {
    _transactions[index] = transaction;
    saveTransactions();
    notifyListeners();
  }

  void deleteTransaction(int index) {
    _transactions.removeAt(index);
    saveTransactions();
    notifyListeners();
  }

  Future<void> saveTransactions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<S
