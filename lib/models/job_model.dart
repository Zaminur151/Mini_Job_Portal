class JobModel {
  final int id;
  final String title;
  final String company;
  final String location;
  final double salary;

  JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.salary,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'],
      title: json['title'],
      company: json['brand'] ?? 'Unknown Company',
      location: 'Remote',
      salary: (json['price'] ?? 0).toDouble(),
    );
  }
}
