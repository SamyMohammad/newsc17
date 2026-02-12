import 'package:flutter/material.dart';
import 'package:news_app_c17/models/category_model.dart';
import 'package:news_app_c17/models/news_response.dart';
import 'package:news_app_c17/ui/category_details/source_tab_view.dart';

class CategoryDetailsScreen extends StatefulWidget {
  static const String routeName = 'category-details';
  final CategoryModel categoryModel;
  const CategoryDetailsScreen({super.key, required this.categoryModel});

  @override
  State<CategoryDetailsScreen> createState() => _CategoryDetailsScreenState();
}

class _CategoryDetailsScreenState extends State<CategoryDetailsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SourceTabView(
      sources: [
        Source(name: "ABC News"),
        Source(name: "ABC News (AU)"),
      ],
    );
  }
}
