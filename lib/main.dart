import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
//clase para eficiencia en los botones
class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CustomButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CounterApp',
        home: Scaffold(
          appBar: AppBar(
            title: Text('CounterApp'),
            actions: [IconButton(onPressed: (){}, icon: Icon(Icons.logout_rounded))],
            leading: Icon(Icons.menu_rounded),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$counter',style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),),
                Text('Click' + (counter == 1 ? '' : 's'),style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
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
            SizedBox(height: 10),
            _CustomButton(
            icon: Icons.plus_one_rounded,
             onPressed: () => setState(() => counter++),
            ),
            SizedBox(height: 10),
            _CustomButton(
            icon: Icons.exposure_minus_1_rounded,
            onPressed: () => setState(() => counter--),
            ),
             SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}