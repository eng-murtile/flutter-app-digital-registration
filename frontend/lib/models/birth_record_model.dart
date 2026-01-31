class BirthRecord {
  final int? id;
  final int userId;
  final String childFullName;
  final DateTime dateOfBirth;
  final String placeOfBirth;
  final String gender;
  final String parentNames;
  final String status;

  BirthRecord({
    this.id,
    required this.userId,
    required this.childFullName,
    required this.dateOfBirth,
    required this.placeOfBirth,
    required this.gender,
    required this.parentNames,
    this.status = 'Pending',
  });

  factory BirthRecord.fromJson(Map<String, dynamic> json) {
    return BirthRecord(
      id: json['id'],
      userId: json['user_id'],
      childFullName: json['child_full_name'],
      dateOfBirth: DateTime.parse(json['date_of_birth']),
      placeOfBirth: json['place_of_birth'],
      gender: json['gender'],
      parentNames: json['parent_names'],
      status: json['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'child_full_name': childFullName,
      'date_of_birth': dateOfBirth.toIso8601String().split('T')[0],
      'place_of_birth': placeOfBirth,
      'gender': gender,
      'parent_names': parentNames,
      'status': status,
    };
  }
}
