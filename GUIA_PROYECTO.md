# Guía Rápida de la Plantilla Flutter (`semana14PlantillaCompleja`)

Apuntes clave para no olvidar configuraciones, permisos y comandos al adaptar esta plantilla a cualquier examen o proyecto.

---

## 1. Permisos en Android (`AndroidManifest.xml`)

Archivo: `android/app/src/main/AndroidManifest.xml`

### Conexión a Internet (HTTP e imágenes de red)
En modo **debug**, Flutter incluye el permiso de internet automáticamente, pero en modo **release (APK final)** las peticiones HTTP y `Image.network` fallarán si no lo agregas manualmente en el manifest principal:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Permiso obligatorio para consumir APIs e imágenes por URL en release -->
    <uses-permission android:name="android.permission.INTERNET" />

    <application
        ... >
```

- **Si tu API usa `http://` (sin `s`):** agrega también `android:usesCleartextTraffic="true"` dentro de la etiqueta `<application ...>`.

---

## 2. Imágenes: Locales (`assets`) y de Internet (`Image.network`)

### A) Imágenes locales (`Image.asset`)
1. Guarda las imágenes dentro de la carpeta `assets/img/` (por ejemplo `assets/img/fakestore_logo.png`).
2. Registra la carpeta en `pubspec.yaml` bajo la sección `flutter:` (**respeta exactamente los 2 espacios de indentación**):
   ```yaml
   flutter:
     uses-material-design: true
     assets:
       - assets/img/
   ```
3. Ejecuta `flutter pub get` (o haz clic en *Pub get* en el IDE).
4. Úsala en el código:
   ```dart
   Image.asset('assets/img/fakestore_logo.png')
   ```

### B) Imágenes de internet (`Image.network`) con bordes redondeados y tamaño limitado
`Image.network` no tiene `borderRadius` propio; envuélvelo en **`ClipRRect`** y controla el tamaño con `width`/`height` o `ConstrainedBox`:

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(10),
  child: Image.network(
    product.image,
    width: 56,
    height: 56,
    fit: BoxFit.cover, // usa BoxFit.contain si no quieres recortar la imagen
    errorBuilder: (context, error, stackTrace) =>
        const Icon(Icons.broken_image, size: 40),
  ),
)
```

- Si quieres limitar el tamaño máximo sin fijarlo exactamente (por ejemplo, imágenes grandes dentro de un `Column`), usa `ConstrainedBox(constraints: const BoxConstraints(maxHeight: 150, maxWidth: 150), child: ...)`.
- Para que la `Card` y el efecto *ripple* de `onTap` también respeten los bordes redondeados, añade `shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))` y `clipBehavior: Clip.antiAlias`.

---

## 3. Conexión a API HTTP y Parseo de JSON

### Dependencia en `pubspec.yaml`
```yaml
dependencies:
  http: ^1.6.0
```

### Modelo (`lib/api/Product.dart`)
- Usa un `factory ...fromJson(Map<String, dynamic> json)` para convertir el JSON a objeto Dart.
- Para campos decimales (`double`), castea siempre con **`(json['price'] as num).toDouble()`** (evita errores cuando la API devuelve un entero como `10` en lugar de `10.0`).
- Para sub-objetos JSON (como `rating`), accede al mapa anidado: `json['rating']['rate']`.

### Servicio (`lib/api/Service.dart`)
- Usa `http.get(Uri.parse("https://..."))` y valida siempre `response.statusCode == 200`.
- **Un solo objeto:**
  ```dart
  return Product.fromJson(json.decode(response.body));
  ```
- **Lista de objetos:**
  ```dart
  List jsonResponse = json.decode(response.body);
  return jsonResponse.map((item) => Product.fromJson(item)).toList();
  ```

### Consumo en pantallas (`FutureBuilder`)
- **Siempre** inicializa el `late Future<...>` dentro de `initState()` (nunca lo dejes sin inicializar ni llames a la API directamente en `build()`, porque se volvería a consultar en cada redibujado).
- Maneja los 3 estados en `FutureBuilder`: `snapshot.hasData`, `snapshot.hasError` y estado de carga (`const Center(child: CircularProgressIndicator())`).

---

## 4. Base de Datos SQL Local con Drift (SQLite)

### Dependencias en `pubspec.yaml`
```yaml
dependencies:
  drift: ^1.0.0
  sqlite3_flutter_libs: ^0.5.0
  path_provider: ^2.0.0
  path: ^1.8.0

dev_dependencies:
  drift_dev: ^1.0.0
  build_runner: ^2.1.11
```

### Estructura de `lib/database/database.dart`
1. Define la tabla extendiendo `Table`:
   ```dart
   class Productos extends Table {
     IntColumn get id => integer().named('id')();
     TextColumn get title => text().named('title')();
     RealColumn get price => real().named('price')();
     // ...
   }
   ```
2. Declara `part 'database.g.dart';` arriba del archivo.
3. Abre el archivo SQLite usando `getApplicationDocumentsDirectory()` + `NativeDatabase(file)` dentro de `LazyDatabase`.
4. Anota la clase con `@DriftDatabase(tables: [Productos])` y extiende `_$AppDatabase`.

### Generar `database.g.dart` (¡No olvidar!)
Cada vez que crees o modifiques `lib/database/database.dart`, ejecuta en la terminal:

```bash
flutter packages pub run build_runner build
```

- Si ya existía un `database.g.dart` y te marca conflicto al regenerar, usa:
  ```bash
  flutter packages pub run build_runner build --delete-conflicting-outputs
  ```

### Notas importantes sobre Drift
- **Nombres generados:** si tu tabla se llama `Productos` (plural), Drift genera automáticamente la clase de fila en singular (`Producto`) y la clase para insertar/actualizar (`ProductosCompanion`).
- **Insertar datos:** usa `import 'package:drift/drift.dart' as dr;` y envuelve cada valor en `dr.Value(...)` dentro de `ProductosCompanion(...)`.
- **Consultar datos:** `await select(productos).get()`.
- **Si modificas columnas de la tabla:** SQLite en el emulador conserva la tabla vieja; desinstala la app del emulador/teléfono (o incrementa `schemaVersion` con migración) para que cree el archivo `.sqlite` con las columnas nuevas.

---

## 5. Navegación y Layouts Clave

### `BottomNavigationBar` (`lib/nav/AppNavigator.dart`)
- Centraliza el `BottomNavigationBar` en un `StatefulWidget` contenedor (`AppNavigator`) y ponlo como `home:` en `lib/main.dart`.
- **Sin `AppBar` en `AppNavigator`:** deja que cada pantalla hija (`FirstScreen`, `QueryProduct`, `ShowAllProducts`, `ListProduct`) tenga su propio `Scaffold` y `AppBar` para evitar barras duplicadas.
- La lista `screens` debe tener la misma cantidad de elementos que `items` en `BottomNavigationBar`.

### Pasar datos a otra pantalla (`SingleProduct.dart`)
1. Declara el parámetro `final` y `required` en el constructor del widget destino:
   ```dart
   class SingleProduct extends StatefulWidget {
     final int productId;
     const SingleProduct({super.key, required this.productId});
     ...
   }
   ```
2. Léelo dentro del `State` usando **`widget.productId`** (por ejemplo en `initState()`).
3. Envíalo al navegar:
   ```dart
   Navigator.push(
     context,
     MaterialPageRoute(
       builder: (context) => SingleProduct(productId: product.id),
     ),
   );
   ```

### Encabezado fijo sobre una lista con scroll (`ShowAllProducts.dart`)
Usa `Column` con el título arriba y el `ListView.builder` (o `FutureBuilder`) envuelto en **`Expanded`**:

```dart
body: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text('Lista de productos'),
    ),
    Expanded(
      child: FutureBuilder(...), // devuelve ListView.builder
    ),
  ],
)
```
> Sin `Expanded`, un `ListView` dentro de un `Column` produce el error *"Vertical viewport was given unbounded height"*.

---

## 6. Checklist Rápido de Comandos

```bash
# Instalar dependencias tras editar pubspec.yaml
flutter pub get

# Generar/regenerar archivos de Drift (database.g.dart)
flutter packages pub run build_runner build

# Limpiar compilación si aparecen errores raros de caché o assets
flutter clean && flutter pub get

# Verificar errores estáticos en el proyecto
flutter analyze
```
