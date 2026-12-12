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

      body: Column(
        children: [
          Container(
            height: 40,
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(40),
                ),
                color: Colors.red
            ),

            child: Stack(
              children:
              [

                Positioned(
                  top:20,
                  child: Container(
                    height: 40,
                    width: 300,
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        )
                    ),
                  ),
                ),

                Positioned(
                    top: 35,
                    left: 20,
                    child: Text('Pantalla de inicio',style: TextStyle(
                        fontSize: 27, fontWeight: FontWeight.bold,color: Colors.white
                    ),)),

              ],
            ),

          ),

          Center(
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
        ],
      ),


    );
  }
}