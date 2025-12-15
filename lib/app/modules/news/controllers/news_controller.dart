import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/modules/news/models/news.dart';
import 'package:rankdmeesuk/app/modules/news/models/news_detail.dart';
import 'package:rankdmeesuk/app/modules/news/services/news_service.dart';
import 'package:rankdmeesuk/app/modules/news/views/news_detail_view.dart';

class NewsController extends GetxController {
  final INewsService newsService = Get.find();
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  GlobalKey<FormState> refreshKey = GlobalKey();
  RxBool isLoading = false.obs;
  RxList<News> newsList = <News>[].obs;
  RxInt currentSlidIndex = 0.obs;
  late CarouselController carouselController;

  @override
  void onInit() async {
    super.onInit();
    await fetchNewsList();
    carouselController = CarouselController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  Future<void> fetchNewsList() async {
    try {
      isLoading(true);
      await newsService.getNewsList().then((response) {
        if (response.newsList.isNotEmpty) {
          newsList(response.newsList);
        }
      });
    } finally {
      isLoading(false);
    }
  }

  Future<void> navigateToNewsDetailScreen(String newsId) async {
    try {
      isLoading(true);
      NewsDetail newsDetailResponse = await newsService.getNewsDetailById(newsId);
      if (newsDetailResponse.statusCode == HttpStatus.ok) {
        Get.to(() => NewsDetailView(),
            arguments: {'newsDetail': newsDetailResponse}, transition: Transition.rightToLeft);
      }
    } finally {
      isLoading(false);
    }
  }

  onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    await fetchNewsList();
    refreshController.refreshCompleted();
  }
}
