class ExamHistory {
  ExamHistory({
    this.historyId,
    this.historyName,
    this.timestamp,
    this.historyUrl,
  });

  ExamHistory.fromJson(dynamic json) {
    historyId = json['History_id'];
    historyName = json['History_name'];
    timestamp = json['timestamp'];
    historyUrl = json['History_url'];
  }
  String? historyId;
  String? historyName;
  String? timestamp;
  String? historyUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['History_id'] = historyId;
    map['History_name'] = historyName;
    map['timestamp'] = timestamp;
    map['History_url'] = historyUrl;
    return map;
  }
}
