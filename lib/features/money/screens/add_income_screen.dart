import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../database/app_database.dart';
import '../providers/money_providers.dart';

class AddIncomeScreen extends ConsumerStatefulWidget {
  final int? incomeId;

  const AddIncomeScreen({super.key, this.incomeId});

  @override
  ConsumerState<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends ConsumerState<AddIncomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  String _selectedType = 'savings';
  DateTime _selectedDate = DateTime.now();

  IncomeRecord? _existingIncome;
  bool _isLoading = false;
  bool _isSaving = false;

  bool get _isEditing => widget.incomeId != null;

  @override
  void initState() {
    super.initState();
    _loadIncome();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadIncome() async {
    final id = widget.incomeId;
    if (id == null) return;

    setState(() => _isLoading = true);

    try {
      final income = await ref.read(moneyRepositoryProvider).getIncomeById(id);

      if (!mounted) return;

      if (income == null) {
        throw Exception('Income record not found.');
      }

      _existingIncome = income;
      _selectedType = income.type;
      _titleController.text = income.title;
      _amountController.text = (income.amountPaise / 100).toStringAsFixed(2);
      _selectedDate = income.date;

      setState(() => _isLoading = false);
    } catch (error) {
      if (!mounted) return;

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load income: $error')));
    }
  }

  Future<void> _saveIncome() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;

    final amount = double.tryParse(_amountController.text.trim());

    if (amount == null || amount <= 0) return;

    setState(() => _isSaving = true);

    try {
      final repository = ref.read(moneyRepositoryProvider);

      final title = _titleController.text.trim();
      final amountPaise = (amount * 100).round();

      if (_isEditing) {
        final existing = _existingIncome;

        if (existing == null) {
          throw Exception('Income record could not be found.');
        }

        await repository.updateIncome(
          existing.copyWith(
            type: _selectedType,
            title: title,
            amountPaise: amountPaise,
            date: _selectedDate,
          ),
        );

        ref.invalidate(incomeDetailProvider(widget.incomeId!));
      } else {
        await repository.addIncome(
          type: _selectedType,
          title: title,
          amountPaise: amountPaise,
          date: _selectedDate,
        );
      }

      ref.invalidate(incomeRecordsProvider);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_isEditing ? 'Income updated' : 'Income saved')),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save income: $error')));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Widget _buildIncomeTypeOptions() {
    return RadioGroup<String>(
      groupValue: _selectedType,
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedType = value);
        }
      },
      child: const Column(
        children: [
          RadioListTile<String>(value: 'savings', title: Text('Savings')),
          RadioListTile<String>(value: 'stipend', title: Text('Stipend')),
          RadioListTile<String>(value: 'salary', title: Text('Salary')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Income' : 'Add Income')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'Income type',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),

                  _buildIncomeTypeOptions(),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _titleController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Title / Source',
                      hintText: 'e.g. Internship @ Company X',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter an income title';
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
                      hintText: 'e.g. 6000',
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

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Income date'),
                    subtitle: Text(
                      '${_selectedDate.day}/'
                      '${_selectedDate.month}/'
                      '${_selectedDate.year}',
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );

                      if (picked != null) {
                        setState(() => _selectedDate = picked);
                      }
                    },
                  ),

                  const SizedBox(height: 30),

                  FilledButton(
                    onPressed: _isSaving ? null : _saveIncome,
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(_isEditing ? 'Update Income' : 'Save Income'),
                  ),
                ],
              ),
            ),
    );
  }
}
