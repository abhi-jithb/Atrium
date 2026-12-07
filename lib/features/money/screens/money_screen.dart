import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/utils/date_formatter.dart';
import '../providers/money_providers.dart';

class MoneyScreen extends ConsumerStatefulWidget {
  const MoneyScreen({super.key});

  @override
  ConsumerState<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends ConsumerState<MoneyScreen> {
  String? _selectedType;
  int? _selectedYear;
  int? _selectedMonth;
  bool _descending = true;
  bool _isExporting = false;

  String _formatAmount(int paise) {
    final rupees = paise / 100;
    return '₹${rupees.toStringAsFixed(2)}';
  }

  Future<void> _exportCsv() async {
    if (_isExporting) return;

    setState(() => _isExporting = true);

    try {
      final repository = ref.read(moneyRepositoryProvider);

      // Fetch every income record, ignoring active screen filters.
      final incomes = await repository.watchIncomeRecords().first;

      final rows = <List<dynamic>>[
        [
          'Income Type',
          'Income Title',
          'Income Date',
          'Original Income (INR)',
          'Spending Description',
          'Spending Amount (INR)',
          'Total Spent (INR)',
          'Remaining Balance (INR)',
        ],
      ];

      for (final income in incomes) {
        final entries = await repository.watchSpending(income.id).first;

        final totalSpent = entries.fold<int>(
          0,
          (total, entry) => total + entry.amountPaise,
        );

        final remaining = income.amountPaise - totalSpent;

        if (entries.isEmpty) {
          rows.add([
            income.type,
            income.title,
            income.date.toIso8601String().split('T').first,
            (income.amountPaise / 100).toStringAsFixed(2),
            '',
            '',
            (totalSpent / 100).toStringAsFixed(2),
            (remaining / 100).toStringAsFixed(2),
          ]);
        } else {
          for (final entry in entries) {
            rows.add([
              income.type,
              income.title,
              income.date.toIso8601String().split('T').first,
              (income.amountPaise / 100).toStringAsFixed(2),
              entry.description,
              (entry.amountPaise / 100).toStringAsFixed(2),
              (totalSpent / 100).toStringAsFixed(2),
              (remaining / 100).toStringAsFixed(2),
            ]);
          }
        }
      }

      final csvData = csv.encode(rows);

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/atrium_money_export.csv');

      await file.writeAsString(csvData, flush: true);

      if (!mounted) return;

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'text/csv')],
          subject: 'Atrium Money Export',
          text: 'My complete Atrium Money records.',
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('CSV export failed: $error')));
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final allRecords = ref.watch(incomeRecordsProvider(const IncomeFilter()));

    final filteredRecords = ref.watch(
      incomeRecordsProvider(
        IncomeFilter(
          type: _selectedType,
          year: _selectedYear,
          month: _selectedMonth,
          descending: _descending,
        ),
      ),
    );

    final currentYear = DateTime.now().year;

    final availableYears = {
      ...List.generate(11, (index) => currentYear + index),
      ...(allRecords.value ?? []).map((record) => record.date.year),
    }.toList()..sort((a, b) => b.compareTo(a));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Money'),
        actions: [
          IconButton(
            onPressed: _isExporting ? null : _exportCsv,
            tooltip: 'Export all Money records as CSV',
            icon: _isExporting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.file_download_outlined),
          ),
          PopupMenuButton<bool>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort by date',
            initialValue: _descending,
            onSelected: (value) {
              setState(() => _descending = value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: true, child: Text('Newest first')),
              PopupMenuItem(value: false, child: Text('Oldest first')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                DropdownButtonFormField<String?>(
                  initialValue: _selectedType,
                  decoration: const InputDecoration(
                    labelText: 'Income type',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All types'),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'savings',
                      child: Text('Savings'),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'stipend',
                      child: Text('Stipend'),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'salary',
                      child: Text('Salary'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() => _selectedType = value);
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: _selectedYear,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Year',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('All years'),
                          ),
                          ...availableYears.map(
                            (year) => DropdownMenuItem<int?>(
                              value: year,
                              child: Text(year.toString()),
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedYear = value);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: _selectedMonth,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Month',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text('All months'),
                          ),
                          DropdownMenuItem(value: 1, child: Text('January')),
                          DropdownMenuItem(value: 2, child: Text('February')),
                          DropdownMenuItem(value: 3, child: Text('March')),
                          DropdownMenuItem(value: 4, child: Text('April')),
                          DropdownMenuItem(value: 5, child: Text('May')),
                          DropdownMenuItem(value: 6, child: Text('June')),
                          DropdownMenuItem(value: 7, child: Text('July')),
                          DropdownMenuItem(value: 8, child: Text('August')),
                          DropdownMenuItem(value: 9, child: Text('September')),
                          DropdownMenuItem(value: 10, child: Text('October')),
                          DropdownMenuItem(value: 11, child: Text('November')),
                          DropdownMenuItem(value: 12, child: Text('December')),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedMonth = value);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredRecords.when(
              data: (items) {
                if (items.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.account_balance_wallet_outlined,
                          size: 48,
                          color: Color(0x669E9E9E),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No income records found',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final income = items[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        onTap: () {
                          context.push('/money/${income.id}');
                        },
                        leading: Icon(
                          income.type == 'savings'
                              ? Icons.savings_outlined
                              : income.type == 'stipend'
                              ? Icons.school_outlined
                              : Icons.work_outline,
                        ),
                        title: Text(
                          income.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            '${income.type.toUpperCase()} • '
                            '${AppDateFormatter.formatDate(income.date)}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        trailing: Text(
                          _formatAmount(income.amountPaise),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) =>
                  Center(child: Text('Something went wrong: $error')),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 20, bottom: 20),
        child: FloatingActionButton(
          onPressed: () => context.push('/money/add'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
