import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/error_retry.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealService _service = MealService();

  bool _isLoading = false;
  String? _errorMessage;
  List<Meal> _meals = [];
  final Set<String> _markedMealIds = {};
  bool _showMarkedOnly = false;

  final TextEditingController _searchController = TextEditingController();
  SearchFilter _searchFilter = SearchFilter.all;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final meals = await _service.fetchMeals();
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TH3 – Hà Tuấn Phong – 2351060477'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: _showMarkedOnly ? 'Xem tất cả món' : 'Xem món đã đánh dấu',
            icon: Icon(
              _showMarkedOnly ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: () {
              setState(() {
                _showMarkedOnly = !_showMarkedOnly;
              });
            },
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return ErrorRetry(
        message: _errorMessage!,
        onRetry: _loadMeals,
      );
    }

    if (_meals.isEmpty) {
      return const Center(
        child: Text('Không có dữ liệu món ăn.'),
      );
    }

    final baseMeals = _baseMeals();

    if (_showMarkedOnly && baseMeals.isEmpty) {
      return Column(
        children: [
          _buildSearchBar(context),
          const Expanded(
            child: Center(
              child: Text('Chưa có món ăn được đánh dấu.'),
            ),
          ),
        ],
      );
    }

    final filteredMeals = _filteredMeals(baseMeals);

    if (filteredMeals.isEmpty) {
      return Column(
        children: [
          _buildSearchBar(context),
          const Expanded(
            child: Center(
              child: Text('Không tìm thấy món ăn phù hợp.'),
            ),
          ),
        ],
      );
    }

    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: RefreshIndicator(
        onRefresh: _loadMeals,
        child: Column(
          children: [
            _buildSearchBar(context),
            Expanded(
              child: GridView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: filteredMeals.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final meal = filteredMeals[index];
                  return MealCard(
                    meal: meal,
                    isMarked: _markedMealIds.contains(meal.id),
                    onToggleMark: () => _toggleMarked(meal),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => MealDetailScreen(meal: meal),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Tìm kiếm món ăn',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 12),
          DropdownButton<SearchFilter>(
            value: _searchFilter,
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _searchFilter = value;
              });
            },
            items: const [
              DropdownMenuItem(
                value: SearchFilter.all,
                child: Text('Tất cả'),
              ),
              DropdownMenuItem(
                value: SearchFilter.name,
                child: Text('Tên món'),
              ),
              DropdownMenuItem(
                value: SearchFilter.area,
                child: Text('Quốc gia'),
              ),
              DropdownMenuItem(
                value: SearchFilter.tags,
                child: Text('Thẻ loại'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Meal> _filteredMeals(List<Meal> baseMeals) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return baseMeals;
    }

    switch (_searchFilter) {
      case SearchFilter.all:
        return baseMeals.where((meal) {
          final name = meal.name.toLowerCase();
          final area = meal.area.toLowerCase();
          final tags = (meal.tags ?? '').toLowerCase();
          return name.contains(query) ||
              area.contains(query) ||
              tags.contains(query);
        }).toList();
      case SearchFilter.name:
        return baseMeals
            .where((meal) => meal.name.toLowerCase().contains(query))
            .toList();
      case SearchFilter.area:
        return baseMeals
            .where((meal) => meal.area.toLowerCase().contains(query))
            .toList();
      case SearchFilter.tags:
        return baseMeals.where((meal) {
          final tags = (meal.tags ?? '').toLowerCase();
          return tags.contains(query);
        }).toList();
    }
  }

  List<Meal> _baseMeals() {
    if (!_showMarkedOnly) {
      return _meals;
    }

    return _meals.where((meal) => _markedMealIds.contains(meal.id)).toList();
  }

  void _toggleMarked(Meal meal) {
    setState(() {
      if (_markedMealIds.contains(meal.id)) {
        _markedMealIds.remove(meal.id);
      } else {
        _markedMealIds.add(meal.id);
      }
    });
  }
}

enum SearchFilter {
  all,
  name,
  area,
  tags,
}
