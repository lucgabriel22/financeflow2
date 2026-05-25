class Transaction {
  final String id;
  final String title;
  final double value;
  final String category;
  final DateTime date;
  final String type; // 'income' ou 'expense'

  Transaction({
    required this.id,
    required this.title,
    required this.value,
    required this.category,
    required this.date,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'value': value,
      'category': category,
      'date': date.toIso8601String(),
      'type': type,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'],
      title: map['title'],
      value: map['value'],
      category: map['category'],
      date: DateTime.parse(map['date']),
      type: map['type'],
    );
  }
}
