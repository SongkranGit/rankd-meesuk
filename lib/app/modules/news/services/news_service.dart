import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/news/models/news_detail.dart';
import 'package:rankdmeesuk/app/modules/news/models/news_list_response.dart';

abstract class INewsService {
  Future<NewsListResponse> getNewsList();
  Future<NewsDetail> getNewsDetailById(String? newsId);
}

class NewsService implements INewsService {
  @override
  Future<NewsListResponse> getNewsList() async {
    Response response = await ApiClient().get(ApiEndpoints.NEWS_LIST);
    return NewsListResponse.fromJson(response.data);
  }

  @override
  Future<NewsDetail> getNewsDetailById(String? newsId) async {
    Response response = await ApiClient().get(ApiEndpoints.NEWS_DETAIL.replaceAll("{news_id}", newsId!));
    return NewsDetail.fromJson(response);
  }
}
