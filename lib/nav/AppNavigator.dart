import 'package:flutter/material.dart';
import 'package:semana14/views/FirstScreen.dart';
import 'package:semana14/views/ListProduct.dart';
import 'package:semana14/views/QueryProduct.dart';
import 'package:semana14/views/ShowAllProducts.dart';

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {

  int screenIndex = 0;

  List<Widget> screens = [
    FirstScreen(),
    QueryProduct(),
    ShowAllProducts(),
    ListProduct(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(child: screens[screenIndex],),

      bottomNavigationBar: BottomNavigationBar(

        onTap: (myIndex) { //Esto maneja el cambio de pantallas en la barra baja, basado en el tutorial ese de youtube y en lo visto en clase cuando solo haciamos apps para android
          setState(() {
            screenIndex = myIndex;
          });
        },
        currentIndex: screenIndex,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,

        items: const <BottomNavigationBarItem>
        [

          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'ProductsNORMAL',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'ProductsLIST',
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart'),
        ],

        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,

      ),

    );
  }
}
