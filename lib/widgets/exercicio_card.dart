// Esse card recebe os detalhes do exercício
import 'package:flutter/material.dart';

class ExercicioCard extends StatelessWidget {
  final String nome;
  final String seriesEtreinos;
  final VoidCallback onDelete;

  const ExercicioCard({
    super.key,
    required this.nome,
    required this.seriesEtreinos,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: const CircleAvatar(
          backgroundColor: Colors.orange,
          child: Icon(Icons.fitness_center, color: Colors.white),
        ),
        title: Text(
        nome,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            seriesEtreinos,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.check_circle_outline, color: Colors.green),
          onPressed: onDelete, // Callback acionado ao concluir exercício
        ),
      ),
    );
  }
}  