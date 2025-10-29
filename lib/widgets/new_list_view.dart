import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:karak_news/models/article_model.dart';
import 'package:karak_news/views/web_view_bars.dart';
import 'package:karak_news/widgets/news_title.dart';

class NewsListView extends StatelessWidget {
  final List<ArticleModel> articles;
  const NewsListView({super.key, required this.articles});
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: articles.length,
        (context, index) {
          return GestureDetector(
            onTap: () {
              log('Opening WebView');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WebViewScreen(
                    url: articles[index].urlwebs!,
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: NewsTitle(
                articleModel: articles[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
