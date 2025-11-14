class Teacher {
  final String id;
  final String name;
  final String email;
  final String department;
  final String phone;

  Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    required this.phone,
  });

  // Mock teacher data
  static Teacher getMockTeacher() {
    return Teacher(
      id: 'T12345',
      name: 'Prof. John Smith',
      email: 'john.smith@university.edu',
      department: 'Computer Science',
      phone: '+1 234 567 8900',
    );
  }
}
