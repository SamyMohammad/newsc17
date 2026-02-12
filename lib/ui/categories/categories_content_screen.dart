import 'package:flutter/material.dart';
import 'package:news_app_c17/models/category_model.dart';

import 'category_item.dart';

class CategoriesContentScreen extends StatelessWidget {
  final Function onViewCategory;

  const CategoriesContentScreen({super.key, required this.onViewCategory});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            "Good Morning\nHere is Some News For You",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    onViewCategory(CategoryModel.categories[index]);
                  },
                  child: CategoryItem(
                    categoryModel: CategoryModel.categories[index],
                    isEven: index % 2 == 0,
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: 20,
                );
              },

              itemCount: CategoryModel.categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
