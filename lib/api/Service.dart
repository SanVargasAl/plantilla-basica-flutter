import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart'; //Reemplazar con lo que se te pida

class Service {
  
  static Future<Product> queryProductOne() async { //Esto es un placeholder para que no se mantengan los campos vacios
    final response=await http.get(Uri.parse("https://fakestoreapi.com/products/1"));

    if(response.statusCode==200){
      return Product.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("Error de conexión. ¿Como friegas esto? Literalmente es sacar el producto de id 1");
    }
  }

  static Future<Product> queryProduct(String id) async { //Aqui sacas un elemento por su id, todos tienen id
    final response=await http.get(Uri.parse("https://fakestoreapi.com/products/$id"));

    if(response.statusCode==200){
      return Product.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("Error de conexión. No se pudo obtener el producto");
    }
  }

  static Future<List<Product>> queryProducts() async { //Aqui sacas todos los elementos
    final response=await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if(response.statusCode==200){
      List jsonResponse=json.decode(response.body);
      return jsonResponse.map((product) => Product.fromJson(product)).toList();
    }
    else{
      throw Exception("Error de conexión. No se pudo obtener la lista de productos.");
    }
  }

}