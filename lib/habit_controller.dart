import 'package:flutter/foundation.dart';
import 'habit.dart';

class HabitController extends ChangeNotifier {
  final List<Habit> _habits = [
    Habit(id: '1', title: 'Drink 2L Water', category: 'Health', isCompleted: true),
    Habit(id: '2', title: 'Read 15 Pages', category: 'Learning', isCompleted: false),
    Habit(id: '3', title: '30-Min Workout', category: 'Fitness', isCompleted: false),
    Habit(id: '4', title: 'Meditate 10 Mins', category: 'Mindset', isCompleted: false),
  ];

  String _selectedCategory = 'Health';
  final List<String> categories = ['Health', 'Fitness', 'Learning', 'Mindset', 'Work'];

  List<Habit> get habits => _habits;
  String get selectedCategory => _selectedCategory;

  double get completionPercentage {
    if (_habits.isEmpty) return 0.0;
    final completedCount = _habits.where((h) => h.isCompleted).length;
    return completedCount / _habits.length;
  }

  int get completedCount => _habits.where((h) => h.isCompleted).length;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleHabit(String id) {
    final habit = _habits.firstWhere((h) => h.id == id);
    habit.isCompleted = !habit.isCompleted;
    notifyListeners();
  }

  void addHabit(String title) {
    if (title.trim().isEmpty) return;
    _habits.add(
      Habit(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title.trim(),
        category: _selectedCategory,
      ),
    );
    notifyListeners();
  }

  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    notifyListeners();
  }

  void resetAll() {
    for (var habit in _habits) {
      habit.isCompleted = false;
    }
    notifyListeners();
  }
}