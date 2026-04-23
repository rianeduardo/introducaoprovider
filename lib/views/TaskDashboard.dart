import 'package:flutter/material.dart';
import 'package:introducaoprovider/controllers/TaskController.dart';
import 'package:introducaoprovider/views/TaskHome.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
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
              MaterialPageRoute(builder: (_) => HomePage()),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 20, 30, 121),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Consumer<Taskcontroller>(
          builder: (context, controller, child) {
            return Column(
              children: [
                _cardDashboard(
                  titulo: "Total de tarefas",
                  valor: controller.totalTasks.toString(),
                  icon: Icons.assignment,
                  cor: Colors.blue,
                ),

                _cardDashboard(
                  titulo: "Tarefas concluídas",
                  valor: controller.totalTasksConcluidas.toString(),
                  icon: Icons.assignment_turned_in,
                  cor: Colors.green,
                ),

                _cardDashboard(
                  titulo: "Tarefas pendentes",
                  valor: controller.totalTasksPendentes.toString(),
                  icon: Icons.assignment_late,
                  cor: Colors.orange,
                ),

                _cardDashboard(
                  titulo: "% Tarefas concluídas",
                  valor: controller.porcentagemTasksConcluidas.toString(),
                  icon: Icons.assignment,
                  cor: Colors.red,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget _cardDashboard({
  required String titulo,
  required String valor,
  required IconData icon,
  required Color cor,
}) {
  return Card(
    elevation: 3,
    margin: EdgeInsets.all(8.0),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(12),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: cor.withValues(alpha: 0.05),
        child: Icon(icon, color: cor),
      ),
      title: Text(titulo, style: TextStyle(fontSize: 20.0)),
      trailing: Text(valor, style: TextStyle(fontSize: 20.0, color: cor)),
    ),
  );
}
