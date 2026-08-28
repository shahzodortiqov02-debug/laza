class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final int orderCount;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.orderCount = 0,
  });

  UserEntity copyWith({
    String? name,
    String? email,
    String? profileImage,
    int? orderCount,
  }) {
    return UserEntity(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      orderCount: orderCount ?? this.orderCount,
    );
  }
}
