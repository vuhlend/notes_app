/// Jenis transaksi: Pemasukan (+) atau Pengeluaran (-)
enum TransactionType {
  pemasukan,
  pengeluaran,
}

/// Model untuk satu catatan transaksi (pemasukan atau pengeluaran)
class Transaction {
  final String id;
  final double amount;
  final String description;
  final DateTime date;
  final TransactionType type;

  Transaction({
    String? id,
    required this.amount,
    required this.description,
    required this.date,
    required this.type,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  Transaction copyWith({
    String? id,
    double? amount,
    String? description,
    DateTime? date,
    TransactionType? type,
  }) {
    return Transaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      date: date ?? this.date,
      type: type ?? this.type,
    );
  }

  bool get isPemasukan => type == TransactionType.pemasukan;
  bool get isPengeluaran => type == TransactionType.pengeluaran;
}
