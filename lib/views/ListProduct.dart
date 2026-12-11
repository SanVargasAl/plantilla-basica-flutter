import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import '../database/database.dart';
import '../api/Product.dart';

class ListProduct extends StatefulWidget {
  const ListProduct({super.key});

  @override
  State<ListProduct> createState() => _ListProductState();
}

class _ListProductState extends State<ListProduct> {
  @override
  Widget build(BuildContext context) {

    final database=AppDatabase(NativeDatabase.memory());

    return Scaffold(

      appBar: AppBar(
        title: Text("Lista de Productos"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<Producto>>(
          future: database.getListProduct(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<Producto>? productList=snapshot.data;
              return ListView.builder(
                itemCount: productList!.length,
                  itemBuilder: (context, index){
                    Producto postData=productList[index];
                    return ListTile(
                      title: Text(postData.title),
                      subtitle: Text(postData.description),
                      leading: Text(postData.id.toString()),
                    );
                  });
            }else if(snapshot.hasError){
              return Text("${snapshot.error}");
            } else {
              return Text('');
            }
          }
      )

    );
  }
}
