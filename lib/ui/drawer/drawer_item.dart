import 'package:flutter/material.dart';
import 'package:news_app_c17/utils/app_colors.dart';
import 'package:news_app_c17/utils/app_styles.dart';


class DrawerItem extends StatelessWidget {
  final String title;
  final String icon;
  const DrawerItem({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ImageIcon(
            AssetImage(icon),
            color: AppColors.whiteColor,
          ),
          SizedBox(width: 10),
          Text(title, style: AppStyles.bold20White),
        ],
      ),
    );
  }
}
