import 'package:flutter/material.dart';

import '../data/db_helper.dart';
import '../models/workout.dart';
import '../widgets/workout_card.dart';
import 'add_workout_screen.dart';
import 'workout_details_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  final DbHelper _db = DbHelper.instance;
  late Future<List<Workout>> _workoutsFuture;

  @override
  @override
  void initState() {
    super.initState();
    _workoutsFuture = _db.getWorkouts();
  }

  void _refreshWorkouts() {
    setState(() {
      _workoutsFuture = _db.getWorkouts();
    });
  }

  Future<void> _goToAddWorkout({Workout? workout}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddWorkoutScreen(existingWorkout: workout),
      ),
    );

    if (result == true) {
      _refreshWorkouts();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            workout == null
                ? 'Workout added successfully.'
                : 'Workout updated successfully.',
          ),
        ),
      );
    }
  }

  Future<void> _deleteWorkout(Workout workout) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Workout'),
        content: Text('Are you sure you want to delete "${workout.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _db.deleteWorkout(workout.id!);
      _refreshWorkouts();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Workout deleted.')));
    }
  }

  void _openDetails(Workout workout) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WorkoutDetailsScreen(workout: workout)),
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Workout>>(
        future: _workoutsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final workouts = snapshot.data ?? [];

          if (workouts.isEmpty) {
            return Center(
              child: TextButton.icon(
                onPressed: () => _goToAddWorkout(),
                icon: const Icon(Icons.add),
                label: const Text('Add your first workout'),
              ),
            );
          }

          return ListView.builder(
            itemCount: workouts.length,
            itemBuilder: (ctx, index) {
              final workout = workouts[index];
              return WorkoutCard(
                workout: workout,
                onTap: () => _openDetails(workout),
                onEdit: () => _goToAddWorkout(workout: workout),
                onDelete: () => _deleteWorkout(workout),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _goToAddWorkout(),
        icon: const Icon(Icons.add),
        label: const Text('Add Workout'),
      ),
    );
  }
}
