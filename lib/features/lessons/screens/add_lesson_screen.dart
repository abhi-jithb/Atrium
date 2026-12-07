import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';
import '../providers/lessons_providers.dart';

class AddLessonScreen extends ConsumerStatefulWidget {
  final int? lessonId;

  const AddLessonScreen({super.key, this.lessonId});

  @override
  ConsumerState<AddLessonScreen> createState() => _AddLessonScreenState();
}

class _AddLessonScreenState extends ConsumerState<AddLessonScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  Lesson? _existingLesson;
  bool _isLoading = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadLesson();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _loadLesson() async {
    final id = widget.lessonId;
    if (id == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final lesson = await ref.read(lessonsRepositoryProvider).getById(id);

      if (!mounted) return;

      if (lesson != null) {
        _existingLesson = lesson;
        _titleController.text = lesson.title;
        _contentController.text = lesson.content;
        _selectedDate = lesson.date;
      }

      setState(() {
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load lesson: $error')));
    }
  }

  Future<void> _saveLesson() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final repository = ref.read(lessonsRepositoryProvider);

      final title = _titleController.text.trim();
      final content = _contentController.text.trim();

      if (widget.lessonId == null) {
        await repository.add(
          title: title,
          content: content,
          date: _selectedDate,
        );
      } else {
        final existing = _existingLesson;

        if (existing == null) {
          throw Exception('Lesson could not be found.');
        }

        await repository.update(
          existing.copyWith(
            title: title,
            content: content,
            date: _selectedDate,
          ),
        );

        ref.invalidate(lessonDetailProvider(widget.lessonId!));
      }

      ref.invalidate(lessonsStreamProvider);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.lessonId == null ? 'Lesson saved' : 'Lesson updated',
          ),
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save lesson: $error')));
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lessonId == null ? 'Add Lesson' : 'Edit Lesson'),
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
                      hintText: 'What did you learn?',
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
                    controller: _contentController,
                    minLines: 5,
                    maxLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      labelText: 'Content',
                      hintText: 'Write down what you learned...',
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the lesson content';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Date'),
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
                        setState(() {
                          _selectedDate = picked;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 30),

                  FilledButton(
                    onPressed: _isSaving ? null : _saveLesson,
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            widget.lessonId == null
                                ? 'Save Lesson'
                                : 'Update Lesson',
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
