import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import '../../../database/database_provider.dart';
import '../../../core/utils/date_formatter.dart';
import '../providers/birthdays_providers.dart';
import '../data/birthday_notification_scheduler.dart';
import '../../../core/notifications/notification_service.dart';

class AddBirthdayScreen extends ConsumerStatefulWidget {
  const AddBirthdayScreen({super.key, this.birthdayId});

  final int? birthdayId;

  @override
  ConsumerState<AddBirthdayScreen> createState() => _AddBirthdayScreenState();
}

class _AddBirthdayScreenState extends ConsumerState<AddBirthdayScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedCategory;

  bool _isLoading = false;
  bool _birthdayReminder = true;
  bool _dayBeforeReminder = false;

  @override
  void initState() {
    super.initState();

    if (widget.birthdayId != null) {
      _loadBirthday();
    }
  }

  Future<void> _loadBirthday() async {
    setState(() => _isLoading = true);

    try {
      final repository = ref.read(birthdaysRepositoryProvider);
      final person = await repository.getById(widget.birthdayId!);

      if (person == null) {
        throw Exception('Birthday record not found');
      }

      _nameController.text = person.name;
      _phoneController.text = person.phone ?? '';
      _notesController.text = person.notes ?? '';

      _selectedDate = person.dateOfBirth;
      _selectedCategory = person.category;
      _birthdayReminder = person.birthdayReminder;
      _dayBeforeReminder = person.dayBeforeReminder;
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load birthday: $error')),
      );

      context.pop();
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.birthdayId == null ? 'Add Birthday' : 'Edit Birthday',
        ),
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
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Person name',
                        hintText: 'Enter their name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a name';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Date of birth'),
                      subtitle: Text(
                        _selectedDate == null
                            ? 'Select their birthday'
                            : AppDateFormatter.formatDate(_selectedDate!),
                      ),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: _pickDate,
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone number (optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    RadioGroup<String>(
                      groupValue: _selectedCategory,
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                      child: const Column(
                        children: [
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            title: Text('Family'),
                            value: 'family',
                          ),
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            title: Text('Friends'),
                            value: 'friends',
                          ),
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            title: Text('Favourites'),
                            value: 'favourites',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: _notesController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                        hintText: 'Add anything you want to remember...',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Reminders',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Birthday reminder'),
                      subtitle: const Text('Remind me on their birthday'),
                      value: _birthdayReminder,
                      onChanged: (value) {
                        setState(() {
                          _birthdayReminder = value;
                        });
                      },
                    ),

                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('One day before'),
                      subtitle: const Text('Get an additional reminder'),
                      value: _dayBeforeReminder,
                      onChanged: (value) {
                        setState(() {
                          _dayBeforeReminder = value;
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) return;
                          if (_selectedCategory == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please select Family or Friends',
                                ),
                              ),
                            );
                            return;
                          }

                          if (_selectedDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select a date of birth'),
                              ),
                            );
                            return;
                          }

                          try {
                            final repository = ref.read(
                              birthdaysRepositoryProvider,
                            );

                            final name = _nameController.text.trim();
                            final phone = _phoneController.text.trim().isEmpty
                                ? null
                                : _phoneController.text.trim();
                            final notes = _notesController.text.trim().isEmpty
                                ? null
                                : _notesController.text.trim();

                            late final int savedBirthdayId;

                            if (widget.birthdayId == null) {
                              // Create birthday
                              savedBirthdayId = await repository.add(
                                name: name,
                                dateOfBirth: _selectedDate!,
                                phone: phone,
                                category: _selectedCategory!,
                                notes: notes,
                                birthdayReminder: _birthdayReminder,
                                dayBeforeReminder: _dayBeforeReminder,
                              );
                            } else {
                              // Update existing birthday
                              final existing = await repository.getById(
                                widget.birthdayId!,
                              );

                              if (existing == null) {
                                throw Exception('Birthday record not found');
                              }

                              await repository.update(
                                existing.copyWith(
                                  name: name,
                                  dateOfBirth: _selectedDate!,
                                  phone: Value(phone),
                                  category: Value(_selectedCategory),
                                  notes: Value(notes),
                                  birthdayReminder: _birthdayReminder,
                                  dayBeforeReminder: _dayBeforeReminder,
                                ),
                              );

                              savedBirthdayId = widget.birthdayId!;
                            }

                            // Schedule or update birthday notifications
                            final scheduler = BirthdayNotificationScheduler(
                              NotificationService.instance,
                            );

                            if (_birthdayReminder || _dayBeforeReminder) {
                              final permissionsGranted =
                                  await NotificationService.instance
                                      .ensureNotificationPermissions();

                              if (!permissionsGranted && context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Birthday saved, but notification permission is disabled.',
                                    ),
                                  ),
                                );
                              }
                            }

                            await scheduler.scheduleBirthday(
                              birthdayId: savedBirthdayId,
                              name: name,
                              dateOfBirth: _selectedDate!,
                              birthdayReminder: _birthdayReminder,
                              dayBeforeReminder: _dayBeforeReminder,
                            );

                            if (!context.mounted) return;

                            ref.invalidate(birthdaysStreamProvider);

                            if (widget.birthdayId != null) {
                              ref.invalidate(
                                birthdayDetailProvider(widget.birthdayId!),
                              );
                            }

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Birthday saved successfully'),
                              ),
                            );

                            context.pop();
                          } catch (error) {
                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Could not save birthday: $error',
                                ),
                              ),
                            );
                          }
                        },
                        child: Text(
                          widget.birthdayId == null
                              ? 'Save Birthday'
                              : 'Update Birthday',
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
