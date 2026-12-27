import 'package:flutter/material.dart';
import '../data/meal_database.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _api = MealApi();
  final _controller = TextEditingController();
  List<Meal> _meals = [];
  bool _loading = false;
  String _message = 'ابحث عن أكلة بالإنجليزية، مثل chicken';

  Future<void> _search() async {
    final query = _controller.text.trim();
    if (query.isEmpty || _loading) return;
    setState(() => _loading = true);
    try {
      final meals = await _api.search(query);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _message = 'لا توجد نتائج';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _meals = [];
        _message = 'تعذر البحث. تحقق من الإنترنت وحاول مجدداً';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save(Meal meal) async {
    final added = await MealDatabase.instance.add(SavedMeal.fromMeal(meal));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(added ? 'تم حفظ الأكلة' : 'الأكلة محفوظة مسبقاً')));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _search(),
          decoration: InputDecoration(
            labelText: 'اسم الأكلة',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
                icon: const Icon(Icons.search), onPressed: _search),
          ),
        ),
      ),
      Expanded(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _meals.isEmpty
                ? Center(child: Text(_message))
                : ListView.builder(
                    itemCount: _meals.length,
                    itemBuilder: (_, i) => MealTile(
                      meal: _meals[i],
                      trailing: IconButton(
                        icon: const Icon(Icons.bookmark_add),
                        tooltip: 'حفظ',
                        onPressed: () => _save(_meals[i]),
                      ),
                    ),
                  ),
      ),
    ]);
  }
}
