import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'add_page.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  _TodoListPageState createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  List todos = [];
  final String apiUrl = "http://localhost:3000/todos";

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      setState(() {
        todos = jsonDecode(response.body);
      });
    }
  }

  Future<void> deleteTodo(int id) async {
    final response = await http.delete(Uri.parse('$apiUrl/$id'));
    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('To-do successfully deleted'))
      );
      fetchTodos();
    }
  }

  void goToAddPage({Map? todo}) async {
    final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddPage(todo: todo))
    );
    if (result == true) {
      fetchTodos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To-do List"),
        backgroundColor: Colors.black12,
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return ListTile(
            title: Text(todo['title']),
            subtitle: Text(todo['description'] ?? ''),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => goToAddPage(todo: todo),
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => deleteTodo(todo['id']),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => goToAddPage(),
        child: Icon(Icons.add),
      ),
    );
  }
}
