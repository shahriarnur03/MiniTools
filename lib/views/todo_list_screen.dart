import 'package:flutter/material.dart';
import 'package:todo_craft/models/todo.dart';

// Utility class to generate colors from strings
class ColorUtils {
  static Color stringToColor(String input) {
    // Create a hash from the string
    int hash = 0;
    for (int i = 0; i < input.length; i++) {
      hash = input.codeUnitAt(i) + ((hash << 5) - hash);
    }
    
    // Create a pastel color based on the hash
    final hue = (hash % 360).abs() / 360;
    return HSLColor.fromAHSL(1.0, hue * 360, 0.7, 0.8).toColor();
  }
}

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key, required this.todos, required this.onTodoTap});
  final List<Todo> todos;
  final Function(int) onTodoTap;

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> with SingleTickerProviderStateMixin {
  late List<Todo> _todos;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  late TabController _tabController;
  bool _isFormVisible = false;
  int _activeTabIndex = 0;
  
  @override
  void initState() {
    super.initState();
    _todos = List.from(widget.todos);
    _tabController = TabController(length: 3, vsync: this);
    
    // Listen to tab changes
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _activeTabIndex = _tabController.index;
        });
      }
    });
  }
  
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // Filter todos based on active tab
  List<Todo> get _filteredTodos {
    switch (_activeTabIndex) {
      case 0: // All tasks
        return _todos;
      case 1: // Active tasks
        return _todos.where((todo) => !todo.isCompleted).toList();
      case 2: // Completed tasks
        return _todos.where((todo) => todo.isCompleted).toList();
      default:
        return _todos;
    }
  }

  // Add a new todo
  void _addTodo() {
    if (_titleController.text.isEmpty) return;
    
    setState(() {
      _todos.add(Todo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        isCompleted: false,
      ));
      
      // Clear form
      _titleController.clear();
      _descriptionController.clear();
      
      // Hide form
      _isFormVisible = false;
    });
  }
  
  // Toggle todo completion status
  void _toggleTodo(int index) {
    setState(() {
      _todos[index].toggleCompleted();
    });
    widget.onTodoTap(index);
  }
  
  // Delete a todo
  void _deleteTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'Tasks',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
          ],
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.5),
          indicatorColor: theme.colorScheme.primary,
          indicatorSize: TabBarIndicatorSize.label,
        ),
      ),
      body: Column(
        children: [
          // Form section (conditionally visible)
          _isFormVisible
              ? Container(
                  padding: const EdgeInsets.all(16.0),
                  child: _buildAddTodoForm(),
                )
              : Container(),
          
          // Todo list
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _buildTodoListContent(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isFormVisible = !_isFormVisible;
          });
        },
        backgroundColor: theme.colorScheme.primary,
        child: Icon(
          _isFormVisible ? Icons.close : Icons.add,
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
  
  Widget _buildAddTodoForm() {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Task Title',
                hintText: 'What needs to be done?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.edit_note, color: theme.colorScheme.primary),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'Add details (optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.description_outlined, color: theme.colorScheme.primary),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addTodo,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Create Task',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTodoListContent() {
    final theme = Theme.of(context);
    
    if (_filteredTodos.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _activeTabIndex == 2 ? Icons.done_all : Icons.check_circle_outline,
              size: 80,
              color: theme.colorScheme.primary.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              _activeTabIndex == 0
                  ? 'No tasks yet!\nAdd a task to get started.'
                  : _activeTabIndex == 1
                      ? 'No active tasks.\nTime to relax!'
                      : 'No completed tasks.\nTime to be productive!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      itemCount: _filteredTodos.length,
      itemBuilder: (context, index) {
        final todo = _filteredTodos[index];
        // Find the real index in the full list for correct operations
        final actualIndex = _todos.indexOf(todo);
        return _buildTaskCard(todo, actualIndex);
      },
    );
  }
  
  Widget _buildTaskCard(Todo todo, int index) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    // Determine the card color based on completion status
    final cardColor = todo.isCompleted
        ? colorScheme.surfaceContainerHighest.withOpacity(0.5)
        : colorScheme.surface;
    
    // Generate a color for the left border based on the todo title
    final borderColor = ColorUtils.stringToColor(todo.title);
        
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => _toggleTodo(index),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: borderColor,
                width: 6,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Checkbox
                Checkbox(
                  value: todo.isCompleted,
                  onChanged: (_) => _toggleTodo(index),
                  activeColor: colorScheme.primary,
                ),
                const SizedBox(width: 12),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        todo.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          decoration: todo.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                          color: todo.isCompleted
                              ? colorScheme.onSurface.withOpacity(0.5)
                              : colorScheme.onSurface,
                        ),
                      ),
                      if (todo.description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          todo.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: todo.isCompleted
                                ? colorScheme.onSurface.withOpacity(0.4)
                                : colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(todo.createdAt),
                        style: TextStyle(
                          fontSize: 12,
                          color: colorScheme.onSurface.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                // Delete button
                IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    color: colorScheme.error,
                  ),
                  onPressed: () => _deleteTodo(index),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    // Format date to a readable format
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(date.year, date.month, date.day);
    
    if (taskDate == today) {
      return 'Today';
    } else if (taskDate == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
