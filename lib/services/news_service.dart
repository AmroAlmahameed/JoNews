import 'package:dio/dio.dart';
import 'package:karak_news/models/article_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);
  Future<List<ArticleModel>> getNews() async {
    try {
      var response = await dio.get(
          'https://api.mediastack.com/v1/news?access_key=8d57aa9a4a29ba965f798a3c4ea1c01d&sources=cnn,bbc');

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
