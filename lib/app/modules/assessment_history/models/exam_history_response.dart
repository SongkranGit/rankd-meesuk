import 'package:rankdmeesuk/app/modules/assessment_history/models/exam_history.dart';

class ExamHistoryListResponse {
  final List<ExamHistory> examList;

  ExamHistoryListResponse({required this.examList});

  factory ExamHistoryListResponse.fromJson(List<dynamic> parsedJson) {
    List<ExamHistory> list = <ExamHistory>[];
    list = parsedJson.map((i) => ExamHistory.fromJson(i)).toList();
    return ExamHistoryListResponse(
      examList: list,
    );
  }
}
