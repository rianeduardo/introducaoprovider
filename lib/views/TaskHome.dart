import 'package:flutter/material.dart';
import 'package:introducaoprovider/controllers/TaskController.dart';
import 'package:introducaoprovider/views/TaskDashboard.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

final TextEditingController _tarefaInput = TextEditingController();

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final tarefaController = Provider.of<Taskcontroller>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("GTD | Tarefas com Dashboard"),
        titleTextStyle: TextStyle(
          fontSize: 16.0,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DashboardPage()),
            );
          },
          icon: Icon(Icons.dashboard, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 20, 30, 121),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: _tarefaInput,
              decoration: InputDecoration(
                labelText: "Digite a tarefa...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffix: IconButton(
                  onPressed: () {
                    tarefaController.createTask(_tarefaInput.text);
                    _tarefaInput.clear();
                  },
                  icon: Icon(
                    Icons.add_circle,
                    color: const Color.fromARGB(255, 115, 255, 96),
                  ),
                ),
              ),
            ),
            Expanded(
              child: tarefaController.tarefas.isEmpty
                  ? Center(child: Text("Nenhuma Tarefa Foi Adicionada"))
                  : ListView.builder(
                      itemCount: tarefaController.tarefas.length,
                      itemBuilder: (context, index) {
                        final tarefa = tarefaController.tarefas[index];
                        return Card(
                          elevation: 3,
                          margin: EdgeInsets.all(8),
                          child: ListTile(
                            leading: Checkbox(
                              value: tarefa.concluida,
                              onChanged: (_) =>
                                  tarefaController.updateTask(index),
                            ),
                            title: Text(
                              tarefa.titulo,
                              style: TextStyle(
                                decoration: tarefa.concluida
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text(
                              tarefa.concluida ? "Concluida" : "Pendente",
                            ),
                            trailing: IconButton(
                              onPressed: () =>
                                  tarefaController.deleteTask(index),
                              icon: Icon(
                                Icons.delete,
                                color: const Color.fromARGB(255, 255, 69, 69),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
