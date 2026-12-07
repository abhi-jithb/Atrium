import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../database/app_database.dart';
import '../providers/money_providers.dart';

class IncomeDetailScreen extends ConsumerWidget {
  final int incomeId;

  const IncomeDetailScreen({super.key, required this.incomeId});

  String _formatAmount(int paise) {
    return '₹${(paise / 100).toStringAsFixed(2)}';
  }

  Future<void> _deleteIncome(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete income?'),
        content: const Text(
          'This will also delete all spending entries linked to this income. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await ref.read(moneyRepositoryProvider).deleteIncome(incomeId);

      ref.invalidate(incomeRecordsProvider);
      ref.invalidate(incomeDetailProvider(incomeId));
      ref.invalidate(spendingEntriesProvider(incomeId));

      if (!context.mounted) return;

      context.pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Income deleted')));
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete income: $error')),
      );
    }
  }

  Future<void> _deleteSpending(
    BuildContext context,
    WidgetRef ref,
    SpendingEntry entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete spending entry?'),
        content: Text('Delete "${entry.description}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await ref.read(moneyRepositoryProvider).deleteSpending(entry.id);

      ref.invalidate(totalSpentProvider(incomeId));

      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Spending entry deleted')));
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete spending: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incomeAsync = ref.watch(incomeDetailProvider(incomeId));
    final spendingAsync = ref.watch(spendingEntriesProvider(incomeId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Income Details'),
        actions: [
          IconButton(
            tooltip: 'Edit income',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              context.push('/money/edit/$incomeId');
            },
          ),
          IconButton(
            tooltip: 'Delete income',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteIncome(context, ref),
          ),
        ],
      ),
      body: incomeAsync.when(
        data: (income) {
          if (income == null) {
            return const Center(child: Text('Income record not found'));
          }

          return spendingAsync.when(
            data: (entries) {
              final totalSpent = entries.fold<int>(
                0,
                (total, entry) => total + entry.amountPaise,
              );

              final remaining = income.amountPaise - totalSpent;

              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            income.type.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            income.title,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${income.date.day}/'
                            '${income.date.month}/'
                            '${income.date.year}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const Divider(height: 30),
                          _AmountRow(
                            label: 'Original income',
                            amount: _formatAmount(income.amountPaise),
                          ),
                          const SizedBox(height: 14),
                          _AmountRow(
                            label: 'Total spent',
                            amount: _formatAmount(totalSpent),
                          ),
                          const Divider(height: 28),
                          _AmountRow(
                            label: 'Remaining balance',
                            amount: _formatAmount(remaining),
                            isHighlighted: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Spending history',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${entries.length} entries',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (entries.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 42,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'No spending recorded yet',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...entries.map(
                      (entry) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(Icons.receipt_outlined),
                          title: Text(entry.description),
                          subtitle: const Text('Spending entry'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _formatAmount(entry.amountPaise),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    context.push(
                                      '/money/$incomeId/spending/edit/${entry.id}',
                                    );
                                  } else if (value == 'delete') {
                                    _deleteSpending(context, ref, entry);
                                  }
                                },
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Delete'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) =>
                Center(child: Text('Failed to load spending: $error')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Failed to load income: $error')),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 20, bottom: 20),
        child: FloatingActionButton.extended(
          onPressed: () {
            context.push('/money/$incomeId/spending/add');
          },
          icon: const Icon(Icons.add),
          label: const Text('Add spending'),
        ),
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  final String label;
  final String amount;
  final bool isHighlighted;

  const _AmountRow({
    required this.label,
    required this.amount,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isHighlighted ? 16 : 14,
            fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isHighlighted ? 19 : 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
