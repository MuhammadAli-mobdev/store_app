import 'package:store_app/helpers/api.dart';
import 'package:store_app/models/product_model.dart';

class AllProductsService {
  AllProductsService();

  Future<List<ProductModel>> getAllProducts() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products',
    );

    List<ProductModel> products = [];
    for (var productMap in data) {
      products.add(ProductModel.fromJson(productMap));
    }
    return products;
  }
}
