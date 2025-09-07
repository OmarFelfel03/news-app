import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsServices {
  final Dio dio;

  NewsServices(this.dio);

  Future<List<ArticleModel>> getNews() async {
    try {
      var response = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=sports&apiKey=b362a10b6cee4ef795b6d938baf51f0f',
      );
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData["articles"];
      List<ArticleModel> articlesList = [];
      for (var article in articles) {
        ArticleModel articleModel = ArticleModel(
          imageUrl:
              article["urlToImage"] ??
              "https://img.freepik.com/free-vector/gradient-breaking-news-logo-design_23-2151128806.jpg?semt=ais_hybrid&w=740&q=80",
          title: article["title"] ?? "no title",
          subTitle: article["description"] ?? "no description",
        );
        articlesList.add(articleModel);
      }
      return articlesList;
    } on Exception catch (e) {
      return [];
    }
  }
}
