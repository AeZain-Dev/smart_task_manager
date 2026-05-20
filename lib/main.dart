import 'package:flutter/material.dart';

void main() {
  runApp(const SmartTaskManagerApp());
}

class SmartTaskManagerApp extends StatefulWidget {
  const SmartTaskManagerApp({super.key});

  @override
  State<SmartTaskManagerApp> createState() => _SmartTaskManagerAppState();
}

class _SmartTaskManagerAppState extends State<SmartTaskManagerApp> {
  bool _isDarkMode = true; // Bonus Feature: Dark Mode Toggle

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Task Manager',
      theme: _isDarkMode 
          ? ThemeData.dark().copyWith(
              primaryColor: Colors.teal,
              scaffoldBackgroundColor: const Color(0xff121212),
              colorScheme: const ColorScheme.dark(primary: Colors.teal),
            )
          : ThemeData.light().copyWith(
              primaryColor: Colors.teal,
              scaffoldBackgroundColor: Colors.white,
              colorScheme: const ColorScheme.light(primary: Colors.teal),
            ),
      home: LoginScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: (val) => setState(() => _isDarkMode = val),
      ),
    );
  }
}

// ==================== SCREEN 1: LOGIN SYSTEM ====================
class LoginScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  const LoginScreen({super.key, required this.isDarkMode, required this.onThemeChanged});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => TaskDashboardScreen(
            isDarkMode: widget.isDarkMode,
            onThemeChanged: widget.onThemeChanged,
            userEmail: _emailController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Task Manager'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => widget.onThemeChanged(!widget.isDarkMode),
          )
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.assignment_turned_in, size: 85, color: Colors.teal),
                const SizedBox(height: 16),
                const Text('Task Master', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const Text('Organize your daily workflow seamlessly', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 40),
                
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) => (val == null || !val.contains('@')) ? 'Enter a valid email' : null,
                ),
                const SizedBox(height: 16),
                
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) => (val == null || val.length < 6) ? 'Password must be 6+ characters' : null,
                ),
                const SizedBox(height: 24),
                
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Secure Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== SCREEN 2: TASK DASHBOARD ====================
class TaskDashboardScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final String userEmail;
  const TaskDashboardScreen({super.key, required this.isDarkMode, required this.onThemeChanged, required this.userEmail});

  @override
  State<TaskDashboardScreen> createState() => _TaskDashboardScreenState();
}

class _TaskDashboardScreenState extends State<TaskDashboardScreen> {
  // Simulating Local Storage Data Handling
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Complete MAD Project Report', 'category': 'University', 'isDone': false, 'priority': 'High'},
    {'title': 'Review Database Exam Questions', 'category': 'Studies', 'isDone': true, 'priority': 'Medium'},
    {'title': 'Fix App UI Grid Alignment', 'category': 'Development', 'isDone': false, 'priority': 'Low'},
  ];

  final _taskController = TextEditingController();
  final _categoryController = TextEditingController();
  String _selectedPriority = 'Medium';

  void _addNewTask() {
    if (_taskController.text.isNotEmpty) {
      setState(() {
        _tasks.add({
          'title': _taskController.text,
          'category': _categoryController.text.isEmpty ? 'General' : _categoryController.text,
          'isDone': false,
          'priority': _selectedPriority,
        });
        _taskController.clear();
        _categoryController.clear();
      });
      Navigator.pop(context);
    }
  }

  void _showAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 24, left: 24, right: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Create New Smart Task', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 16),
            TextField(
              controller: _taskController,
              decoration: InputDecoration(
                hintText: 'What needs to be done?',
                labelText: 'Task Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _categoryController,
              decoration: InputDecoration(
                hintText: 'e.g., University, Work',
                labelText: 'Category',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedPriority,
              items: ['High', 'Medium', 'Low'].map((p) => DropdownMenuItem(value: p, child: Text('$p Priority'))).toList(),
              onChanged: (val) => setState(() => _selectedPriority = val!),
              decoration: InputDecoration(
                labelText: 'Task Urgency Level',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _addNewTask,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                child: const Text('Save Task Asset', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Dashboard'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => widget.onThemeChanged(!widget.isDarkMode),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('User: ${widget.userEmail}', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
                Text('Tasks: ${_tasks.length}', style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Checkbox(
                        activeColor: Colors.teal,
                        value: task['isDone'],
                        onChanged: (val) => setState(() => task['isDone'] = val),
                      ),
                      title: Text(
                        task['title'],
                        style: TextStyle(
                          decoration: task['isDone'] ? TextDecoration.lineThrough : null,
                          color: task['isDone'] ? Colors.grey : null,
                        ),
                      ),
                      subtitle: Text('Scope: ${task['category']} | Matrix: ${task['priority']}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, color: Colors.teal, size: 16),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TaskDetailScreen(task: task),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskSheet,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// ==================== SCREEN 3: TASK DETAILS VIEW ====================
class TaskDetailScreen extends StatelessWidget {
  final Map<String, dynamic> task;
  const TaskDetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Specifications'), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Icon(Icons.assignment, size: 100, color: Colors.teal)),
            const SizedBox(height: 24),
            const Text('Task Meta Title', style: TextStyle(color: Colors.grey, fontSize: 13)),
            Text(task['title'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Divider(height: 40),
            _buildSpecRow('Operational Category', task['category']),
            _buildSpecRow('Priority Urgency', task['priority']),
            _buildSpecRow('Current Status', task['isDone'] ? 'Execution Completed' : 'Pending Action'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.teal)),
                child: const Text('Return to Dashboard', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          Text(value, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}