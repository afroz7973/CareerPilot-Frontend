class JobModel {
  final String id;
  final String title;
  final String description;
  final List<String> skills;
  final int package;
  final String location;
  final double cgpaCriteria;
  final List<String> branchCriteria;
  final String deadline;
  final String status;
  final RecruiterModel? recruiter;

  JobModel({
    required this.id,
    required this.title,
    required this.description,
    required this.skills,
    required this.package,
    required this.location,
    required this.cgpaCriteria,
    required this.branchCriteria,
    required this.deadline,
    required this.status,
    this.recruiter,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      package: json['package'] ?? 0,
      location: json['location'] ?? '',
      cgpaCriteria: (json['cgpaCriteria'] ?? 0).toDouble(),
      branchCriteria: List<String>.from(json['branchCriteria'] ?? []),
      deadline: json['deadline'] ?? '',
      status: json['status'] ?? '',
      recruiter: json['recruiterId'] != null
          ? RecruiterModel.fromJson(json['recruiterId'])
          : null,
    );
  }
}

class RecruiterModel {
  final String id;
  final String name;
  final String email;

  RecruiterModel({required this.id, required this.name, required this.email});

  factory RecruiterModel.fromJson(Map<String, dynamic> json) {
    return RecruiterModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}
