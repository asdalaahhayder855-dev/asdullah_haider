import 'package:flutter/material.dart';
import '../data/meal_database.dart';
import '../models/meal.dart';
import 'meal_tile.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final _db = MealDatabase.instance;
  late Future<List<SavedMeal>> _meals = _db.getAll();

  Future<void> _change(Future<void> action) async {
    await action;
    if (!mounted) return;
    setState(() {
      _meals = _db.getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SavedMeal>>(
      future: _meals,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('تعذر قراءة قاعدة البيانات'));
        }
        final meals = snapshot.data;
        if (meals == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (meals.isEmpty) {
          return const Center(child: Text('أضف أكلة من صفحة البحث'));
        }
        return ListView.builder(
          itemCount: meals.length,
          itemBuilder: (_, i) {
            final meal = meals[i];
            return MealTile(
              meal: meal,
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                Checkbox(
                  value: meal.isCooked,
                  onChanged: (v) => _change(_db.setCooked(meal.id, v ?? false)),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  tooltip: 'حذف',
                  onPressed: () => _change(_db.delete(meal.id)),
                ),
              ]),
            );
          },
        );
      },
    );
  }
}
