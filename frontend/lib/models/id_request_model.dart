class IDRequest {
  final int? id;
  final int userId;
  final String fullName;
  final DateTime dateOfBirth;
  final String gender;
  final String phoneNumber;
  final String? photoUrl;
  final String status;

  IDRequest({
    this.id,
    required this.userId,
    required this.fullName,
    required this.dateOfBirth,
    required this.gender,
    required this.phoneNumber,
    this.photoUrl,
    this.status = 'Pending',
  });

  factory IDRequest.fromJson(Map<String, dynamic> json) {
    return IDRequest(
      id: json['id'],
      userId: json['user_id'],
      fullName: json['full_name'],
      dateOfBirth: DateTime.parse(json['date_of_birth']),
      gender: json['gender'],
      phoneNumber: json['phone_number'],
      photoUrl: json['photo_url'],
      status: json['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'full_name': fullName,
      'date_of_birth': dateOfBirth.toIso8601String().split('T')[0],
      'gender': gender,
      'phone_number': phoneNumber,
      'photo_url': photoUrl,
      'status': status,
    };
  }
}
