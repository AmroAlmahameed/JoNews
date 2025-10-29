import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:karak_news/models/article_model.dart';
import 'package:karak_news/services/search_news.dart';
import 'package:karak_news/widgets/search_news_bar.dart';

class SearchNewsListViewBuilder extends StatefulWidget {
  const SearchNewsListViewBuilder({super.key, required this.category});

  final String category;

  @override
  State<SearchNewsListViewBuilder> createState() =>
      _SearchNewsListViewBuilderState();
}

class _SearchNewsListViewBuilderState extends State<SearchNewsListViewBuilder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = SearchNews(Dio()).getNews(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return SearchNewsListView(
              category: widget.category,
              articles: snapshot.data!,
            );
          } else if (snapshot.hasError) {
            return const Text('oops there was an error,try again');
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        });
  }
}
