class Job {
  var jobId;
  var jobName;

  Job({
    this.jobId,
    this.jobName,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      jobId: json["job_id"],
      jobName: json["job_name"],
    );
  }

  static List<Job>? fromJsonList(List list) {
    if (list == null) return null;
    return list.map((item) => Job.fromJson(item)).toList();
  }
}
