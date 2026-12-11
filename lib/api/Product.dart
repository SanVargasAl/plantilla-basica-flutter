//Ejemplo de json complejo (de esos que vienen con un subjson)

class Rating{

  final double rate;
  final int count;

  Rating({
    required this.rate,
    required this.count
  });

}

class Product{

  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      //userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
        price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      category: json['category'] as String,
      image: json['image'] as String,
      rating: Rating(
        rate: (json['rating']['rate']  as num).toDouble(),
        count: json['rating']['count'] as int
      )
    );
  }

}