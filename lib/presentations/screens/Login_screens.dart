import 'package:flutter/material.dart';


class LoginScreens extends StatelessWidget{
  const LoginScreens({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login'),),
      body: Center(
        child: Column(
          children: [
            Text('Bienvenidos a la pagina de Login')
          ],
        ),
      ),
    );
  }
}