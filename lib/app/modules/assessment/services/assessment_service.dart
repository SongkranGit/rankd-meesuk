import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/assessment/models/exam_detail.dart';
import 'package:rankdmeesuk/app/modules/assessment/models/exam_list_response.dart';

abstract class IAssessmentService {
  Future<ExamListResponse> getAssessmentList();
  Future<ExamDetail> getExamById(String examId);
}

class AssessmentService implements IAssessmentService {
  @override
  Future<ExamListResponse> getAssessmentList() async {
    Response response = await ApiClient().get(ApiEndpoints.EXAM_LIST);
    return ExamListResponse.fromJson(response.data);
  }

  @override
  Future<ExamDetail> getExamById(String examId) async {
    Response response = await ApiClient().get(ApiEndpoints.EXAM_DETAIL.replaceAll("{examId}", examId.toString()));
    return ExamDetail.fromJson(response.data);
  }
}
