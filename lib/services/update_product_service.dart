import 'package:store_app/helpers/api.dart';
import 'package:store_app/models/product_model.dart';

class UpdateProductService {
  Future<ProductModel> updateProduct({
    required String title,
    required int id,
    required String price,
    required String desc,
    required String imageUrl,
    required String category,
  }) async {
    print('product id = $id');
    return ProductModel.fromJson(
      await Api().put(
        url:'https://fakestoreapi.com/products/$id',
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
