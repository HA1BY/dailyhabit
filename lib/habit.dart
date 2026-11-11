class Habit {
  final String id;
  String title;
  String category;
  bool isCompleted;

  Habit({
    required this.id,
    required this.title,
    required this.category,
    this.isCompleted = false,
  });
}