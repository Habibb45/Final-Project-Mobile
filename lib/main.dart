import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'screens/home_screen.dart';
import 'screens/workouts_screen.dart';
import 'screens/add_workout_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const FitMateApp());
}

class FitMateApp extends StatelessWidget {
  const FitMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00796B)),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: const MainScaffold(),
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  void _selectScreen(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  Future<void> _openAddWorkout() async {
    Navigator.pop(context);

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddWorkoutScreen()),
    );

    if (result == true) {
      setState(() => _selectedIndex = 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [const HomeScreen(), const WorkoutsScreen()];

    final titles = ['Home', 'My Workouts'];

    return Scaffold(
      appBar: AppBar(title: Text(titles[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF00796B)),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'FitMate',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => _selectScreen(0),
            ),
            ListTile(
              leading: const Icon(Icons.fitness_center),
              title: const Text('My Workouts'),
              onTap: () => _selectScreen(1),
            ),

            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Add Workout'),
              onTap: _openAddWorkout,
            ),
          ],
        ),
      ),
      body: screens[_selectedIndex],
    );
  }
}
