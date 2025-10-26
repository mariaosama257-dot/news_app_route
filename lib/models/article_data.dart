import 'package:news_app/models/source_data.dart';

class ArticleData {
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;
  final SourceData? source; // جعل المصدر قابلاً للـ null

  ArticleData({
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.source,
  });

  factory ArticleData.fromJson(Map<String, dynamic> json) {
    return ArticleData(
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'],
      content: json['content'],
      // فحص إذا كان مفتاح 'source' موجوداً قبل محاولة تحويله
      source: json['source'] != null ? SourceData.fromJson(json['source']) : null,
    );
  }
}
/*import 'package:news_app/models/source_data.dart';

class ArticleData{
  // final String author;
   final String title;
   final String description;
   final String url;
   final String urlToImage;
   final String publishedAt;
   final String content;
   final SourceData source;

  ArticleData({
  //  required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
    required this.source
  });

  factory ArticleData.fromJson(Map<String, dynamic> json){
    return ArticleData(
  // author: json['author']??'',
   title: json['title'],
   description: json['description'],
   url: json['url'],
   urlToImage: json['urlToImage'],
   publishedAt: json['publishedAt'],
   content: json['content'],
        //tri2a tni
        //json ['source']['id'],
        //json ['source']['name'],
        source: SourceData.fromJson(json['source']),

    );
  }
}*/
