import 'package:flutter/material.dart';

import '../models/tech.dart';

class AddTechDialog extends StatefulWidget {
  const AddTechDialog({super.key});

  @override
  State<AddTechDialog> createState() => _AddTechDialogState();
}

class _AddTechDialogState extends State<AddTechDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _platformController = TextEditingController();
  final _langController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedColor;
  bool _dateError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _platformController.dispose();
    _langController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateError = false;
      });
    }
  }

  void _save() {
    final formValid = _formKey.currentState!.validate();
    setState(() => _dateError = _selectedDate == null);
    if (!formValid || _selectedDate == null) return;

    final tech = Tech(
      name: _nameController.text.trim(),
      platform: _platformController.text.trim(),
      lang: _langController.text.trim(),
      date: _selectedDate!,
      color: colorOptions[_selectedColor]!,
    );
    Navigator.of(context).pop(tech);
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Wajib diisi' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Tech'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const Key('nameField'),
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Tech Name'),
                validator: _required,
              ),
              TextFormField(
                key: const Key('platformField'),
                controller: _platformController,
                decoration: const InputDecoration(labelText: 'Platform'),
                validator: _required,
              ),
              TextFormField(
                key: const Key('langField'),
                controller: _langController,
                decoration: const InputDecoration(labelText: 'Lang'),
                validator: _required,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedDate == null
                          ? 'No date selected'
                          : formatDate(_selectedDate!),
                      style: TextStyle(
                        color: _dateError
                            ? Theme.of(context).colorScheme.error
                            : null,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: _pickDate,
                    child: const Text('Select Date'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                key: const Key('colorDropdown'),
                initialValue: _selectedColor,
                hint: const Text('Choose Color'),
                items: colorOptions.entries
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.key,
                        child: Row(
                          children: [
                            CircleAvatar(backgroundColor: e.value, radius: 8),
                            const SizedBox(width: 8),
                            Text(e.key),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedColor = value),
                validator: (value) => value == null ? 'Pilih warna' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.tonal(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
