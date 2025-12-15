import 'package:rankdmeesuk/app/modules/member/models/job.dart';

class JobsResponse {
  final List<Job> jobs;

  JobsResponse({required this.jobs});

  factory JobsResponse.fromJson(List<dynamic> parsedJson) {
    List<Job> list = <Job>[];
    list = parsedJson.map((i) => Job.fromJson(i)).toList();
    return JobsResponse(
      jobs: list,
    );
  }
}
