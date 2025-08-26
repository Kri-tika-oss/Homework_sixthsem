import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class TransactionService {
  static const String key = "transactions";

  // Save all transactions
  static Future<void> saveTransactions(List<TransactionModel> transactions) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> encoded =
        transactions.map((t) => jsonEncode(t.toMap())).toList();
    await prefs.setStringList(key, encoded);
  }

  // Load all transactions
  static Future<List<TransactionModel>> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? encoded = prefs.getStringList(key);

    if (encoded == null) return [];
    return encoded
        .map((e) => TransactionModel.fromMap(jsonDecode(e)))
        .toList();
  }
}
