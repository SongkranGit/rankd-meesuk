import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/assessment/models/exam.dart';
import 'package:rankdmeesuk/app/modules/assessment/models/exam_detail.dart';
import 'package:rankdmeesuk/app/modules/assessment/services/assessment_service.dart';
import 'package:rankdmeesuk/app/modules/assessment/views/assessment_detail_view.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AssessmentController extends GetxController with SingleGetTickerProviderMixin {
  final IAuthRepository authRepository = Get.find();
  final IMemberRepository memberRepository = Get.find();
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  final IAssessmentService assessmentService = Get.put<IAssessmentService>(AssessmentService());
  RxList<Exam> examList = <Exam>[].obs;
  RxList<Exam> filteredExamList = <Exam>[].obs;
  RxBool isLoading = false.obs;
  RxInt tabIndex = 0.obs;
  RxString memberId = "".obs;
  List<String> jobIds = ['1', '2', '3', '4', '5'];
  RxList<String> selectedJobIds = <String>[].obs;
  Rxn<Member> member = Rxn<Member>();
  late WebViewController webViewController;
  GlobalKey<FormState> refreshKey = GlobalKey();
  String token = "";

  @override
  void onInit() async {
    super.onInit();
    var auth = authRepository.getAuth();
    if (auth != null) {
      token = auth.token ?? '';
    }
    webViewController = WebViewController();
    webViewController.setBackgroundColor(ThemeConfig.primaryColor);
    webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    webViewController.setUserAgent('Mozilla/5.0 (iPhone; CPU iPhone OS 15_0 like Mac OS X) AppleWebKit/605.1.15');
    webViewController.enableZoom(true);
    await webViewController.loadRequest(Uri.parse("https://rankdmeesuk.ddc.moph.go.th/exam_list?token=$token"));
    webViewController.addJavaScriptChannel(
      'Toaster',
      onMessageReceived: (JavaScriptMessage message) {},
    );
    webViewController.setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
      debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
    });
    webViewController.addJavaScriptChannel(
      'FlutterCallback',
      onMessageReceived: (JavaScriptMessage message) {
        Get.back();
        Get.back();
      },
    );

    selectedJobIds.addAll(jobIds);
    Member? member = memberRepository.getMember();
    if (member != null) {
      memberId(member.memberId);
    }
    await fetchData();
  }

  @override
  void onReady() async {
    super.onReady();
  }

  @override
  void onClose() {}

  Future<void> fetchData() async {
    try {
      isLoading(true);
      await assessmentService.getAssessmentList().then((response) {
        if (response.exams.isNotEmpty) {
          if (response.exams.isNotEmpty) {
            List<Exam> exams = response.exams;
            examList(exams);
            filteredExamList(exams);
          }
        }
      });
    } finally {
      isLoading(false);
    }
  }

  void refreshExamList() {
    List<Exam> exams = examList.where((exam) => selectedJobIds.contains(exam.jobId)).toList();
    filteredExamList(exams);
  }

  Exam findExamById(String id) {
    return filteredExamList.firstWhere((element) => element.jobId == id);
  }

  Future<void> navigateToAssessmentDetail(String examId) async {
    ExamDetail examDetail = await assessmentService.getExamById(examId);
    if (examDetail != null) {
      Get.to(() => AssessmentDetailView(), arguments: {"examDetail": examDetail});
    }
  }
}
