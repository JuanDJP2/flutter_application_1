import 'package:flutter/material.dart';

void main(){
    runApp(MyApp());
}

class MyApp extends StatelessWidget{
    const MyApp({super.key});

    

    void incrementar(){
       var contador = 0; 
        contador = contador + 1;
        print(contador);
    }

    @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(title: 'Unitecnar',
    home: Scaffold(
        appBar: AppBar(title: Text('Unitecnar 5.0'),
        ),
        body: Center(
            child: Text('hola mundooooo')),
            floatingActionButton: 
            FloatingActionButton(
                onPressed: (incrementar),
                child: Icon(Icons.plus_one) 
                ),
    ),
    );
        
}
}