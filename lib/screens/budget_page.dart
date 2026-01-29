import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import '../widgets/income_edit_item.dart';

class BudgetPage extends StatefulWidget {
  final List<Transaction> transactions;
  final double budget;
  final Function(Transaction) onAddTransaction;
  final Function(Transaction, Transaction) onUpdateTransaction;
  final Function(Transaction) onDeleteTransaction;
  final Function(double) onSetBudget;

  const BudgetPage({
    super.key,
    required this.transactions,
    required this.budget,
    required this.onAddTransaction,
    required this.onUpdateTransaction,
    required this.onDeleteTransaction,
    required this.onSetBudget,
  });

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _expenseController = TextEditingController();
  final TextEditingController _expenseDescriptionController =
      TextEditingController();

  TransactionType _selectedType = TransactionType.pengeluaran;
  DateTime _selectedDate = DateTime.now();

  List<Transaction> get _pemasukanList =>
      widget.transactions.where((t) => t.isPemasukan).toList()
        ..sort((a, b) => b.date.compareTo(a.date));

  double get _totalPemasukan =>
      widget.transactions
          .where((t) => t.isPemasukan)
          .fold(0.0, (s, t) => s + t.amount);

  double get _totalPengeluaran =>
      widget.transactions
          .where((t) => t.isPengeluaran)
          .fold(0.0, (s, t) => s + t.amount);

  double get _remainingBalance =>
      widget.budget + _totalPemasukan - _totalPengeluaran;

  void _setBudget() {
    final budget = double.tryParse(_amountController.text.replaceAll('.', '')) ??
        double.tryParse(_amountController.text) ??
        0.0;
    widget.onSetBudget(budget);
    _amountController.clear();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.primaryDark,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _addTransaction() {
    final amount = double.tryParse(_expenseController.text.replaceAll('.', '')) ??
        double.tryParse(_expenseController.text) ??
        0.0;
    if (amount <= 0) return;

    final description = _expenseDescriptionController.text.trim().isEmpty
        ? (_selectedType == TransactionType.pemasukan
            ? 'Pemasukan'
            : 'Pengeluaran')
        : _expenseDescriptionController.text.trim();

    widget.onAddTransaction(Transaction(
      amount: amount,
      description: description,
      date: _selectedDate,
      type: _selectedType,
    ));

    _expenseController.clear();
    _expenseDescriptionController.clear();
    setState(() => _selectedDate = DateTime.now());
  }

  void _editIncome(Transaction transaction) async {
    final amountController = TextEditingController(
        text: transaction.amount.toStringAsFixed(0));
    final descriptionController =
        TextEditingController(text: transaction.description);
    DateTime selectedDate = transaction.date;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Edit Pemasukan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: amountController,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah (Rp)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Keterangan',
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) {
                      setDialogState(() => selectedDate = picked);
                    }
                  },
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(
                    '${selectedDate.day.toString().padLeft(2, '0')}/${selectedDate.month.toString().padLeft(2, '0')}/${selectedDate.year}',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(
                        amountController.text.replaceAll('.', '')) ??
                    double.tryParse(amountController.text) ??
                    0.0;
                if (amount > 0) {
                  Navigator.pop(context, true);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );

    if (result == true) {
      final amount = double.tryParse(amountController.text.replaceAll('.', '')) ??
          double.tryParse(amountController.text) ??
          0.0;
      if (amount > 0) {
        final updatedTransaction = transaction.copyWith(
          amount: amount,
          description: descriptionController.text.trim(),
          date: selectedDate,
        );
        widget.onUpdateTransaction(transaction, updatedTransaction);
      }
    }

    amountController.dispose();
    descriptionController.dispose();
  }

  void _deleteIncome(Transaction transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Pemasukan'),
        content: Text(
            'Yakin ingin menghapus pemasukan "${transaction.description}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              widget.onDeleteTransaction(transaction);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.expense,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _expenseController.dispose();
    _expenseDescriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Bulanan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Set Budget ---
            TextField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Masukkan Budget Bulanan',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _setBudget,
              child: const Text('Set Budget'),
            ),
            const SizedBox(height: 20),

            // --- Ringkasan ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _summaryRow('Total Budget', formatCurrencyId(widget.budget)),
                    const SizedBox(height: 6),
                    _summaryRow('Total Pemasukan', formatCurrencyId(_totalPemasukan),
                        color: AppTheme.income),
                    const SizedBox(height: 6),
                    _summaryRow('Total Pengeluaran', formatCurrencyId(_totalPengeluaran),
                        color: AppTheme.expense),
                    const Divider(height: 20),
                    _summaryRow(
                      'Sisa Saldo',
                      formatCurrencyId(_remainingBalance),
                      bold: true,
                      color: _remainingBalance < 0
                          ? AppTheme.expense
                          : AppTheme.income,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- Tambah Transaksi ---
            const Text(
              'Tambah Transaksi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),

            // Jenis: Pemasukan / Pengeluaran
            SegmentedButton<TransactionType>(
              segments: const [
                ButtonSegment(
                  value: TransactionType.pemasukan,
                  label: Text('Pemasukan (+)'),
                  icon: Icon(Icons.add_circle_outline, size: 18),
                ),
                ButtonSegment(
                  value: TransactionType.pengeluaran,
                  label: Text('Pengeluaran (−)'),
                  icon: Icon(Icons.remove_circle_outline, size: 18),
                ),
              ],
              selected: {_selectedType},
              onSelectionChanged: (Set<TransactionType> s) {
                setState(() => _selectedType = s.first);
              },
            ),
            const SizedBox(height: 12),

            // Tanggal
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today, size: 18),
              label: Text(
                '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}',
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _expenseController,
              decoration: const InputDecoration(
                labelText: 'Jumlah (Rp)',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _expenseDescriptionController,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _addTransaction,
              icon: const Icon(Icons.add, size: 20),
              label: const Text('Tambah Transaksi'),
            ),
            const SizedBox(height: 20),

            // --- Daftar Pemasukan (Bisa Diedit) ---
            const Text(
              'Pemasukan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            if (_pemasukanList.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      'Belum ada pemasukan',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              )
            else
              ..._pemasukanList.map((income) => IncomeEditItem(
                    transaction: income,
                    onEdit: () => _editIncome(income),
                    onDelete: () => _deleteIncome(income),
                  )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            color: AppTheme.textPrimary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.bold : FontWeight.w600,
            color: color ?? AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
