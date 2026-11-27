// tela de preferncias
import 'package:flutter/material.dart';

class PreferenciasScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode currentThemeMode;

  const PreferenciasScreen({
    super.key,
    required this.onToggleTheme,
    required this.currentThemeMode,
  });

  @override
  State<PreferenciasScreen> createState() => _PreferenciasScreenState();
}

class _PreferenciasScreenState extends State<PreferenciasScreen> {
  // Estado local para o componente de seleção (Dropdown)
  String _objetivoAtual = 'Hipertrofia';
  
  // Lista de opções para o Dropdown
  final List<String> _opcoesObjetivo = ['Hipertrofia', 'Emagrecimento', 'Resistência', 'Saúde'];

  @override
  Widget build(BuildContext context) {
    // Verifica se o tema atual é escuro para posicionar o Switch corretamente
    bool isDarkMode = widget.currentThemeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferências'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Configurações do FitFocus',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 1. Componente de Seleção: Alternar Tema (Requisito F)
            Card(
              child: ListTile(
                leading: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode, color: Colors.deepOrange),
                title: const Text('Modo Escuro'),
                subtitle: const Text('Ativar ou desativar o tema escuro'),
                trailing: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    // Executa a função global de alternar o tema do app
                    widget.onToggleTheme(); 
                    
                    // Feedback visual ao usuário (Requisito D)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(value ? 'Modo Escuro ativado!' : 'Modo Claro ativado!'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 2. Componente de Seleção: Dropdown (Requisito "Preferências e seleções")
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.track_changes, color: Colors.deepOrange),
                        SizedBox(width: 16),
                        Text(
                          'Objetivo Principal',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    DropdownButton<String>(
                      value: _objetivoAtual,
                      icon: const Icon(Icons.arrow_drop_down),
                      underline: Container(
                        height: 2,
                        color: Colors.deepOrange,
                      ),
                      onChanged: (String? novaOpcao) {
                        // Atualiza a interface local com setState()
                        if (novaOpcao != null) {
                          setState(() {
                            _objetivoAtual = novaOpcao;
                          });
                          
                          // Feedback visual de atualização
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Objetivo alterado para $_objetivoAtual!')),
                          );
                        }
                      },
                      items: _opcoesObjetivo.map<DropdownMenuItem<String>>((String valor) {
                        return DropdownMenuItem<String>(
                          value: valor,
                          child: Text(valor),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text('Voltar para o Treino', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
