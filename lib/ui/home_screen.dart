import 'package:flutter/material.dart';
import 'package:news_app_c17/models/category_model.dart';
import 'package:news_app_c17/utils/app_colors.dart';


import 'categories/categories_content_screen.dart';
import 'category_details/category_details_screen.dart';
import 'drawer/drawer_widget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.blackColor,
        child: DrawerWidget(
          onDrawerItemClicked: onItemDrawerClicked,
        ),
      ),
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? "Home" : selectedCategory!.title,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
      // body: CategoryDetailsScreen(),
      body: selectedCategory == null
          ? CategoriesContentScreen(
              onViewCategory: onViewCategory,
            )
          : CategoryDetailsScreen(
              categoryModel: selectedCategory!,
            ),
    );
  }

  CategoryModel? selectedCategory;

  void onViewCategory(CategoryModel newCategoryModel) {
    selectedCategory = newCategoryModel;
    setState(() {});
  }

  onItemDrawerClicked() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }
}
