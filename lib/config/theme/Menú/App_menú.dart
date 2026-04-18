import 'package:flutter/material.dart';

// Definimos qué información necesita cada opción del menú
class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,
  });
}

class AppMenu {
  // Lista estática con las opciones que se mostrarán en el CounterScreen
  static const List<MenuItem> appMenuItems = [
    MenuItem(
      title: 'Inicio',
      subTitle: 'Página de inicio',
      link: 'inicio',
      icon: Icons.home,
    ),
    MenuItem(
      title: 'Misión',
      subTitle: 'Misión empresarial',
      link: 'mision',
      icon: Icons.military_tech_sharp,
    ),
    MenuItem(
      title: 'Visión',
      subTitle: 'Nuestra visión',
      icon: Icons.visibility_outlined,
      link: 'vision',
    ),
    MenuItem(
      title: 'Contacto',
      subTitle: 'Página de contacto',
      icon: Icons.contact_mail_outlined,
      link: 'contacto',
    ),
    MenuItem(
      title: 'Login',
      subTitle: 'Acceso de usuario',
      icon: Icons.login_outlined,
      link: 'login',
    ),
  ];
}