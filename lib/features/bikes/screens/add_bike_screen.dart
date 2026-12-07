import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import '../../../database/database_provider.dart';
import '../../../database/app_database.dart';
import '../providers/bikes_providers.dart';

import '../data/bike_notification_scheduler.dart';
import '../../../core/notifications/notification_service.dart';

class AddBikeScreen extends ConsumerStatefulWidget {
  final int? bikeId;

  const AddBikeScreen({super.key, this.bikeId});

  @override
  ConsumerState<AddBikeScreen> createState() => _AddBikeScreenState();
}

class _AddBikeScreenState extends ConsumerState<AddBikeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _colorController = TextEditingController();
  final _yearController = TextEditingController();
  final _registrationController = TextEditingController();

  DateTime? _purchaseDate;
  DateTime? _insuranceExpiry;
  DateTime? _pucExpiry;

  bool _isLoading = false;
  bool _isSaving = false;

  bool get _isEditing => widget.bikeId != null;

  @override
  void initState() {
    super.initState();

    if (_isEditing) {
      _loadBike();
    }
  }

  Future<void> _loadBike() async {
    setState(() => _isLoading = true);

    try {
      final bike = await ref.read(bikeDetailProvider(widget.bikeId!).future);

      if (!mounted) return;

      if (bike == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Bike not found')));
        context.pop();
        return;
      }

      _brandController.text = bike.brand;
      _modelController.text = bike.model;
      _colorController.text = bike.color ?? '';
      _yearController.text = bike.manufacturingYear?.toString() ?? '';
      _registrationController.text = bike.registrationNumber ?? '';

      setState(() {
        _purchaseDate = bike.purchaseDate;
        _insuranceExpiry = bike.insuranceExpiry;
        _pucExpiry = bike.pucExpiry;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not load bike: $error')));
      context.pop();
    }
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _colorController.dispose();
    _yearController.dispose();
    _registrationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required String dateType}) async {
    final now = DateTime.now();

    final currentDate = switch (dateType) {
      'purchase' => _purchaseDate,
      'insurance' => _insuranceExpiry,
      'puc' => _pucExpiry,
      _ => null,
    };

    final picked = await showDatePicker(
      context: context,
      initialDate: currentDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    setState(() {
      switch (dateType) {
        case 'purchase':
          _purchaseDate = picked;
          break;
        case 'insurance':
          _insuranceExpiry = picked;
          break;
        case 'puc':
          _pucExpiry = picked;
          break;
      }
    });
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Not selected';
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _saveBike() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final registration = _registrationController.text
        .replaceAll(RegExp(r'\s+'), '')
        .toUpperCase();

    try {
      final repository = ref.read(bikesRepositoryProvider);

      if (registration.isNotEmpty) {
        final existingBikes = await repository.watchAll().first;

        final duplicate = existingBikes.any(
          (bike) =>
              bike.registrationNumber?.toUpperCase() == registration &&
              bike.id != widget.bikeId,
        );

        if (duplicate) {
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('This registration number already exists.'),
            ),
          );

          setState(() => _isSaving = false);
          return;
        }
      }

      final brand = _brandController.text.trim();
      final model = _modelController.text.trim();
      final color = _colorController.text.trim().isEmpty
          ? null
          : _colorController.text.trim();
      final year = _yearController.text.trim().isEmpty
          ? null
          : int.parse(_yearController.text.trim());

      late final int savedBikeId;

      if (_isEditing) {
        final updatedBike = Bike(
          id: widget.bikeId!,
          brand: brand,
          model: model,
          color: color,
          manufacturingYear: year,
          registrationNumber: registration.isEmpty ? null : registration,
          purchaseDate: _purchaseDate,
          insuranceExpiry: _insuranceExpiry,
          pucExpiry: _pucExpiry,
        );

        await repository.update(updatedBike);
        savedBikeId = widget.bikeId!;
      } else {
        final newBike = BikesCompanion.insert(
          brand: brand,
          model: model,
          color: Value(color),
          manufacturingYear: Value(year),
          registrationNumber: Value(registration.isEmpty ? null : registration),
          purchaseDate: Value(_purchaseDate),
          insuranceExpiry: Value(_insuranceExpiry),
          pucExpiry: Value(_pucExpiry),
        );

        savedBikeId = await repository.add(newBike);
      }

      final notificationService = NotificationService.instance;

      // Request permission to display notifications.
      final notificationsEnabled = await notificationService
          .areNotificationsEnabled();

      if (!notificationsEnabled) {
        await notificationService.requestNotificationPermission();
      }

      // Request exact alarm access if needed.
      final exactAccess = await notificationService.canScheduleExactAlarms();

      if (!exactAccess) {
        await notificationService.requestExactAlarmPermission();
      }

      final notificationsGranted = await notificationService
          .areNotificationsEnabled();

      final exactAccessGranted = await notificationService
          .canScheduleExactAlarms();

      debugPrint('Atrium notifications enabled: $notificationsGranted');
      debugPrint('Atrium exact alarm access: $exactAccessGranted');

      final scheduler = BikeNotificationScheduler(notificationService);

      await scheduler.scheduleInsurance(
        bikeId: savedBikeId,
        brand: brand,
        model: model,
        insuranceExpiry: _insuranceExpiry,
      );

      await scheduler.schedulePuc(
        bikeId: savedBikeId,
        brand: brand,
        model: model,
        pucExpiry: _pucExpiry,
      );

      await scheduler.schedulePurchaseAnniversary(
        bikeId: savedBikeId,
        brand: brand,
        model: model,
        purchaseDate: _purchaseDate,
      );

      if (!mounted) return;

      ref.invalidate(bikesStreamProvider);

      if (_isEditing) {
        ref.invalidate(bikeDetailProvider(widget.bikeId!));
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Bike updated successfully'
                : 'Bike added successfully',
          ),
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not save bike: $error')));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Bike' : 'Add Bike')),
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
                      controller: _brandController,
                      decoration: const InputDecoration(
                        labelText: 'Brand',
                        hintText: 'e.g. Hero, Honda, Yamaha',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Please enter the brand'
                          : null,
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _modelController,
                      decoration: const InputDecoration(
                        labelText: 'Model',
                        hintText: 'e.g. Splendor Plus',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Please enter the model'
                          : null,
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _colorController,
                      decoration: const InputDecoration(
                        labelText: 'Colour (optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _yearController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Manufacturing year (optional)',
                        hintText: 'e.g. 2014',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;

                        final year = int.tryParse(value);
                        if (year == null ||
                            year < 1900 ||
                            year > DateTime.now().year) {
                          return 'Enter a valid manufacturing year';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _registrationController,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9]'),
                        ),
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) => newValue.copyWith(
                            text: newValue.text.toUpperCase(),
                            selection: newValue.selection,
                          ),
                        ),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Registration number (optional)',
                        hintText: 'e.g. KL01AB1234',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 24),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Purchase date'),
                      subtitle: Text(_formatDate(_purchaseDate)),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: () => _pickDate(dateType: 'purchase'),
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Insurance expiry'),
                      subtitle: Text(_formatDate(_insuranceExpiry)),
                      trailing: const Icon(Icons.event),
                      onTap: () => _pickDate(dateType: 'insurance'),
                    ),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('PUC certificate expiry'),
                      subtitle: Text(_formatDate(_pucExpiry)),
                      trailing: const Icon(Icons.event),
                      onTap: () => _pickDate(dateType: 'puc'),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _saveBike,
                        child: Text(
                          _isSaving
                              ? 'Saving...'
                              : _isEditing
                              ? 'Update Bike'
                              : 'Save Bike',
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
