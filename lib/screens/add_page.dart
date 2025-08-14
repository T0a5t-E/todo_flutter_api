import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AddPage extends StatefulWidget {
  final Map? todo;

  const AddPage({super.key, this.todo});

  @override
  _AddPageState createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  final String apiUrl = "http://localhost:3000/todos";

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.todo?['title'] ?? '');
    descriptionController = TextEditingController(text: widget.todo?['description'] ?? '');
  }

  Future<void> submitTodo() async {
    if (!_formKey.currentState!.validate()) return;

    final body = jsonEncode({
      "title": titleController.text,
      "description": descriptionController.text
    });

    http.Response response;

    if (widget.todo == null) {
      // Crear
      response = await http.post(Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"}, body: body);
    } else {
      // Actualizar
      final id = widget.todo!['id'];
      response = await http.put(Uri.parse('$apiUrl/$id'),
          headers: {"Content-Type": "application/json"}, body: body);
    }

    if (response.statusCode == 201 || response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(widget.todo == null
              ? 'To-do successfully added'
              : 'To-do successfully updated'))
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.todo == null ? "Add Todo" : "Edit Todo"),
        backgroundColor: Colors.black12,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Title"),
                validator: (value) =>
                value!.isEmpty ? "Please enter a title" : null,
              ),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Description"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitTodo,
                child: Text(widget.todo == null ? "Submit" : "Update"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
