import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../database/app_database.dart';
import '../providers/money_providers.dart';

class AddSpendingScreen extends ConsumerStatefulWidget {
  final int incomeId;
  final int? spendingId;

  const AddSpendingScreen({super.key, required this.incomeId, this.spendingId});

  @override
  ConsumerState<AddSpendingScreen> createState() => _AddSpendingScreenState();
}

class _AddSpendingScreenState extends ConsumerState<AddSpendingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();

  SpendingEntry? _existingEntry;
  int? _remainingPaise;
  bool _isLoading = true;
  bool _isSaving = false;

  bool get _isEditing => widget.spendingId != null;

  @override
  void initState() {
    super.initState();
    _loadSpending();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadSpending() async {
    try {
      final repository = ref.read(moneyRepositoryProvider);

      final income = await repository.getIncomeById(widget.incomeId);

      if (income == null) {
        throw Exception('Income record not found.');
      }

      final entries = await repository.spendingDao.getSpendingForIncome(
        widget.incomeId,
      );

      final totalSpent = entries.fold<int>(
        0,
        (total, entry) => total + entry.amountPaise,
      );

      SpendingEntry? existing;

      if (_isEditing) {
        existing = entries
            .where((entry) => entry.id == widget.spendingId)
            .firstOrNull;

        if (existing == null) {
          throw Exception('Spending entry not found.');
        }

        _existingEntry = existing;
        _descriptionController.text = existing.description;
        _amountController.text = (existing.amountPaise / 100).toStringAsFixed(
          2,
        );
      }

      if (!mounted) return;

      setState(() {
        _remainingPaise =
            income.amountPaise - totalSpent + (existing?.amountPaise ?? 0);
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load spending: $error')),
      );
    }
  }

  String _formatAmount(int paise) {
    return '₹${(paise / 100).toStringAsFixed(2)}';
  }

  Future<void> _saveSpending() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;

    final amount = double.tryParse(_amountController.text.trim());

    if (amount == null || !amount.isFinite || amount <= 0) return;

    final amountPaise = (amount * 100).round();

    if (amountPaise > (_remainingPaise ?? 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Spending cannot exceed the remaining balance.'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final repository = ref.read(moneyRepositoryProvider);

      // Recheck the latest balance before saving.
      final income = await repository.getIncomeById(widget.incomeId);

      if (income == null) {
        throw Exception('Income record not found.');
      }

      final latestTotalSpent = await repository.getTotalSpent(widget.incomeId);

      final availableBalance =
          income.amountPaise -
          latestTotalSpent +
          (_existingEntry?.amountPaise ?? 0);

      if (amountPaise > availableBalance) {
        throw Exception(
          'Available balance has changed. Please check it again.',
        );
      }

      if (_isEditing) {
        final existing = _existingEntry!;

        await repository.updateSpending(
          existing.copyWith(
            description: _descriptionController.text.trim(),
            amountPaise: amountPaise,
          ),
        );
      } else {
        await repository.addSpending(
          incomeId: widget.incomeId,
          description: _descriptionController.text.trim(),
          amountPaise: amountPaise,
        );
      }

      ref.invalidate(totalSpentProvider(widget.incomeId));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Spending updated' : 'Spending saved'),
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save spending: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Spending' : 'Add Spending'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _remainingPaise == null
          ? const Center(child: Text('Unable to load income record.'))
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Available balance',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _formatAmount(_remainingPaise!),
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _descriptionController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'e.g. Food, travel, subscription',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Amount',
                      hintText: 'e.g. 250',
                      prefixText: '₹ ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter an amount';
                      }

                      final amount = double.tryParse(value.trim());

                      if (amount == null || !amount.isFinite) {
                        return 'Please enter a valid amount';
                      }

                      if (amount <= 0) {
                        return 'Amount must be greater than zero';
                      }

                      if ((amount * 100).round() > (_remainingPaise ?? 0)) {
                        return 'Amount exceeds available balance';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 30),
                  FilledButton(
                    onPressed: _isSaving ? null : _saveSpending,
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            _isEditing ? 'Update Spending' : 'Save Spending',
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
