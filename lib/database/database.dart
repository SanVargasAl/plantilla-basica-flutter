import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
// Para crear database.g.dart y evitar que te de error, utiliza " flutter packages pub run build_runner build " en la terminal
part 'database.g.dart';

class Productos extends Table{ //Cambiar Productos por lo que se te pida
  IntColumn get id=>integer().named('id')();
  TextColumn get title=>text().named('title')();
  RealColumn get price=>real().named('price')();
  TextColumn get description=>text().named('description')();
  TextColumn get category=>text().named('category')();
  TextColumn get image=>text().named('image')();
  RealColumn get rate=>real().named('rate')();
  IntColumn get count=>integer().named('count')();
}

LazyDatabase abrirConexion(){
  return LazyDatabase(() async{
    final dbFolder=await getApplicationDocumentsDirectory();
    final file=File(p.join(dbFolder.path,'dbProductos.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables:[Productos])
class AppDatabase extends _$AppDatabase{
  AppDatabase(NativeDatabase nativeDatabase):super(abrirConexion());

  @override
  int get schemaVersion=>1;

  Future<int> insertProduct(ProductosCompanion productCompanion) async {
    return await into(productos).insert(productCompanion);
  }

  Future<List<Producto>> getListProduct() async{
    return await select(productos).get();
  }

}