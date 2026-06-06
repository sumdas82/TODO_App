import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseService _databaseService = DatabaseService();
  List<Task> _allTasks = [];
  List<Task> _filteredTasks = [];
  String _searchQuery = '';
  String _filterCategory = 'all';
  String _sortBy = 'date';

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final tasks = await _databaseService.getAllTasks();
      setState(() {
        _allTasks = tasks;
        _applyFiltersAndSort();
      });
    } catch (e) {
      print('Error loading tasks: $e');
    }
  }

  void _applyFiltersAndSort() {
    List<Task> filtered = List.from(_allTasks);

    // Apply search
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((task) {
        return task.title.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply category filter
    if (_filterCategory != 'all') {
      final categoryIndex = Category.values.indexWhere(
        (cat) => cat.name == _filterCategory,
      );
      if (categoryIndex >= 0) {
        filtered = filtered.where((task) {
          return task.category.index == categoryIndex;
        }).toList();
      }
    }

    // Apply sorting
    if (_sortBy == 'date') {
      filtered.sort((a, b) {
        if (a.dueDate == null && b.dueDate == null) return 0;
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
    } else if (_sortBy == 'priority') {
      filtered.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    } else if (_sortBy == 'creation') {
      filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }

    setState(() {
      _filteredTasks = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName), elevation: 0),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                  _applyFiltersAndSort();
                });
              },
              decoration: InputDecoration(
                hintText: AppStrings.search,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                            _applyFiltersAndSort();
                          });
                        },
                      )
                    : null,
              ),
            ),
          ),

          // Filter and sort dropdowns
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                // Category filter dropdown
                Expanded(
                  child: DropdownButton<String>(
                    value: _filterCategory,
                    isExpanded: true,
                    items: [
                      const DropdownMenuItem(
                        value: 'all',
                        child: Text('All Categories'),
                      ),
                      ...Category.values.map((cat) {
                        return DropdownMenuItem(
                          value: cat.name,
                          child: Text(
                            cat.name.replaceFirst(
                              cat.name[0],
                              cat.name[0].toUpperCase(),
                            ),
                          ),
                        );
                      }),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _filterCategory = value;
                          _applyFiltersAndSort();
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Sort dropdown
                Expanded(
                  child: DropdownButton<String>(
                    value: _sortBy,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'date', child: Text('By Date')),
                      DropdownMenuItem(
                        value: 'priority',
                        child: Text('By Priority'),
                      ),
                      DropdownMenuItem(
                        value: 'creation',
                        child: Text('By Created'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _sortBy = value;
                          _applyFiltersAndSort();
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Task list
          Expanded(
            child: _filteredTasks.isEmpty
                ? Center(child: Text(AppStrings.noTasks))
                : ListView.builder(
                    itemCount: _filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = _filteredTasks[index];
                      return ListTile(
                        title: Text(task.title),
                        subtitle: Text(task.description ?? 'No description'),
                        leading: Checkbox(
                          value: task.isCompleted,
                          onChanged: (value) {
                            // We'll handle this later
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // FAB button to add task
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Add task');
        },
        tooltip: AppStrings.addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}
