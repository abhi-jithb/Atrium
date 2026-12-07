import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

import '../providers/achievements_providers.dart';

class AddAchievementScreen extends ConsumerStatefulWidget {
  final int? achievementId;
  const AddAchievementScreen({super.key, this.achievementId});

  @override
  ConsumerState<AddAchievementScreen> createState() =>
      _AddAchievementScreenState();
}

class _AddAchievementScreenState extends ConsumerState<AddAchievementScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _linkController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  Achievement? _existingAchievement;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAchievement();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  Future<void> _saveAchievement() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final repository = ref.read(achievementsRepositoryProvider);

      final title = _titleController.text.trim();
      final description = _descriptionController.text.trim();
      final link = _linkController.text.trim();

      if (widget.achievementId == null) {
        // Add a new achievement
        await repository.add(
          title: title,
          description: description.isEmpty ? null : description,
          link: link.isEmpty ? null : link,
          date: _selectedDate,
        );
      } else {
        // Update an existing achievement
        final existing = _existingAchievement;

        if (existing == null) {
          throw Exception('Achievement could not be found.');
        }

        await repository.update(
          existing.copyWith(
            title: title,
            description: Value(description.isEmpty ? null : description),
            link: Value(link.isEmpty ? null : link),
            date: _selectedDate,
          ),
        );
        ref.invalidate(achievementDetailProvider(widget.achievementId!));
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.achievementId == null
                ? 'Achievement saved'
                : 'Achievement updated',
          ),
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save: $error')));
    }
  }

  Future<void> _loadAchievement() async {
    final id = widget.achievementId;
    if (id == null) return;

    setState(() {
      _isLoading = true;
    });

    final achievement = await ref
        .read(achievementsRepositoryProvider)
        .getById(id);

    if (!mounted) return;

    if (achievement != null) {
      _existingAchievement = achievement;

      _titleController.text = achievement.title;
      _descriptionController.text = achievement.description ?? '';
      _linkController.text = achievement.link ?? '';
      _selectedDate = achievement.date;
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.achievementId == null ? 'Add Achievement' : 'Edit Achievement',
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'What did you achieve?',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _linkController,
                    decoration: const InputDecoration(
                      labelText: 'Link (optional)',
                      hintText: 'https://...',
                    ),
                  ),
                  const SizedBox(height: 20),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Date'),
                    subtitle: Text(
                      '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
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
                        setState(() {
                          _selectedDate = picked;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 30),
                  FilledButton(
                    onPressed: _saveAchievement,
                    child: const Text('Save Achievement'),
                  ),
                ],
              ),
            ),
    );
  }
}
