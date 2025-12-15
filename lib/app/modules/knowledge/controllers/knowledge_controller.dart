import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/modules/knowledge/bindings/knowledge_binding.dart';
import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge.dart';
import 'package:rankdmeesuk/app/modules/knowledge/services/knowledge_service.dart';
import 'package:rankdmeesuk/app/modules/knowledge/views/knowledge_detail_view.dart';
import 'package:url_launcher/url_launcher.dart';

class KnowledgeController extends GetxController {
  final IKnowledgeService knowledgeService = Get.find();
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  GlobalKey<FormState> refreshKey = GlobalKey();
  RxBool isLoading = false.obs;
  RxList<Knowledge> knowledgeList = <Knowledge>[].obs;
  RxInt currentSlidIndex = 0.obs;
  late CarouselController carouselController;

  @override
  void onInit() async {
    super.onInit();
    await fetchData();
    carouselController = CarouselController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  fetchData() async {
    try {
      isLoading(true);
      await knowledgeService.fetchKnowledgeList().then((response) {
        if (response.knowledgeList.isNotEmpty) {
          knowledgeList(response.knowledgeList);
        }
      });
    } finally {
      isLoading(false);
    }
  }

  Future<void> navigateToKnowledgeDetailScreen(String knowledgeId) async {
    try {
      isLoading(true);
      await knowledgeService.getKnowledgeById(knowledgeId).then((response) {
        Get.to(() => KnowledgeDetailView(),
            arguments: {'knowledge': response}, transition: Transition.rightToLeft, binding: KnowledgeBinding());
      });
    } finally {
      isLoading(false);
    }
  }

  Future<void> launchInBrowser(String url) async {
    final Uri param = Uri.parse(url);
    if (!await launchUrl(
      param,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    await fetchData();
    refreshController.refreshCompleted();
  }
}
