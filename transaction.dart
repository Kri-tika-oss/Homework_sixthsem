import 'package:flutter/material.dart';
import '../../models/transaction_model.dart';
import '../../services/transaction_service.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  List<TransactionModel> transactions = [];

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  void _loadTransactions() async {
    var loaded = await TransactionService.loadTransactions();
    setState(() {
      transactions = loaded;
    });
  }

  void _addTransaction(String title, double amount) async {
    setState(() {
      transactions.add(TransactionModel(title: title, amount: amount));
    });
    await TransactionService.saveTransactions(transactions);
  }

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Transactions")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(transactions[index].title),
                  trailing: Text("\$${transactions[index].amount.toStringAsFixed(2)}"),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: amountController,
                  decoration: const InputDecoration(labelText: "Amount"),
                  keyboardType: TextInputType.number,
                ),
                ElevatedButton(
                  onPressed: () {
                    final title = titleController.text;
                    final amount = double.tryParse(amountController.text) ?? 0;
                    if (title.isNotEmpty && amount > 0) {
                      _addTransaction(title, amount);
                      titleController.clear();
                      amountController.clear();
                    }
                  },
                  child: const Text("Add Transaction"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
