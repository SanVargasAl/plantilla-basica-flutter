import 'package:flutter/material.dart';
import '../api/Product.dart';
import '../api/Service.dart';

import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import 'ListProduct.dart';

class SingleProduct extends StatefulWidget {

  final int productId;

  const SingleProduct({super.key, required this.productId});

  @override
  State<SingleProduct> createState() => _SingleProductState();
}

class _SingleProductState extends State<SingleProduct> {

  late Future<Product> _futureProduct;

  @override
  void initState() {
    super.initState();
    _futureProduct = Service.queryProduct(widget.productId.toString());
  }

  @override
  Widget build(BuildContext context) {

    final database=AppDatabase(NativeDatabase.memory());

    return Scaffold(
      appBar: AppBar(
        title: Text("Consulta Producto"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView(
            children: [
          FutureBuilder<Product>(
          future: _futureProduct,
          builder: (context, snapshot) {
            if(snapshot.hasData){
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ID: '+snapshot.data!.id.toString()),
                  Text('TITLE: '+snapshot.data!.title.toString()),
                  Text('PRICE: '+snapshot.data!.price.toString()),
                  Text('DESCRIPTION: '+snapshot.data!.description.toString()),
                  Text('CATEGORY: '+snapshot.data!.category.toString()),
                  Text('IMAGE: '),
                  Image.network(snapshot.data!.image.toString()),
                  Text('RATING: '),
                  Text('- RATE: ' + snapshot.data!.rating.rate.toString()),
                  Text('- COUNT: ' + snapshot.data!.rating.count.toString()),

                  SizedBox(
                    height: 20,
                  ),

                  ElevatedButton(
                      onPressed: (){
                        database.insertProduct(
                            ProductosCompanion(
                                id: dr.Value(snapshot.data!.id),
                                title: dr.Value(snapshot.data!.title),
                                price: dr.Value(snapshot.data!.price),
                                description: dr.Value(snapshot.data!.description),
                                category: dr.Value(snapshot.data!.category),
                                image: dr.Value(snapshot.data!.image),
                                rate: dr.Value(snapshot.data!.rating.rate),
                                count: dr.Value(snapshot.data!.rating.count)
                            )
                        ).then((value){
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => ListProduct()));
                        });
                      },
                      child: Text('Grabar Producto en BD'))

                ],
              );
            }else {
              return Text('');
            }
          }
        ),]
        ),
      )

    );
  }
}
