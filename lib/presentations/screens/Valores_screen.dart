import 'package:flutter/material.dart';

class ValoresScreen extends StatelessWidget {
  const ValoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Valores')),
      body: const Center(
        child: Column(
          children: [
            Text('Bienvenidos a la página de Valores'),
          ],
        ),
      ),
    );
  }
}