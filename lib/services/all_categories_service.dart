import 'package:store_app/helpers/api.dart';

class AllCategoriesService {
  AllCategoriesService();

  Future<List> getAllCategories() async {
    return await Api().get(url: 'https://fakestoreapi.com/products/categories');
  }
}
