class Exam {
  Exam({this.jobId, this.jobName, this.jobExam, this.jobTopic});

  Exam.fromJson(dynamic json) {
    jobId = json['job_id'];
    jobName = json['job_name'];
    jobTopic = json['job_topic'];
    if (json['job_exam'] != null) {
      jobExam = [];
      json['job_exam'].forEach((v) {
        jobExam?.add(JobExam.fromJson(v));
      });
    }
  }
  String? jobId;
  String? jobName;
  String? jobTopic;
  List<JobExam>? jobExam;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['job_id'] = jobId;
    map['job_name'] = jobName;
    map['job_topic'] = jobTopic;
    if (jobExam != null) {
      map['job_exam'] = jobExam?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class JobExam {
  JobExam({
    this.examId,
    this.examCode,
    this.examName,
    this.examIcon,
    this.examOrder,
  });

  JobExam.fromJson(dynamic json) {
    examId = json['exam_id'];
    examCode = json['exam_code'];
    examName = json['exam_name'];
    examIcon = json['exam_icon'];
    examOrder = json['exam_order'];
  }
  String? examId;
  String? examCode;
  String? examName;
  String? examIcon;
  String? examOrder;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['exam_id'] = examId;
    map['exam_code'] = examCode;
    map['exam_name'] = examName;
    map['exam_icon'] = examIcon;
    map['exam_order'] = examOrder;
    return map;
  }
}
