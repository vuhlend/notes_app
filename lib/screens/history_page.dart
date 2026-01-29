import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import '../widgets/transaction_list_item.dart';

class HistoryPage extends StatelessWidget {
  final List<Transaction> transactions;

  const HistoryPage({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    // Group transactions by date
    final Map<String, List<Transaction>> groupedByDate = {};
    for (var transaction in transactions) {
      final dateKey = DateFormat('dd MMMM yyyy', 'id_ID').format(transaction.date);
      groupedByDate.putIfAbsent(dateKey, () => []).add(transaction);
    }

    // Sort dates descending
    final sortedDates = groupedByDate.keys.toList()
      ..sort((a, b) {
        final dateA = groupedByDate[a]!.first.date;
        final dateB = groupedByDate[b]!.first.date;
        return dateB.compareTo(dateA);
      });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
      ),
      body: transactions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada transaksi',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sortedDates.length,
              itemBuilder: (context, index) {
                final dateKey = sortedDates[index];
                final dateTransactions = groupedByDate[dateKey]!;
                
                // Sort transactions in same date by time (newest first)
                dateTransactions.sort((a, b) => b.date.compareTo(a.date));

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date header
                    Padding(
                      padding: EdgeInsets.only(bottom: 8, top: index > 0 ? 16 : 0),
                      child: Text(
                        dateKey,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    // Transactions for this date
                    ...dateTransactions.map((transaction) => TransactionListItem(
                          transaction: transaction,
                        )),
                  ],
                );
              },
            ),
    );
  }
}
