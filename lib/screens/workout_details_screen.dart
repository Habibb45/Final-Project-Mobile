import 'package:flutter/material.dart';

import '../models/workout.dart';

class WorkoutDetailsScreen extends StatelessWidget {
  final Workout workout;

  const WorkoutDetailsScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(workout.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              workout.type,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Favorite: '),
                Icon(
                  workout.isFavorite ? Icons.star : Icons.star_border,
                  color: workout.isFavorite ? Colors.orange : Colors.grey,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Exercises & history will be added here later.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
