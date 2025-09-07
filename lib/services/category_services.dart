import 'package:dio/dio.dart';
import 'package:news_app/models/category_model.dart';

class CategoryServices {
  final Dio dio;

  CategoryServices(this.dio);

  Future<List<CategoryModel>> getCategory() async {
    try {
      var response = await dio.get(
        "https://newsapi.org/v2/top-headlines/sources?apiKey=b362a10b6cee4ef795b6d938baf51f0f",
      );

      Map<String, dynamic> jsonData = response.data;

      List<dynamic> sources = jsonData["sources"];

      Set<String> myCategory = {};

      List<String> categoriesList = [];

      List<CategoryModel> finalCategory = [];

      for (var source in sources) {
        myCategory.add(source["category"]);
      }

      for (var i in myCategory) {
        categoriesList.add(i);
      }

      for (int i = 0; i < categoriesList.length; i++) {
        CategoryModel categoryModel = CategoryModel(
          imageUrl: "assets/images/image${i + 1}.jpg",
          categoryNames: categoriesList[i],
        );
        finalCategory.add(categoryModel);
      }

      return finalCategory;
    } on Exception catch (e) {
      return [];
    }
  }
}
