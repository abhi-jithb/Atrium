import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/bike_expenses_providers.dart';

class BikeExpensesScreen extends ConsumerWidget {
  final int bikeId;
  final String bikeName;

  const BikeExpensesScreen({
    super.key,
    required this.bikeId,
    required this.bikeName,
  });

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _formatAmount(double amount) {
    return '₹${amount.toStringAsFixed(2)}';
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'fuel':
        return Icons.local_gas_station_outlined;
      case 'service':
        return Icons.build_outlined;
      case 'repairs':
      case 'repair':
        return Icons.handyman_outlined;
      case 'spare parts':
        return Icons.settings_outlined;
      case 'insurance':
        return Icons.security_outlined;
      case 'puc':
        return Icons.verified_outlined;
      default:
        return Icons.receipt_long_outlined;
    }
  }

  void _openAddExpense(BuildContext context) {
    context.push('/bikes/$bikeId/expenses/add');
  }

  void _openEditExpense(BuildContext context, dynamic expense) {
    context.push('/bikes/$bikeId/expenses/${expense.id}/edit', extra: expense);
  }

  Future<void> _deleteExpense(
    BuildContext context,
    WidgetRef ref,
    int expenseId,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete expense?'),
          content: const Text(
            'This expense record will be permanently deleted.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await ref.read(bikeExpensesRepositoryProvider).delete(expenseId);

      ref.invalidate(bikeExpensesStreamProvider(bikeId));
      ref.invalidate(bikeExpenseTotalProvider(bikeId));

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Expense deleted successfully')),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to delete expense: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(bikeExpensesStreamProvider(bikeId));
    final totalAsync = ref.watch(bikeExpenseTotalProvider(bikeId));

    return Scaffold(
      appBar: AppBar(title: const Text('Expenses')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddExpense(context),
        icon: const Icon(Icons.add),
        label: const Text('Add expense'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bikeName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text('Total expenses'),
                    const SizedBox(height: 4),
                    totalAsync.when(
                      data: (total) => Text(
                        _formatAmount(total),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (_, _) => const Text('Unable to load total'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: expensesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  Center(child: Text('Unable to load expenses: $error')),
              data: (expenses) {
                if (expenses.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long_outlined, size: 48),
                          SizedBox(height: 12),
                          Text(
                            'No expenses recorded yet',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Your bike expenses will appear here.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                  itemCount: expenses.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final expense = expenses[index];

                    return Card(
                      child: ListTile(
                        onTap: () => _openEditExpense(context, expense),
                        leading: CircleAvatar(
                          child: Icon(_categoryIcon(expense.category)),
                        ),
                        title: Text(expense.description),
                        subtitle: Text(
                          '${expense.category} • '
                          '${_formatDate(expense.expenseDate)}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _formatAmount(expense.amount),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'delete') {
                                  _deleteExpense(context, ref, expense.id);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete_outline),
                                      SizedBox(width: 8),
                                      Text('Delete'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
