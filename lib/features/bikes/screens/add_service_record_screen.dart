import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import '../../../database/database_provider.dart';
import '../providers/bike_service_records_providers.dart';

import '../../../database/app_database.dart';
import '../data/bike_notification_scheduler.dart';
import '../../../core/notifications/notification_service.dart';

class AddServiceRecordScreen extends ConsumerStatefulWidget {
  final int bikeId;
  final int? recordId;

  const AddServiceRecordScreen({
    super.key,
    required this.bikeId,
    this.recordId,
  });

  @override
  ConsumerState<AddServiceRecordScreen> createState() =>
      _AddServiceRecordScreenState();
}

class _AddServiceRecordScreenState
    extends ConsumerState<AddServiceRecordScreen> {
  final _formKey = GlobalKey<FormState>();

  final _workController = TextEditingController();
  final _odometerController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _serviceDate = DateTime.now();
  DateTime? _nextDueDate;

  bool _isSaving = false;

  bool _isLoading = false;

  bool get _isEditing => widget.recordId != null;

  @override
  void initState() {
    super.initState();

    if (_isEditing) {
      _loadRecord();
    }
  }

  Future<void> _loadRecord() async {
    setState(() => _isLoading = true);

    try {
      final record = await ref.read(
        bikeServiceRecordDetailProvider(widget.recordId!).future,
      );

      if (!mounted) return;

      if (record == null || record.bikeId != widget.bikeId) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Service record not found')),
        );
        context.pop();
        return;
      }

      _workController.text = record.workPerformed;
      _odometerController.text = record.odometerReading?.toString() ?? '';
      _amountController.text = record.amount?.toString() ?? '';
      _notesController.text = record.notes ?? '';

      setState(() {
        _serviceDate = record.serviceDate;
        _nextDueDate = record.nextDueDate;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not load record: $error')));
      context.pop();
    }
  }

  @override
  void dispose() {
    _workController.dispose();
    _odometerController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isNextDueDate}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isNextDueDate
          ? (_nextDueDate ?? DateTime.now())
          : _serviceDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    setState(() {
      if (isNextDueDate) {
        _nextDueDate = picked;
      } else {
        _serviceDate = picked;
      }
    });
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _saveRecord() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final repository = ref.read(bikeServiceRecordsRepositoryProvider);

      final odometerText = _odometerController.text.trim();
      final odometer = odometerText.isEmpty ? null : int.parse(odometerText);

      if (odometer != null) {
        final existingRecords = await repository
            .watchForBike(widget.bikeId)
            .first;

        final previousReadings = existingRecords
            .where(
              (record) =>
                  record.id != widget.recordId &&
                  record.odometerReading != null,
            )
            .map((record) => record.odometerReading!)
            .toList();

        if (previousReadings.isNotEmpty &&
            odometer < previousReadings.reduce((a, b) => a > b ? a : b)) {
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Odometer reading cannot be lower than the previous reading.',
              ),
            ),
          );
          return;
        }
      }

      final work = _workController.text.trim();
      final notes = _notesController.text.trim();
      final amountText = _amountController.text.trim();
      final amount = amountText.isEmpty ? null : double.parse(amountText);
      late final int savedRecordId;

      if (_isEditing) {
        final updatedRecord = BikeServiceRecord(
          id: widget.recordId!,
          bikeId: widget.bikeId,
          workPerformed: work,
          serviceDate: _serviceDate,
          odometerReading: odometer,
          amount: amount,
          nextDueDate: _nextDueDate,
          notes: notes.isEmpty ? null : notes,
        );

        await repository.update(updatedRecord);
        savedRecordId = widget.recordId!;
      } else {
        final newRecord = BikeServiceRecordsCompanion.insert(
          bikeId: widget.bikeId,
          workPerformed: work,
          serviceDate: _serviceDate,
          odometerReading: Value(odometer),
          amount: Value(amount),
          nextDueDate: Value(_nextDueDate),
          notes: Value(notes.isEmpty ? null : notes),
        );

        savedRecordId = await repository.add(newRecord);
      }

      final scheduler = BikeNotificationScheduler(NotificationService.instance);

      await scheduler.scheduleServiceDueDate(
        recordId: savedRecordId,
        bikeId: widget.bikeId,
        bikeName: 'Your bike',
        nextDueDate: _nextDueDate,
      );

      if (!mounted) return;

      ref.invalidate(bikeServiceRecordsStreamProvider(widget.bikeId));

      if (_isEditing) {
        ref.invalidate(bikeServiceRecordDetailProvider(widget.recordId!));
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Service record updated successfully'
                : 'Service record added successfully',
          ),
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not save record: $error')));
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
        title: Text(_isEditing ? 'Edit Service Record' : 'Add Service Record'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _workController,
                      decoration: const InputDecoration(
                        labelText: 'Work performed',
                        hintText: 'e.g. Engine oil replacement',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Please describe the work performed'
                          : null,
                    ),

                    const SizedBox(height: 18),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Service date'),
                      subtitle: Text(_formatDate(_serviceDate)),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: () => _pickDate(isNextDueDate: false),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: _odometerController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Odometer reading (optional)',
                        suffixText: 'km',
                        hintText: 'e.g. 42500',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Amount (optional)',
                        prefixText: '₹ ',
                        hintText: 'e.g. 650',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return null;
                        }

                        final amount = double.tryParse(value);
                        if (amount == null || amount < 0) {
                          return 'Enter a valid amount';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Next due date (optional)'),
                      subtitle: Text(
                        _nextDueDate == null
                            ? 'Not selected'
                            : _formatDate(_nextDueDate!),
                      ),
                      trailing: const Icon(Icons.event),
                      onTap: () => _pickDate(isNextDueDate: true),
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _notesController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                        hintText: 'Additional details about the service...',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _saveRecord,
                        child: Text(
                          _isSaving
                              ? 'Saving...'
                              : _isEditing
                              ? 'Update Record'
                              : 'Save Service Record',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
