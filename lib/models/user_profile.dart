class UserProfile {
  String name;
  String email;
  String age;
  String dob;
  String gender;
  String city;
  String phone;

  UserProfile({
    this.name = '',
    this.email = '',
    this.age = '',
    this.dob = '',
    this.gender = '',
    this.city = '',
    this.phone = '',
  });

  // Global instance for simple state management in prototype
  static final UserProfile current = UserProfile();
}
