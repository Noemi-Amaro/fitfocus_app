import 'package:flutter/material.dart';

class AparenciaScreen extends StatefulWidget {
  const AparenciaScreen({
    super.key,
    required this.modoAtual,
    required this.aoAlterarTema,
  });

final ThemeMode modoAtual;
final void Function(ThemeMode) aoAlterarTema;

  @override
  State<AparenciaScreen> createState() => _AparenciaScreenState();
}

class _AparenciaScreenState extends State<AparenciaScreen> {
  @override
  Widget build(BuildContext context) {
    // Identifica se o modo escuro está ativo no momento
    bool isDarkMode = widget.aoAlterarTema == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aparência e Visual'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Personalize o FitFocus',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Escolha o modo visual de sua preferência para melhorar a navegação durante os treinos.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // // Card de Seleção de Tema Claro / Escuro (Requisito F)
            // Card(
            //   elevation: 2,
            //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(vertical: 8.0),
            //     child: Column(
            //       children: [
            //         // Opção Tema Claro
            //         RadioListTile<ThemeMode>(
            //           title: const Text('Modo Claro (Padrão)'),
            //           secondary: const Icon(Icons.light_mode, color: Colors.orange),
            //           value: ThemeMode.light,
            //           groupValue: widget.currentThemeMode,
            //           activeColor: Colors.deepOrange,
            //           onChanged: (ThemeMode? value) {
            //             if (value != null && isDarkMode) {
            //               widget.onToggleTheme(); // Alterna para Claro
            //               _mostrarFeedback(context, 'Modo Claro ativado!');
            //             }
            //           },
            //         ),
            //         const Divider(height: 1),
            //         // Opção Tema Escuro
            //         RadioListTile<ThemeMode>(
            //           title: const Text('Modo Escuro (Foco)'),
            //           secondary: const Icon(Icons.dark_mode, color: Colors.blueGrey),
            //           value: ThemeMode.dark,
            //           groupValue: widget.currentThemeMode,
            //           activeColor: Colors.deepOrange,
            //           onChanged: (ThemeMode? value) {
            //             if (value != null && !isDarkMode) {
            //               widget.onToggleTheme(); // Alterna para Escuro
            //               _mostrarFeedback(context, 'Modo Escuro ativado!');
            //             }
            //           },
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Confirmar e Voltar', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Função auxiliar para exibir feedback rápido (Requisito D)
  void _mostrarFeedback(BuildContext context, String mensagem) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.deepOrange,
      ),
    );
  }
}
