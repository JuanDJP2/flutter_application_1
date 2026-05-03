import "package:flutter/material.dart";

class FormularioScreen extends StatefulWidget {
   const FormularioScreen({super.key});
@override
_FormularioScreenState createState() => _FormularioScreenState();

}

class _FormularioScreenState extends State<FormularioScreen> {
  @override
Widget build(BuildContext context){
  return Scaffold( 
    appBar:AppBar(
      title: Text('bienvenido al formulario')
      ),
    body: Padding(
      padding: EdgeInsetsGeometry.all(16.0),
      child: Column(
        children: [
         TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.near_me),
            labelText: 'Nombre',
            border: OutlineInputBorder(),
          ),
         ),
         SizedBox(height: 20),
         TextField(
          
          obscureText: true,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.email),
            labelText: 'contraseña',
            border: OutlineInputBorder(),
          ),
         ),
         Spacer(),
         SizedBox(
          
          width: double.infinity,
          height: 60,
          child:Text('enviar'),
         ),
        ],
      ),
    ),
  );
}

}