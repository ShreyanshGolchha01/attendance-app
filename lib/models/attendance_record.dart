class AttendanceRecord {
  final String id;
  final String periodName;
  final int periodNumber;
  final int totalPeriods;
  final DateTime date;
  final int studentsPresent;
  final int totalStudents;
  final String videoStatus;
  final String? videoUrl;
  final Duration? videoDuration;
  final double? videoSize; // in MB

  AttendanceRecord({
    required this.id,
    required this.periodName,
    required this.periodNumber,
    required this.totalPeriods,
    required this.date,
    required this.studentsPresent,
    required this.totalStudents,
    required this.videoStatus,
    this.videoUrl,
    this.videoDuration,
    this.videoSize,
  });

  // Mock data generator
  static List<AttendanceRecord> getMockRecords() {
    return [
      AttendanceRecord(
        id: '1',
        periodName: 'Mathematics',
        periodNumber: 1,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 1)),
        studentsPresent: 45,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video1.mp4',
        videoDuration: const Duration(minutes: 2, seconds: 30),
        videoSize: 12.5,
      ),
      AttendanceRecord(
        id: '2',
        periodName: 'Physics',
        periodNumber: 2,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 1)),
        studentsPresent: 48,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video2.mp4',
        videoDuration: const Duration(minutes: 3, seconds: 15),
        videoSize: 15.2,
      ),
      AttendanceRecord(
        id: '3',
        periodName: 'Chemistry',
        periodNumber: 3,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 2)),
        studentsPresent: 42,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video3.mp4',
        videoDuration: const Duration(minutes: 2, seconds: 45),
        videoSize: 13.8,
      ),
      AttendanceRecord(
        id: '4',
        periodName: 'English Literature',
        periodNumber: 4,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 3)),
        studentsPresent: 46,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video4.mp4',
        videoDuration: const Duration(minutes: 2, seconds: 55),
        videoSize: 14.1,
      ),
      AttendanceRecord(
        id: '5',
        periodName: 'Computer Science',
        periodNumber: 1,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 4)),
        studentsPresent: 49,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video5.mp4',
        videoDuration: const Duration(minutes: 3, seconds: 20),
        videoSize: 16.3,
      ),
      AttendanceRecord(
        id: '6',
        periodName: 'Biology',
        periodNumber: 2,
        totalPeriods: 6,
        date: DateTime.now().subtract(const Duration(days: 5)),
        studentsPresent: 44,
        totalStudents: 50,
        videoStatus: 'Uploaded',
        videoUrl: 'https://example.com/video6.mp4',
        videoDuration: const Duration(minutes: 2, seconds: 40),
        videoSize: 13.2,
      ),
    ];
  }

  String getAttendancePercentage() {
    return '${((studentsPresent / totalStudents) * 100).toStringAsFixed(1)}%';
  }
}
