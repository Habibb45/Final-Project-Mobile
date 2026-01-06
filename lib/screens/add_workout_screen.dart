import 'package:flutter/material.dart';

import '../data/db_helper.dart';
import '../models/workout.dart';

class AddWorkoutScreen extends StatefulWidget {
  final Workout? existingWorkout;

  const AddWorkoutScreen({super.key, this.existingWorkout});

  @override
  State<AddWorkoutScreen> createState() => _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends State<AddWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _selectedType = 'Strength';
  bool _isFavorite = false;

  final DbHelper _db = DbHelper.instance;

  @override
  void initState() {
    super.initState();
    if (widget.existingWorkout != null) {
      final w = widget.existingWorkout!;
      _nameController.text = w.name;
      _selectedType = w.type;
      _isFavorite = w.isFavorite;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveWorkout() async {
    if (!_formKey.currentState!.validate()) return;

    final workout = Workout(
      id: widget.existingWorkout?.id,
      name: _nameController.text.trim(),
      type: _selectedType,
      isFavorite: _isFavorite,
    );

    if (widget.existingWorkout == null) {
      await _db.insertWorkout(workout);
    } else {
      await _db.updateWorkout(workout);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingWorkout != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Workout' : 'Add Workout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Workout Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a workout name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Workout Type',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Strength', child: Text('Strength')),
                  DropdownMenuItem(value: 'Cardio', child: Text('Cardio')),
                  DropdownMenuItem(value: 'HIIT', child: Text('HIIT')),
                  DropdownMenuItem(
                    value: 'Flexibility',
                    child: Text('Flexibility'),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedType = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Mark as favorite'),
                value: _isFavorite,
                onChanged: (value) {
                  setState(() {
                    _isFavorite = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveWorkout,
                  child: Text(isEditing ? 'Save Changes' : 'Add Workout'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
