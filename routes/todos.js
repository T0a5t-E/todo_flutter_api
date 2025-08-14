const express = require("express");
const router = express.Router();

let todos = [];
let idCounter = 1;

// Obtener todos
router.get("/", (req, res) => {
  res.json(todos);
});

// Crear nuevo
router.post("/", (req, res) => {
  const { title, description } = req.body;
  const newTodo = { id: idCounter++, title, description: description || "" };
  todos.push(newTodo);
  res.status(201).json({ message: "To-do successfully added", todo: newTodo });
});

// Actualizar
router.put("/:id", (req, res) => {
  const { id } = req.params;
  const { title, description } = req.body;
  const todo = todos.find(t => t.id == id);
  if (!todo) return res.status(404).json({ message: "Tarea no encontrada" });
  todo.title = title || todo.title;
  todo.description = description || todo.description;
  res.json({ message: "To-do successfully updated", todo });
});

// Eliminar
router.delete("/:id", (req, res) => {
  const { id } = req.params;
  todos = todos.filter(t => t.id != id);
  res.json({ message: "To-do successfully deleted" });
});

module.exports = router;
