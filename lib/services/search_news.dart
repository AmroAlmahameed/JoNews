import 'package:dio/dio.dart';
import 'package:karak_news/models/article_model.dart';

class SearchNews {
  final Dio dio;
  SearchNews(this.dio);
  Future<List<ArticleModel>> getNews(String category) async {
    try {
      var response = await dio.get(
          'http://api.mediastack.com/v1/news?access_key=8d57aa9a4a29ba965f798a3c4ea1c01d&categories=$category,-sports');

      Map<String, dynamic> jsonData = response.data;

      List<dynamic> articles = jsonData['data'];

      List<ArticleModel> articlesList = [];

      for (var article in articles) {
        ArticleModel articleModel = ArticleModel(
          image: article['image'],
          title: article['title'],
          subtitle: article['description'],
          urlwebs: article['url'],
        );
        articlesList.add(articleModel);
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
