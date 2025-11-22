
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/routes/page_routes_name.dart';
import '../../../gen/assets.gen.dart';
import '../view_model/search_view_model.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SearchViewModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Search News'),
          centerTitle: true,
        ),
        body: Consumer<SearchViewModel>(
          builder: (context, viewModel, child) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: TextField(
                    onChanged: (keyword) {
                      if (keyword.length > 2 || keyword.isEmpty) {
                        viewModel.searchForArticles(keyword);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Search for articles...',
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Assets.icons.searchIcn.image(
                          height: 24,
                          width: 24,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      suffixIcon: viewModel.isLoading
                          ? Transform.scale(scale: 0.5, child: const CircularProgressIndicator())
                          : null,
                    ),
                  ),
                ),

                Expanded(
                  child: _buildResultWidget(viewModel, context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildResultWidget(SearchViewModel viewModel, BuildContext context) {
    if (viewModel.isLoading) {
      return const Center(child: Text("Searching..."));
    }

    if (viewModel.searchResult.isEmpty) {
      return const Center(
        child: Text(
          "Type in the search field to find articles.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: viewModel.searchResult.length,
      itemBuilder: (context, index) {
        final article = viewModel.searchResult[index];

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              PageRoutesName.news_details,
              arguments: article,
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xff171717)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  article.urlToImage ?? '',
                  fit: BoxFit.cover,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) => Assets.images.example.image(fit: BoxFit.cover, height: 150),
                ),
                const SizedBox(height: 10),
                // العنوان
                Text(
                  article.title ?? "No Title Available",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("By : ${article.source?.SourceName ?? "Unknown"}", style: const TextStyle(fontSize: 12, color: Color(0xffA0A0A0))),
                    Text(article.publishedAt ?? "N/A", style: const TextStyle(fontSize: 12, color: Color(0xffA0A0A0))),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}