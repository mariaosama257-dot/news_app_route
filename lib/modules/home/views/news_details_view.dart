import 'package:flutter/material.dart';
import 'package:news_app/models/article_data.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailsView extends StatelessWidget {
  final ArticleData articleData;
  const NewsDetailsView({super.key, required this.articleData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(articleData.source?.SourceName ?? "News Details"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              articleData.urlToImage ?? '',
              fit: BoxFit.cover,
              height: 200,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 200, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              articleData.source?.SourceName ?? "Unknown Source",
              style: const TextStyle(fontSize: 12, color: Color(0xffA0A0A0)),
            ),
            const SizedBox(height: 5),
            Text(
              articleData.publishedAt ?? "N/A",
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 12, color: Color(0xffA0A0A0)),
            ),
            const SizedBox(height: 15),
            Text(
              articleData.title ?? "No Title Available",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff171717),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              articleData.content ?? articleData.description ?? "Content not available.",
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xff171717),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () async {
                  final url = Uri.parse(articleData.url ?? '');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Could not launch URL.')),
                    );
                  }
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "View Full Article",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff171717),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}