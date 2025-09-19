import 'package:flutter/material.dart';
import 'package:todo_craft/views/bmi_screen.dart';
import 'package:todo_craft/views/calculator_screen.dart';
import 'package:todo_craft/views/counter_screen.dart';
import 'package:todo_craft/views/todo_list_screen.dart';
import 'package:todo_craft/models/todo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.apps_rounded,
              color: Theme.of(context).primaryColor,
              size: 28,
            ),
            const SizedBox(width: 12),
            Text(
              'MiniTools',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              
              // Main grid of tools
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Determine the number of columns based on width
                    int crossAxisCount;
                    if (constraints.maxWidth < 600) {
                      crossAxisCount = 2; // Phone
                    } else if (constraints.maxWidth < 900) {
                      crossAxisCount = 3; // Tablet
                    } else {
                      crossAxisCount = 4; // Desktop or large tablet
                    }
                    
                    return GridView.count(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: constraints.maxWidth < 600 ? 1.0 : 1.2,
                      children: [
                        _buildToolCard(
                          context: context,
                          title: 'Counter',
                          subtitle: 'Simple counter app',
                          icon: Icons.plus_one,
                          color: Colors.blue,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CounterScreen()),
                          ),
                        ),
                        _buildToolCard(
                          context: context,
                          title: 'Calculator',
                          subtitle: 'Basic calculations',
                          icon: Icons.calculate_outlined,
                          color: Colors.green,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CalculatorScreen()),
                          ),
                        ),
                        _buildToolCard(
                          context: context,
                          title: 'BMI Calculator',
                          subtitle: 'Check your BMI',
                          icon: Icons.monitor_weight_outlined,
                          color: Colors.orange,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const BmiScreen()),
                          ),
                        ),
                        _buildToolCard(
                          context: context,
                          title: 'Todo List',
                          subtitle: 'Manage your tasks',
                          icon: Icons.checklist_rounded,
                          color: Colors.purple,
                          onTap: () {
                            // Create empty todos list
                            final List<Todo> emptyTodos = [];
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TodoListScreen(
                                  todos: emptyTodos, 
                                  onTodoTap: (index) {},
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToolCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;
    
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.7),
                color,
              ],
            ),
          ),
          padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: isSmallScreen ? 40 : 48,
                color: Colors.white,
              ),
              SizedBox(height: isSmallScreen ? 8 : 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isSmallScreen ? 16 : 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (!isSmallScreen) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
