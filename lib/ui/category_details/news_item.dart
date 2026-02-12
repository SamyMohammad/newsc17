import 'package:flutter/material.dart';
import 'package:news_app_c17/models/news_response.dart';
import 'package:news_app_c17/utils/app_colors.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  final Article article;
  const NewsItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * .02,
        vertical: height * .01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.blackColor, width: 2),
      ),
      child: Column(
        spacing: height * .02,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              "assets/images/news.jpg",
              width: double.infinity,
              height: height * .25,
              fit: BoxFit.fill,
            ),
          ),
          Text(
            article.title ?? '',
            style: Theme.of(context).textTheme.labelLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Row(
            children: [
              Text(
                article.author ?? '',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const Spacer(),
              Text(
                timeago.format(DateTime.parse(article.publishedAt ?? '')),

                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
