class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String imageURL;
  final RatingModel rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.imageURL,
    required this.rating,
  });

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
      id: jsonData['id'],
      title: jsonData['title'],
      price: toDouble(jsonData['price'])!,
      description: jsonData['description'],
      category: jsonData['category'],
      imageURL: jsonData['image'],
      rating: RatingModel.fromJson(jsonData['rating']),
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(jsonData) {
    try {
      return RatingModel(
        rate: jsonData['rate'].toDouble(),
        count: jsonData['count'],
      );
    } catch (e) {
      return RatingModel(rate: 0, count: 0);
    }
  }
}

double? toDouble(dynamic value) {
  if (value is int) {
    return value.toDouble();
  } else if (value is String) {
    return double.tryParse(value);
  } else if (value is double) {
    return value; // أصلاً Double
  }
  return null;
  // مش رقم
}
