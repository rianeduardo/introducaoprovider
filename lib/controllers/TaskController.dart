import 'package:flutter/material.dart';
import 'package:introducaoprovider/models/task.dart';

class Taskcontroller extends ChangeNotifier {
  final List<Task> _tarefas = [];

  List<Task> get tarefas => _tarefas;

  // CRUD

  void createTask(String titulo) {
    if (titulo.trim().isEmpty) return;

    _tarefas.add(Task(titulo: titulo));

    notifyListeners();
  }

  void updateTask(int index) {
    _tarefas[index].concluida = !_tarefas[index].concluida;

    notifyListeners();
  }

  void deleteTask(int index) {
    _tarefas.removeAt(index);

    notifyListeners();
  }

  int get totalTasks => _tarefas.length;

  int get totalTasksConcluidas => _tarefas.where((t) => t.concluida).length;

  int get totalTasksPendentes => _tarefas.where((t) => !t.concluida).length;

  double get porcentagemTasksConcluidas {
    if (totalTasks == 0) return 0;
    return (totalTasksConcluidas / totalTasks) * 100;
  }
}
