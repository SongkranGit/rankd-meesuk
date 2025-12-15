import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/models/exam_history_response.dart';

abstract class IAssessmentHistoryService {
  Future<ExamHistoryListResponse> getExamHistoryList(String? memberId);
}

class AssessmentHistoryService extends IAssessmentHistoryService {
  @override
  Future<ExamHistoryListResponse> getExamHistoryList(String? memberId) async {
    Response response = await ApiClient().get(ApiEndpoints.EXAM_HISTORY_LIST.replaceAll("{member_id}", memberId!));
    return ExamHistoryListResponse.fromJson(response.data);
  }
}
