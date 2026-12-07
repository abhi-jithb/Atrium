import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;

import '../../../database/app_database.dart';
import '../providers/bike_expenses_providers.dart';

class AddBikeExpenseScreen extends ConsumerStatefulWidget {
  final int bikeId;
  final BikeExpense? expense;

  const AddBikeExpenseScreen({super.key, required this.bikeId, this.expense});

  @override
  ConsumerState<AddBikeExpenseScreen> createState() =>
      _AddBikeExpenseScreenState();
}

class _AddBikeExpenseScreenState extends ConsumerState<AddBikeExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _descriptionController;
  late final TextEditingController _amountController;
  late final TextEditingController _odometerController;
  late final TextEditingController _notesController;

  static const _categories = [
    'Fuel',
    'Service',
    'Repairs',
    'Spare parts',
    'Insurance',
    'PUC',
    'Other',
  ];

  late String _category;
  late DateTime _expenseDate;
  bool _isSaving = false;

  bool get _isEditing => widget.expense != null;

  @override
  void initState() {
    super.initState();

    final expense = widget.expense;

    _descriptionController = TextEditingController(
      text: expense?.description ?? '',
    );
    _amountController = TextEditingController(
      text: expense?.amount.toString() ?? '',
    );
    _odometerController = TextEditingController(
      text: expense?.odometerReading?.toString() ?? '',
    );
    _notesController = TextEditingController(text: expense?.notes ?? '');

    _category = expense?.category ?? 'Fuel';
    _expenseDate = expense?.expenseDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    _odometerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (selected != null) {
      setState(() => _expenseDate = selected);
    }
  }

  Future<void> _saveExpense() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final repository = ref.read(bikeExpensesRepositoryProvider);

      final description = _descriptionController.text.trim();
      final amount = double.parse(_amountController.text.trim());

      final odometerText = _odometerController.text.trim();
      final odometer = odometerText.isEmpty ? null : int.parse(odometerText);

      final notes = _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim();

      if (_isEditing) {
        final updatedExpense = widget.expense!.copyWith(
          category: _category,
          description: description,
          amount: amount,
          expenseDate: _expenseDate,
          odometerReading: Value(odometer),
          notes: Value(notes),
        );

        await repository.update(updatedExpense);
      } else {
        final newExpense = BikeExpensesCompanion.insert(
          bikeId: widget.bikeId,
          category: _category,
          description: description,
          amount: amount,
          expenseDate: _expenseDate,
          odometerReading: Value(odometer),
          notes: Value(notes),
        );

        await repository.add(newExpense);
      }

      ref.invalidate(bikeExpensesStreamProvider(widget.bikeId));
      ref.invalidate(bikeExpenseTotalProvider(widget.bikeId));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Expense updated successfully.'
                : 'Expense added successfully.',
          ),
        ),
      );

      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to save expense: $error')));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Expense' : 'Add Expense')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: _categories.map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _category = value);
                }
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'What did you spend on?',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a description.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final amount = double.tryParse(value?.trim() ?? '');
                if (amount == null || amount <= 0) {
                  return 'Enter a valid amount.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Expense date'),
              subtitle: Text(
                '${_expenseDate.day.toString().padLeft(2, '0')}/'
                '${_expenseDate.month.toString().padLeft(2, '0')}/'
                '${_expenseDate.year}',
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: _pickDate,
            ),
            const Divider(),

            TextFormField(
              controller: _odometerController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Odometer reading (optional)',
                suffixText: 'km',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return null;

                final reading = int.tryParse(value.trim());
                if (reading == null || reading < 0) {
                  return 'Enter a valid odometer reading.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                hintText: 'Additional details...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            FilledButton(
              onPressed: _isSaving ? null : _saveExpense,
              child: _isSaving
                  ? const CircularProgressIndicator()
                  : Text(_isEditing ? 'Update Expense' : 'Save Expense'),
            ),
          ],
        ),
      ),
    );
  }
}
