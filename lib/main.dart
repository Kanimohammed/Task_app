import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo Challenge',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  List<bool> _completed = [];
  void _editTask(int index) {
    _controller.text = _tasks[index];

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Task'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(hintText: 'Update task'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedText = _controller.text.trim();
                if (updatedText.isNotEmpty) {
                  setState(() {
                    _tasks[index] = updatedText;
                  });
                }
                Navigator.pop(ctx);
                _controller.clear();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _addTask(String text) {
    if (text.isEmpty) return;
    setState(() {
      _tasks.add(text);
      _completed.add(false);
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Todos')),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              value: _completed[index],
              onChanged: (value) {
                setState(() {
                  _completed[index] = value ?? false;
                });
              },
            ),
            title: Text(
              _tasks[index],
              style: TextStyle(
                decoration: _completed[index]
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    _editTask(index);
                  },
                  icon: const Icon(Icons.edit, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _tasks.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) {
              return AlertDialog(
                title: const Text('Add Task'),
                content: TextField(
                  controller: _controller,
                  decoration: InputDecoration(hintText: 'Enter task'),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                    },
                    child: const Text('channel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _addTask(_controller.text);
                      Navigator.pop(ctx);
                    },
                    child: const Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
