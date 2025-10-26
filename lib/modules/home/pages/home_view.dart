import 'package:flutter/material.dart';
import 'package:news_app/main.dart';

import '../../../gen/assets.gen.dart';
import '../../../models/category_data.dart';
import '../widgets/category_item.dart';
import 'articles_list_view.dart';
import 'custom_drawer.dart';

class HomeView extends StatefulWidget {

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  CategoryData? selectedCategory;
  List<CategoryData> categoryList = [
    CategoryData(
      CategoryID: 'general',
      CategoryName: 'General',
      CategoryImage: Assets.images.generalImg.path,
    ),
    CategoryData(
      CategoryID: 'business',
      CategoryName: 'Business',
      CategoryImage: Assets.images.businessImg.path,
    ),
    CategoryData(
      CategoryID: 'sports',
      CategoryName: 'Sports',
      CategoryImage: Assets.images.sportsImg.path,
    ),
    CategoryData(
      CategoryID: 'technology',
      CategoryName: 'Technology',
      CategoryImage: Assets.images.technologyImg.path,
    ),

    CategoryData(
      CategoryID: 'science',
      CategoryName: 'Science',
      CategoryImage: Assets.images.scienceImg.path,
    ),
    CategoryData(
      CategoryID: 'health',
      CategoryName: 'Health',
      CategoryImage: Assets.images.healthImg.path,
    ),
    CategoryData(
      CategoryID: 'entertainment',
      CategoryName: 'Entertainment',
      CategoryImage: Assets.images.entertainmentImg.path,
    ),
  ];


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory== null?"Home":selectedCategory!.CategoryName),
        centerTitle: true,
        actions: [Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Assets.icons.searchIcn.image(),
        )]
      ),
      drawer: CustomDrawer(
        onTap: (){
          setState(() {
            selectedCategory = null;
            navigatorKey.currentState!.pop();
          });
        },
      ),
      body:selectedCategory== null? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              Text("Good Morning\nHere is Some News For You",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Color(0xff171717),
                height: 1.5,
              )),
              ...categoryList.map((categoryData){
                return CategoryItem(categoryData: categoryData,
                    index: categoryList.indexOf(categoryData),
                    onTap: onSelectCategory,
      );
                }),
            ],
          ),
        ),
      ):ArticlesListView(selectedCategory:  selectedCategory!),

    );
  }
  void onSelectCategory(CategoryData categoryData){
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
