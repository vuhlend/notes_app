import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/app_theme.dart';
import 'budget_page.dart';
import 'history_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  final List<Transaction> _transactions = [];
  double _budget = 0.0;

  void _addTransaction(Transaction transaction) {
    setState(() {
      _transactions.add(transaction);
      _transactions.sort((a, b) => b.date.compareTo(a.date));
    });
  }

  void _updateTransaction(Transaction oldTransaction, Transaction newTransaction) {
    setState(() {
      final index = _transactions.indexWhere((t) => t.id == oldTransaction.id);
      if (index != -1) {
        _transactions[index] = newTransaction;
        _transactions.sort((a, b) => b.date.compareTo(a.date));
      }
    });
  }

  void _deleteTransaction(Transaction transaction) {
    setState(() {
      _transactions.removeWhere((t) => t.id == transaction.id);
    });
  }

  void _setBudget(double budget) {
    setState(() {
      _budget = budget;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          BudgetPage(
            transactions: _transactions,
            budget: _budget,
            onAddTransaction: _addTransaction,
            onUpdateTransaction: _updateTransaction,
            onDeleteTransaction: _deleteTransaction,
            onSetBudget: _setBudget,
          ),
          HistoryPage(transactions: _transactions),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: AppTheme.primaryDark,
        unselectedItemColor: AppTheme.textSecondary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}
