import 'package:flutter/material.dart';
import 'package:news_app_c17/utils/app_assets.dart';
import 'package:news_app_c17/utils/app_colors.dart';
import 'package:news_app_c17/utils/app_styles.dart';


import 'drawer_item.dart';

class DrawerWidget extends StatelessWidget {
  final Function onDrawerItemClicked;
  const DrawerWidget({super.key, required this.onDrawerItemClicked});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Container(
          color: AppColors.whiteColor,
          alignment: Alignment.center,
          width: double.infinity,
          height: height * .2,
          child: Text(
            "News App ",
            textAlign: TextAlign.center,
            style: AppStyles.bold24Black,
          ),
        ),
        SizedBox(
          height: height * .02,
        ),
        InkWell(
          onTap: () {
            onDrawerItemClicked();
          },
          child: DrawerItem(title: "Go To Home", icon: AppAssets.homeIcon),
        ),
        SizedBox(
          height: height * .02,
        ),
      ],
    );
  }
}
