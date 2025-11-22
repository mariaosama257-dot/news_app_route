import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/modules/home/view_model/home_view_model.dart';
import 'package:provider/provider.dart';
import '../../../App_Manager/app_provider.dart';
import '../../../core/routes/page_routes_name.dart';
import '../../../gen/assets.gen.dart';
import '../../../l10n/app_localizations.dart';

import '../Widgets/category_item.dart';
import 'articles_list_view.dart';
import 'custom_drawer.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var appProvider = Provider.of<AppProvider>(context);
    var homeVM = Provider.of<HomeViewModel>(context);
    var local = AppLocalizations.of(context)!;
    var theme = Theme.of(context);

    return Scaffold(
      appBar: appProvider.isSearch()
          ? null
          : AppBar(
        title: Text(
          homeVM.selectedCategory == null ? local.home : homeVM.selectedCategory!.CategoryName,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Bounceable(
              onTap: () {
                Navigator.pushNamed(context, PageRoutesName.search);
              },

              child: Assets.icons.searchIcn.image(
                height: 24,
                color: appProvider.isDark() ? Colors.white : Colors.black,
              ),
            ),
          ),
        ],
      ),
      drawer: CustomDrawer(
        onTap: () {
          Navigator.pop(context);
          homeVM.backToHome();
        },
      ),

      body: Consumer<HomeViewModel>(
        builder: (context, vm, child) {
          if (vm.selectedCategory == null) {
            return Padding(
              padding: const EdgeInsets.all(15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      local.goodMorningHereIsSomeNewsForYou,
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    ...vm.categoryList.map((categoryData) {
                      return CategoryItem(
                        categoryData: categoryData,
                        index: vm.categoryList.indexOf(categoryData),
                        onTap: (category) {
                          vm.onSelectCategory(category);
                        },
                      );
                    }).toList(),
                  ],
                ),
              ),
            );
          }

          else {
            return ArticlesListView(selectedCategory: vm.selectedCategory!);
          }
        },
      ),
    );
  }
}