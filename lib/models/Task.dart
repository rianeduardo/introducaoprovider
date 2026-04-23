class Task {
  String titulo;
  bool concluida;
  DateTime criadaEm;

  Task({required this.titulo, this.concluida = false, DateTime? criadaEm})
    : criadaEm = criadaEm ?? DateTime.now();
}
