import 'package:flutter/material.dart';
import 'package:news_app_c17/models/category_model.dart';
import 'package:news_app_c17/utils/app_colors.dart';

import '../../utils/app_styles.dart';


class CategoryItem extends StatelessWidget {
  final CategoryModel categoryModel;
  final bool isEven;
  const CategoryItem({
    super.key,
    required this.categoryModel,
    required this.isEven,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      height: height * .25,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: isEven
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        textDirection: isEven ? TextDirection.ltr : TextDirection.rtl,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: Image.asset(
              categoryModel.imagePath,
              fit: BoxFit.cover,
              height: height * .25,
              width: width * .45,
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  categoryModel.title,
                  style: AppStyles.medium24White,
                ),
                SizedBox(
                  height: height * .04,
                ),
                _buildViewAllButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildViewAllButton(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * .4,
      height: height * .06,
      decoration: BoxDecoration(
        color: AppColors.greyColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        textDirection: isEven ? TextDirection.ltr : TextDirection.rtl,
        children: [
          Spacer(),
          Text(
            "View All",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Spacer(),
          CircleAvatar(
            backgroundColor: AppColors.whiteColor,
            radius: 25,
            child: Icon(
              isEven
                  ? Icons.arrow_forward_ios_rounded
                  : Icons.arrow_back_ios_new_rounded,
              color: AppColors.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}
