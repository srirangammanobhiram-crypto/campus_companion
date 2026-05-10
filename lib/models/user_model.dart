class UserModel {
  String name;
  String email;
  String course;
  String year;
  String phone;

  UserModel({
    required this.name,
    required this.email,
    this.course = 'B.Tech Computer Science',
    this.year = '3rd Year',
    this.phone = '+91 9876543210',
  });
}
