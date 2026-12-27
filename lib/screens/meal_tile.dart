import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealTile extends StatelessWidget {
  final Meal meal;
  final Widget trailing;
  const MealTile({super.key, required this.meal, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(meal.image,
            width: 52,
            errorBuilder: (_, __, ___) => const Icon(Icons.restaurant)),
        title: Text(meal.title),
        subtitle: Text(meal.subtitle),
        trailing: trailing,
        // tap to read the recipe
        onTap: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(meal.title),
            content: SingleChildScrollView(
              child: Text(meal.instructions,
                  textDirection: TextDirection.ltr),
            ),
          ),
        ),
      ),
    );
  }
}
