import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';

/// Satu baris pada daftar riwayat: deskripsi, tanggal, dan nominal dengan + atau -
class TransactionListItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionListItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isPemasukan = transaction.isPemasukan;
    final sign = isPemasukan ? '+' : '−'; // minus character agar konsisten
    final color = isPemasukan ? AppTheme.income : AppTheme.expense;
    final dateStr = DateFormat('dd/MM/yyyy').format(transaction.date);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(
          transaction.description,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(
          dateStr,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary,
          ),
        ),
        trailing: Text(
          '$sign ${formatCurrencyId(transaction.amount)}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
