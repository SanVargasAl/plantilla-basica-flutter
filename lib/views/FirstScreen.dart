import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Image.asset('assets/img/fakestore_logo.png',), //Aqui es el logo que te pidan
                ),
                SizedBox(height: 10),
                Text('Plantilla Fake Store',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    color: Colors.red
                  ),)
                ],
          ),
        ),
      ),


    );
  }
}