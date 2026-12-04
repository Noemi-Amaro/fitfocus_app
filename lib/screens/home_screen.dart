// TELA DA HOME 

//import 'package:flutter/material.dart';

// class HomeScreen extends StatelessWidget{
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Fit Focus'),
//         centerTitle: true,
//       ),


//     )
//   }
// }
import 'package:flutter/material.dart';
import 'exercicio_screen.dart';
import '../widgets/exercicio_card.dart';


class HomeScreen extends StatefulWidget {
  final void Function(ThemeMode) onToggleTheme;
  // final VoidCallback onToggleTheme;
  final ThemeMode currentThemeMode;

  const HomeScreen({super.key, required this.onToggleTheme, required this.currentThemeMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Lista inicial de exercícios (Requisito C)
  final List<Map<String, String>> _exercicios = [
    {'nome': 'Supino Reto', 'detalhes': '4 séries de 12 repetições'},
    {'nome': 'Agachamento Livre', 'detalhes': '4 séries de 10 repetições'},
  ];

  @override
  Widget build(BuildContext context) {
    // Aqui verifica se o tema atual (ou do sistema) é escuro para ajustar o ícone do botão de alternância
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text('FitFocus - Treino de Hoje'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              widget.onToggleTheme(
                isDark ? ThemeMode.light : ThemeMode.dark,
              );
            },
          ),
        ],
      ),
      
      // Menu Lateral (Drawer) com ListTile para Navegação
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.bolt, size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'FitFocus Menu',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.fitness_center),
              title: const Text('Meus Exercícios'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      
      body: _exercicios.isEmpty
          ? const Center(
              child: Text(
                'Foco total! Treino concluído! 🔥',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
          : ListView.builder(
              itemCount: _exercicios.length,
              itemBuilder: (context, index) {
                return ExercicioCard(
                  nome: _exercicios[index]['nome']!,
                  seriesEtreinos: _exercicios[index]['detalhes']!,
                  onDelete: () {
                    setState(() {
                      _exercicios.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exercício concluído! 💪')),
                    );
                  },
                );
              },
            ),
            
            floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () async {
          final novoExercicio = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(builder: (context) => const AddExercicioScreen()),
          );

          if (novoExercicio != null && mounted) {
            setState(() {
              _exercicios.add(novoExercicio);
            });

            // ADICIONE ESTE BLOCO AQUI:
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Exercício adicionado com sucesso!')),
            );
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }   
}