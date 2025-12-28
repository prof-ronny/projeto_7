import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        filledButtonTheme: FilledButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.red),
            padding: WidgetStateProperty.all(
              EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: ButtonStyle(
            side: WidgetStateProperty.all(
              BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ),
      home: TelaInicial(),
    ),
  );
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  String mensagem = '';
  void atualizar(String valor) {
    setState(() => mensagem = valor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Botões - Tela Inicial')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(onPressed: () {}, child: const Text('FilledButton')),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.pressed)) {
                    return Colors.green;
                  }
                  return Colors.indigo;
                }),
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              child: const Text(
                'Enviar',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => atualizar('OutlinedButton clicado'),
              onLongPress: () => atualizar('Click longo!'),
              child: const Text('Outlined'),
            ),
            const SizedBox(height: 12),
            TextButton(onPressed: () {}, child: const Text('TextButton')),
            const SizedBox(height: 12),
            Text(mensagem),
            const SizedBox(height: 24),
            // Uso do botão personalizado reutilizável
            BotaoPrimario(
              label: 'Botão Primário',
              icon: Icons.send,
              onPressed: () => atualizar('Botão Primário clicado'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botão personalizado reutilizável
class BotaoPrimario extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  const BotaoPrimario({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.check,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
