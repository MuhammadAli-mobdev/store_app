import 'package:store_app/helpers/api.dart';
import 'package:store_app/models/product_model.dart';

class AddProductService {
  Future<ProductModel> addProduct({
    required String title,
    required String price,
    required String desc,
    required String imageUrl,
    required String category,
  }) async {
    return ProductModel.fromJson(
      await Api().post(
        url: 'https://fakestoreapi.com/products',
        data: {
          'title': title,
          'price': price,
          'description': desc,
          'image': imageUrl,
          'category': category,
        },
      ),
    );
  }
}
