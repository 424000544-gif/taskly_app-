import 'package:flutter/material.dart';

void main() => runApp(const TasklyApp());

class TasklyApp extends StatelessWidget {
  const TasklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9395D3)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

class TaskItem {
  final String title;
  final String schedule;
  bool isDone;

  TaskItem({
    required this.title,
    required this.schedule,
    this.isDone = false,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _taskController = TextEditingController();
  String _selectedSchedule = 'Today  10:00 AM';
  int _selectedIndex = 0;

  final List<TaskItem> _tasks = [
    TaskItem(title: 'Math Assignment', schedule: 'Today  10:00 AM', isDone: true),
    TaskItem(title: 'Read Chapter 4', schedule: 'Today  2:00 PM'),
    TaskItem(title: 'Group Project Meeting', schedule: 'Tomorrow  4:00 PM'),
    TaskItem(title: 'Study for Physics Quiz', schedule: 'Tomorrow  4:00 PM'),
  ];

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _openAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Task', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _taskController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a task title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _selectedSchedule,
                decoration: const InputDecoration(
                  labelText: 'Schedule',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Today  10:00 AM', child: Text('Today  10:00 AM')),
                  DropdownMenuItem(value: 'Today  2:00 PM', child: Text('Today  2:00 PM')),
                  DropdownMenuItem(value: 'Tomorrow  4:00 PM', child: Text('Tomorrow  4:00 PM')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedSchedule = value);
                  }
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _taskController.clear();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  _tasks.add(
                    TaskItem(
                      title: _taskController.text.trim(),
                      schedule: _selectedSchedule,
                    ),
                  );
                  _taskController.clear();
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9395D3),
              foregroundColor: Colors.white,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _goToProfile([TaskItem? selectedTask]) {
    Navigator.pushNamed(
      context,
      '/profile',
      arguments: {
        'tasks': _tasks,
        'selectedTask': selectedTask,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final featuredTask = _tasks.isNotEmpty
        ? _tasks.first
        : TaskItem(title: 'No Tasks Yet', schedule: 'Today');

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF1E1E2C), width: 1.5),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(Icons.check, color: Color(0xFF1E1E2C), size: 22),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'TASKLY',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9395D3),
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => _goToProfile(),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color(0xFF1E1E2C),
                      backgroundImage: AssetImage('assets/images/avatar.png'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Good morning,',
                style: TextStyle(fontSize: 15, color: Color(0xFF6B7280)),
              ),
              const Text(
                'Jane Doe!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F2FC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.assignment_turned_in_outlined,
                        size: 34,
                        color: Color(0xFF4B5563),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Today's Task",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9395D3),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              featuredTask.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.access_time, size: 15, color: Color(0xFF4B5563)),
                                const SizedBox(width: 6),
                                Text(
                                  'DUE ${featuredTask.schedule.split('  ').last}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF4B5563),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send_outlined, color: Color(0xFF111827)),
                        onPressed: () => _goToProfile(featuredTask),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'MY Tasks',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  GestureDetector(
                    onTap: _openAddTaskDialog,
                    child: const Text(
                      '+ Add Task',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6366F1),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: _tasks.length,
                  separatorBuilder: (_, __) => const Divider(color: Color(0xFFF3F4F6), height: 1),
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => task.isDone = !task.isDone),
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: task.isDone ? const Color(0xFF111827) : Colors.transparent,
                                border: Border.all(
                                  color: const Color(0xFF111827),
                                  width: 2,
                                ),
                              ),
                              child: task.isDone
                                  ? const Icon(Icons.check, size: 17, color: Colors.white)
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF111827),
                                    decoration: task.isDone ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      size: 14,
                                      color: Color(0xFF111827),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      task.schedule,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.send_outlined, size: 20, color: Color(0xFF111827)),
                            onPressed: () => _goToProfile(task),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF111827),
        unselectedItemColor: const Color(0xFF4B5563),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          if (index == 3) {
            _goToProfile();
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Statistics'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final selectedTask = args?['selectedTask'] as TaskItem?;
    final taskTitle = selectedTask?.title ?? 'MATH Assignment';
    final taskSchedule = selectedTask?.schedule.split('  ').last ?? '10:00 AM';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 44,
                      backgroundColor: Color(0xFF1E1E2C),
                      backgroundImage: AssetImage('assets/images/avatar.png'),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Edit Profile',
                      style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Jane Doe',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.home_outlined, color: Color(0xFF111827), size: 28),
                title: const Text('Home', style: TextStyle(fontSize: 18)),
                onTap: () => Navigator.pop(context),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.calendar_month_outlined, color: Color(0xFF111827), size: 28),
                title: Text('Calendar', style: TextStyle(fontSize: 18)),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.folder_outlined, color: Color(0xFF111827), size: 28),
                title: Text('Files', style: TextStyle(fontSize: 18)),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.info_outline, color: Color(0xFF111827), size: 28),
                title: Text('About', style: TextStyle(fontSize: 18)),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.settings_outlined, color: Color(0xFF111827), size: 28),
                title: Text('Settings', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.send_outlined, size: 20, color: Color(0xFF111827)),
                  const SizedBox(width: 10),
                  Text(
                    taskTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Text(
                    "Today's Task",
                    style: TextStyle(fontSize: 12, color: Color(0xFF9395D3)),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.access_time, size: 15, color: Color(0xFF4B5563)),
                  const SizedBox(width: 4),
                  Text(
                    'DUE $taskSchedule',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF4B5563)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'A high school basketball player scored the following points over 7 games:\n'
                  'Data Set: 12, 18, 15, 22, 18, 10, 24\n'
                  '1. Mean: Calculate the average points scored per game. (Round to one decimal place)\n'
                  '2. Median: Find the middle score.\n'
                  '3. Mode: Identify the score that appears most frequently.\n'
                  '4. Range: Calculate the difference between the highest and lowest scores.\n'
                  '5. Interquartile Range (IQR):\n'
                  '6. Find Q1 and Q3, then calculate the IQR',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111827),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}