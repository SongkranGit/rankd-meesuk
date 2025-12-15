import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/models/exam_history.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/services/assessment_history_service.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AssessmentHistoryController extends GetxController {
  final IMemberRepository memberRepository = Get.find();
  final IAssessmentHistoryService assessmentHistoryService = Get.find();
  RxList<ExamHistory> examHistoryList = <ExamHistory>[].obs;
  RxBool isLoading = false.obs;
  late WebViewController webViewController;

  @override
  void onInit() async {
    super.onInit();
    await fetchExamHistoryList();
    webViewController = WebViewController();
    webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchExamHistoryList() async {
    Member? member = memberRepository.getMember();
    if (member != null) {
      try {
        isLoading(true);
        await assessmentHistoryService.getExamHistoryList(member.memberId).then((response) {
          if (response.examList.isNotEmpty) {
            examHistoryList(response.examList);
          }
        });
      } finally {
        isLoading(false);
      }
    }
  }
}
