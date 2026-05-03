import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentations/screens/Login_screens.dart';
import 'package:flutter_application_1/presentations/screens/Mision_screen.dart';
import 'package:flutter_application_1/presentations/screens/Vision_screen.dart';
import 'package:flutter_application_1/presentations/screens/Valores_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  // Mapa recursivo: nombre del item -> Widget de la pantalla destino
  final Map<String, Widget> menuItems = {
    'Login':   const LoginScreens(),
    'Misión':  const MisionScreen(),
    'Visión':  const VisionScreen(),
    'Valores': const ValoresScreen(),
  };

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.pop(context); // cierra el Drawer
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
        actions: [
          IconButton(
            onPressed: () => exit(0),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),

      // ── Drawer con menú dinámico ──────────────────────────────────
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            // Recorre el mapa dinámicamente
            ...menuItems.entries.map(
              (entry) => ListTile(
                leading: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                title: Text(entry.key),
                onTap: () => _navigateTo(context, entry.value),
              ),
            ),
          ],
        ),
      ),

      // ── Body ─────────────────────────────────────────────────────
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              'Click${(counter == 1) ? ' ' : 's'}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icon: Icons.refresh_rounded,
            onPressed: () => setState(() => counter = 0),
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.plus_one_rounded,
            onPressed: () => setState(() => counter++),
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.minimize_rounded,
            onPressed: () => setState(() => counter--),
          ),
        ],
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CustomButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const CircleBorder(),
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}