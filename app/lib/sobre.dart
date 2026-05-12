import 'package:flutter/material.dart';

class Sobre extends StatelessWidget {
  const Sobre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre'),
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            Text(
              'Aplicativo de Ondulatória',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 16),

            Text(
              'Objetivo:\n'
              'Auxiliar no aprendizado dos conceitos de ondulatória de forma simples e interativa.',
            ),

            SizedBox(height: 16),

            Text('Disciplina:\nFísica - Ondulatória'),

            SizedBox(height: 16),

            Text('Grupo:', style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Row(
              children: [
                ClipOval(
                  child: Image(
                    image: AssetImage('assets/images/Matheus.jpg'),
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Text('Matheus'),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                ClipOval(
                  child: Image(
                    image: AssetImage('assets/images/paula.jpg'),
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Text('Paula'),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                ClipOval(
                  child: Image(
                    image: AssetImage('assets/images/vitor.jpg'),
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Text('Vitor'),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                ClipOval(
                  child: Image(
                    image: AssetImage('assets/images/maria_eduarda.jpg'),
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Text('Maria Eduarda'),
              ],
            ),

            SizedBox(height: 16),

            Text('Tecnologia utilizada:\nFlutter (Dart)'),

            SizedBox(height: 16),

            Text('Professor responsável:\nGabriel Evaristo'),
          ],
        ),
      ),
    );
  }
}
