class UserProfile {
  final String name;
  final String studentId;
  final String email;
  final String department;
  final String contactNumber;
  final String imagePath;
  final bool isAssetImage;

  const UserProfile({
    required this.name,
    required this.studentId,
    required this.email,
    required this.department,
    required this.contactNumber,
    required this.imagePath,
    required this.isAssetImage,
  });

  UserProfile copyWith({
    String? name,
    String? studentId,
    String? email,
    String? department,
    String? contactNumber,
    String? imagePath,
    bool? isAssetImage,
  }) {
    return UserProfile(
      name: name ?? this.name,
      studentId: studentId ?? this.studentId,
      email: email ?? this.email,
      department: department ?? this.department,
      contactNumber: contactNumber ?? this.contactNumber,
      imagePath: imagePath ?? this.imagePath,
      isAssetImage: isAssetImage ?? this.isAssetImage,
    );
  }
}