class TransactionModel {
  String title;
  double amount;

  TransactionModel({required this.title, required this.amount});

  // Convert to Map (for saving)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
    };
  }

  // Convert back from Map
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      title: map['title'],
      amount: map['amount'],
    );
  }
}
