class ExamDetail {
  ExamDetail({
    this.examId,
    this.examName,
    this.examDescription,
    this.examImages,
    this.examUrl,
  });

  ExamDetail.fromJson(dynamic json) {
    examId = json['exam_id'];
    examName = json['exam_name'];
    examDescription = json['exam_description'];
    examImages = json['exam_images'];
    examUrl = json['exam_url'];
  }
  String? examId;
  String? examName;
  String? examDescription;
  String? examImages;
  String? examUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['exam_id'] = examId;
    map['exam_name'] = examName;
    map['exam_description'] = examDescription;
    map['exam_images'] = examImages;
    map['exam_url'] = examUrl;
    return map;
  }
}
