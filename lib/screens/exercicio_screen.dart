import 'package:flutter/material.dart';

class AddExercicioScreen extends StatefulWidget {
  const AddExercicioScreen({super.key});

  @override
  State<AddExercicioScreen> createState() => _AddExercicioScreenState();
}

class _AddExercicioScreenState extends State<AddExercicioScreen> {
  final _nomeController = TextEditingController();
  final _detalhesController = TextEditingController();

  void _salvarExercicio() {
    final nome = _nomeController.text;
    final detalhes = _detalhesController.text;

    if (nome.isEmpty || detalhes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha o nome e as séries do exercício!')),
      );
      return;
    }

    Navigator.pop(context, {'nome': nome, 'detalhes': detalhes});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exercício adicionado com sucesso!')),
    );
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _detalhesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Exercício no FitFocus')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome do Exercício (Ex: Leg Press)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _detalhesController,
              decoration: const InputDecoration(
                labelText: 'Séries/Repetições (Ex: 3x15)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.repeat),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _salvarExercicio,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Salvar no FitFocus', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}
