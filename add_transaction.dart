final transaction = Transaction(
  title: _titleController.text,
  amount: double.parse(_amountController.text),
  category: _selectedCategory,
  date: _selectedDate,
  type: _selectedType,
  description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
);

// Save to provider
Provider.of<TransactionProvider>(context, listen: false).addTransaction(transaction);
