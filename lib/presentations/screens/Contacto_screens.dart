import 'package:flutter/material.dart';


class ContactoScreens extends StatelessWidget{
  const ContactoScreens({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contacto'),),
      body: Center(
        child: Column(
          children: [
            Text('Bienvenidos a la pagina de Contacto')
          ],
        ),
      ),
    );
  }
}