import 'package:flutter/material.dart';

import 'package:karak_news/widgets/news_list_view_builder.dart';
import 'package:karak_news/widgets/search_bar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title:
            // const SearchBar(),
            const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'JO',
              style: TextStyle(color: Colors.black),
            ),
            Text(
              'News',
              style: TextStyle(color: Colors.orange),
            ),
          ],
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            // SliverToBoxAdapter(child: CategoriesListView()),
            SliverToBoxAdapter(
              child: CategorySearchBar(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 32,
              ),
            ),
            NewsListViewBuilder(),
          ],
        ),
      ),
    );
  }
}
