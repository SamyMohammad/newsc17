import 'package:flutter/material.dart';
import 'package:news_app_c17/models/news_response.dart';
import 'package:news_app_c17/utils/app_styles.dart';

import 'news_list_view.dart';

class SourceTabView extends StatefulWidget {
  final List<Source> sources;
  const SourceTabView({super.key, required this.sources});

  @override
  State<SourceTabView> createState() => _SourceTabViewState();
}

class _SourceTabViewState extends State<SourceTabView> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sources.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            dividerHeight: 0,
            tabs: _buildTabs(),
            isScrollable: true,
            tabAlignment: TabAlignment.start,
          ),
          Expanded(
            child: NewsListView(
              sourceId: widget.sources[selectedIndex].id ?? '',
            ),
          ),
        ],
      ),
    );
  }

  List<Tab> _buildTabs() {
    return widget.sources
        .map(
          (source) => Tab(
            child: Text(source.name ?? '', style: AppStyles.medium20Black),
          ),
        )
        .toList();
  }
}
