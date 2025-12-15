import 'package:rankdmeesuk/app/modules/news/models/news.dart';

class NewsListResponse {
  final List<News> newsList;

  NewsListResponse({required this.newsList});

  factory NewsListResponse.fromJson(List<dynamic> parsedJson) {
    List<News> list = <News>[];
    list = parsedJson.map((i) => News.fromJson(i)).toList();
    return NewsListResponse(
      newsList: list,
    );
  }
}
