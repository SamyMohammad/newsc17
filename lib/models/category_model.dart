import 'package:news_app_c17/utils/app_assets.dart';

class CategoryModel {
  String id;
  String title;
  String imagePath;
  CategoryModel({
    required this.id,
    required this.title,
    required this.imagePath,
  });
  static List<CategoryModel> categories = [
    CategoryModel(
      id: "general",
      title: "General",
      imagePath: AppAssets.general,
    ),
    CategoryModel(
      id: "business",
      title: "Business",
      imagePath: AppAssets.business,
    ),
    CategoryModel(id: "sports", title: "Sports", imagePath: AppAssets.sports),
    CategoryModel(id: "health", title: "Health", imagePath: AppAssets.health),
    CategoryModel(
      id: "entertainment",
      title: "Entertainment",
      imagePath: AppAssets.entertainment,
    ),
    CategoryModel(
      id: "technology",
      title: "Technology",
      imagePath: AppAssets.technology,
    ),
    CategoryModel(
      id: "science",
      title: "Science",
      imagePath: AppAssets.science,
    ),
  ];
}
