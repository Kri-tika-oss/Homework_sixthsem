import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaction_model.dart';

class DatabaseService {
  final String uid;
  DatabaseService({required this.uid});

  final CollectionReference transactionCollection =
      FirebaseFirestore.instance.collection('transactions');

  Future<void> addTransaction(TransactionModel tx) async {
    await transactionCollection.add(tx.toMap());
  }

  Stream<List<TransactionModel>> getTransactions() {
    return transactionCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TransactionModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}
