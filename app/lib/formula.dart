import 'package:flutter/material.dart';

class Formula extends StatelessWidget {
  const Formula({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fórmulas de Ondas'),
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.speed, color: Colors.purple),
              title: Text('Velocidade da onda'),
              subtitle: Text(
                'v = λ · f\nv = velocidade | λ = comprimento de onda | f = frequência',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.timer, color: Colors.purple),
              title: Text('Frequência'),
              subtitle: Text('f = 1 / T\nf = frequência | T = período'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.access_time, color: Colors.purple),
              title: Text('Período'),
              subtitle: Text('T = 1 / f\nT = período | f = frequência'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.functions, color: Colors.purple),
              title: Text('Frequência angular'),
              subtitle: Text(
                'ω = 2πf\nω = frequência angular | f = frequência',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.timeline, color: Colors.purple),
              title: Text('Número de onda'),
              subtitle: Text(
                'k = 2π / λ\nk = número de onda | λ = comprimento de onda',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
