import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class LocalStorageService {
  static const String TRANSACTIONS_KEY = 'transactions';

  Future<void> saveTransactions(List<Transaction> transactions) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonList = transactions.map((t) => jsonEncode(t.toMap())).toList();
    await prefs.setStringList(TRANSACTIONS_KEY, jsonList);
  }

  Future<List<Transaction>> loadTransactions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(TRANSACTIONS_KEY);
    if (jsonList == null) return [];
    return jsonList.map((json) => Transaction.fromMap(jsonDecode(json))).toList();
  }
}
import 'package:flutter/material.dart';