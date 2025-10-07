import 'package:store_app/Models/Product_Model.dart';
import 'package:store_app/helper/api.dart';

class AllProductsServices {
  Future<List<ProductModel>> getAllProducts() async {
    List<dynamic> data = await Api().get(
      url: "https://fakestoreapi.com/products",
    );

    List<ProductModel> productsList = [];
    for (var item in data) {
      productsList.add(ProductModel.fromJson(item));
    }
    return productsList;
  }
}
