import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Models/category_data.dart';
import '../../../core/routes/page_routes_name.dart';
import '../../../gen/assets.gen.dart';
import '../view_model/articles_view_model.dart';

class ArticlesListView extends StatefulWidget {
  final CategoryData selectedCategory;
  const ArticlesListView({super.key, required this.selectedCategory});

  @override
  State<ArticlesListView> createState() => _ArticlesListViewState();
}

class _ArticlesListViewState extends State<ArticlesListView> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ArticleViewModel()
        ..getAllSources(widget.selectedCategory.CategoryID),
      child: Consumer<ArticleViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoadingSources && viewModel.sourceList.isEmpty) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.black));
          }

          if (!viewModel.isLoadingSources && viewModel.sourceList.isEmpty) {
            return const Center(
                child: Text("لا توجد مصادر متاحة لهذه الفئة.",
                    style: TextStyle(fontSize: 16, color: Colors.grey)));
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DefaultTabController(
                length: viewModel.sourceList.length,
                initialIndex: viewModel.selectedIndex,
                child: TabBar(
                  onTap: (index) {
                    viewModel.changeTabIndex(index);
                    String newSourceId = viewModel.sourceList[index].SourceId;
                    viewModel.getAllArticles(newSourceId);
                  },
                  indicatorColor: const Color(0xff171717),
                  dividerColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  indicatorPadding: const EdgeInsets.symmetric(vertical: 4),
                  labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  tabs: viewModel.sourceList.map((sourceData) {
                    final isSelected = viewModel.sourceList.indexOf(sourceData) ==
                        viewModel.selectedIndex;
                    return Tab(
                      child: Text(
                        sourceData.SourceName,
                        style: TextStyle(
                          fontSize: isSelected ? 18 : 14,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: const Color(0xff171717),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 15),

              Expanded(
                child: viewModel.isLoadingArticles
                    ? const Center(
                    child: CircularProgressIndicator(color: Colors.black))
                    : ListView.builder(
                  physics: const ClampingScrollPhysics(),
                  itemCount: viewModel.articleList.length,
                  itemBuilder: (context, index) {
                    final article = viewModel.articleList[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          PageRoutesName.news_details,
                          arguments: article,
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xff171717), width: 1.5),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                article.urlToImage ?? '',
                                fit: BoxFit.cover,
                                height: 150,
                                errorBuilder: (context, error, stackTrace) =>
                                    Assets.images.example.image(
                                        fit: BoxFit.cover,
                                        height: 150,
                                        color: Colors.grey[200]),
                              ),
                            ),
                            const SizedBox(height: 10),

                            Text(
                              article.title ?? "عنوان غير متوفر",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff171717),
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),

                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "المصدر : ${article.source?.SourceName ?? "غير معروف"}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffA0A0A0)),
                                  ),
                                ),
                                Text(
                                  article.publishedAt ?? "N/A",
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xffA0A0A0)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}