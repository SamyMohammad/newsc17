import 'package:flutter/material.dart';
import 'package:news_app_c17/models/news_response.dart';

import 'news_item.dart';

class NewsListView extends StatefulWidget {
  final String sourceId;
  const NewsListView({super.key, required this.sourceId});

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(20),
      separatorBuilder: (context, index) => Divider(height: 20),
      itemBuilder: (context, index) => NewsItem(article: Article()),
      itemCount: 5,
    );
  }
}
