import 'package:rankdmeesuk/app/modules/assessment/models/exam.dart';

class ExamListResponse {
  final List<Exam> exams;

  ExamListResponse({required this.exams});

  factory ExamListResponse.fromJson(List<dynamic> parsedJson) {
    List<Exam> list = <Exam>[];
    list = parsedJson.map((i) => Exam.fromJson(i)).toList();
    return ExamListResponse(
      exams: list,
    );
  }
}
