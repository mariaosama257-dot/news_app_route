import 'package:flutter/material.dart';
import 'package:news_app/models/category_data.dart';

import '../../../gen/assets.gen.dart';
import '../../../models/article_data.dart';
import '../../../models/source_data.dart';
import '../../../network/api_services.dart';

class ArticlesListView extends StatefulWidget {
  final CategoryData selectedCategory;
  const ArticlesListView({super.key, required this.selectedCategory});

  @override
  State<ArticlesListView> createState() => _ArticlesListViewState();
}

class _ArticlesListViewState extends State<ArticlesListView> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SourceData>>( // تحديد النوع
      future: ApiServices.getAllSources(widget.selectedCategory.CategoryID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error loading sources: ${snapshot.error.toString()}'));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        List<SourceData> sourceList = snapshot.data ?? [];

        // ******** التعديل الرئيسي لحل مشكلة RangeError ********
        if (sourceList.isEmpty) {
          return const Center(child: Text('لا توجد مصادر أخبار متاحة لهذه الفئة.'));
        }
        // *************************************************

        return Column(
          children: [
            const SizedBox(height: 15),
            DefaultTabController(
              length: sourceList.length,
              child: TabBar(
                onTap: (value) {
                  // استخدام setState لتحديث الشاشة وعرض مقالات المصدر الجديد
                  setState(() {
                    selectedIndex = value;
                  });
                },
                indicatorColor: Colors.black,
                dividerColor: Colors.transparent,
                padding: EdgeInsets.zero,
                indicatorPadding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                tabAlignment: TabAlignment.start,
                tabs: sourceList.map((sourceData) {
                  return Text(
                    sourceData.SourceName,
                    style: TextStyle(
                      fontSize: sourceList.indexOf(sourceData) == selectedIndex ? 18 : 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff171717),
                    ),
                  );
                }).toList(),
                isScrollable: true,
              ),
            ),

            // تحديد النوع لـ List<ArticleData>
            FutureBuilder<List<ArticleData>>(
              // نستخدم sourceList[selectedIndex] بأمان لأننا فحصنا أنها ليست فارغة
              future: ApiServices.getAllArticles(sourceList[selectedIndex].SourceId),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error loading articles: ${snapshot.error.toString()}'));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Expanded(child: Center(child: CircularProgressIndicator()));
                }

                List<ArticleData> articleList = snapshot.data ?? [];

                if (articleList.isEmpty) {
                  return const Expanded(child: Center(child: Text('لا توجد مقالات من هذا المصدر حالياً.')));
                }

                return Expanded(
                  child: ListView.builder(
                    physics: const ClampingScrollPhysics(),
                    itemCount: articleList.length,
                    itemBuilder: (context, index) {
                      final article = articleList[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xff171717)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // استخدام Image.network مع فحص الـ null لقيمة urlToImage
                            Image.network(
                              article.urlToImage ?? '', // إذا كان null، استخدم سلسلة فارغة أو رابط صورة placeholder
                              fit: BoxFit.cover,
                              height: 150,
                              // في حال فشل تحميل الصورة، اعرض الصورة الافتراضية
                              errorBuilder: (context, error, stackTrace) => Assets.images.example.image(fit: BoxFit.cover, height: 150),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              // استخدام ?? لتوفير قيمة بديلة إذا كان title هو null
                              article.title ?? "عنوان غير متوفر",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff171717),
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  // استخدام ?. للوصول الآمن لاسم المصدر
                                  "By : ${article.source?.SourceName ?? "غير معروف"}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xffA0A0A0),
                                  ),
                                ),
                                Text(
                                  article.publishedAt ?? "N/A",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xffA0A0A0),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
/*import 'package:flutter/material.dart';
import 'package:news_app/models/category_data.dart';

import '../../../gen/assets.gen.dart';
import '../../../models/article_data.dart';
import '../../../models/source_data.dart';
import '../../../network/api_services.dart';

class ArticlesListView extends StatefulWidget {
  final CategoryData selectedCategory;
  const ArticlesListView({super.key, required this.selectedCategory});

  @override
  State<ArticlesListView> createState() => _ArticlesListViewState();
}

class _ArticlesListViewState extends State<ArticlesListView> {
  int selectedIndex=0;

 // final List<SourceData> _sourceList = [
 //    SourceData(SourceId: 'bbc', SourceName: 'BBC'),
 //    SourceData(SourceId: 'cnn', SourceName: 'CNN'),
 //    SourceData(SourceId: 'fox', SourceName: 'Fox'),
 //    SourceData(SourceId: 'google', SourceName: 'Google'),
 //    SourceData(SourceId: 'msnbc', SourceName: 'MSNBC'),
 //    SourceData(SourceId: 'nbc', SourceName: 'NBC'),
 //    SourceData(SourceId: 'cnbc', SourceName: 'CNBC'),
 //    SourceData(SourceId: 'espn', SourceName: 'ESPN'),
 //    SourceData(SourceId: 'fox', SourceName: 'Fox'),
 //    SourceData(SourceId: 'google', SourceName: 'Google'),
 //    SourceData(SourceId: 'msnbc', SourceName: 'MSNBC'),
 //
 //
 //
 //
 //  ];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiServices.getAllSources(widget.selectedCategory.CategoryID),
      builder: (context, snapshot) {
        if(snapshot.hasError){
          return Text(snapshot.error.toString());
        }
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(),);
        }
        List<SourceData> sourceList=snapshot.data??[];
        return Column(
          children: [
            SizedBox(height: 15,),
            DefaultTabController(
                length: sourceList.length,
                child: TabBar(
                  onTap: (value){
                    //  setState(() {
                    selectedIndex = value;
                    // });
                  },
                  indicatorColor: Colors.black,
                  dividerColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  indicatorPadding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.symmetric(horizontal: 12),
                  tabAlignment: TabAlignment.start,
                  tabs: sourceList.map((sourceData){
                    return Text( sourceData.SourceName,
                      style: TextStyle(
                        fontSize: sourceList.indexOf(sourceData)== selectedIndex
                            ?18
                            :14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff171717),
                      ),
                    );
                  }).toList(),
                  isScrollable: true,)

            ),

            FutureBuilder(future: ApiServices.getAllArticles(sourceList[selectedIndex].SourceId),
              builder: (context, snapshot) {
                if(snapshot.hasError){
                  return Text(snapshot.error.toString());
                }
                if(snapshot.connectionState==ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator(),);
                }
                List<ArticleData> articleList=snapshot.data??[];
              return Expanded(child: ListView.builder(
                physics: ClampingScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xff171717),
                      ),
                    ),
                    child: Column(
                      spacing: 10,
                      children: [
                        Assets.images.example.image(fit: BoxFit.cover),
                        Text(

                         // "40-year-old man falls 200 feet to his death while canyoneering at national park"
                          articleList[index].title,
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff171717),
                            height: 1.1
                        ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "By :${articleList[index].source.SourceName}"
                                 // " Jon Haworth"
                              ,style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffA0A0A0),
                            ),
                            ),
                            Text(
                              articleList[index].publishedAt
                              //"15 minutes ago"
                              ,style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffA0A0A0),
                            ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },));
            },),
          ],
        );

      },
      // child: Column(
      //   children: [
      //
      //     FutureBuilder(
      //
      //
      //     ),
      //
      //
      //   ],
      //
      // ),
    );
  }
}*/
