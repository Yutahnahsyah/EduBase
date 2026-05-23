class GradeRecord {
  final String subject;
  final double score;
  final String semester;

  GradeRecord({
    required this.subject,
    required this.score,
    required this.semester,
  });
}

class ScheduleSlot {
  final String day;
  final String time;
  final String subjectCode;
  final String subjectName;
  final String room;

  ScheduleSlot({
    required this.day,
    required this.time,
    required this.subjectCode,
    required this.subjectName,
    required this.room,
  });
}

class UserAccount {
  final String id;
  final String password;
  final String name;
  final String role;
  final List<GradeRecord> grades;
  final List<ScheduleSlot> schedule;

  final String email;
  final String birthday;
  final int age;
  final String contact;
  final String address;
  final String yearLevel;
  final String section;
  final String status;
  final String campus;
  final String? imagePath;

  UserAccount({
    required this.id,
    required this.password,
    required this.name,
    required this.role,
    required this.grades,
    required this.schedule,
    required this.email,
    required this.birthday,
    required this.age,
    required this.contact,
    required this.address,
    required this.yearLevel,
    required this.section,
    required this.status,
    required this.campus,
    this.imagePath,
  });
}

final List<UserAccount> mockUsers = [
  UserAccount(
    id: "024-901",
    password: "jhaven",
    name: "Jhaven Viray",
    role: "Student",
    email: "jhaven.viray@bcc.edu.ph",
    birthday: "June 22, 2006",
    age: 19,
    contact: "+63-945-230-4086",
    address: "Bolosan, San Carlos City, Pangasinan",
    yearLevel: "2nd Year",
    section: "BSIT 2-A",
    status: "Enrolled",
    campus: "BCC Main",
    grades: [
      GradeRecord(
        subject: "Applications Development And Emerging Technologies",
        score: 100.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Dance (Philippine Traditional Dances)",
        score: 95.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Database Administration",
        score: 90.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Platform Technologies",
        score: 85.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Reading In The Philippine History",
        score: 80.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Routing And Switching",
        score: 75.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Visual Graphic Design NC III",
        score: 70.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Web System and Technologies 1",
        score: 65.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Applications Development And Emerging Technologies",
        score: 60.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Dance (Philippine Traditional Dances)",
        score: 55.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Database Administration",
        score: 50.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Platform Technologies",
        score: 45.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Reading In The Philippine History",
        score: 40.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Routing And Switching",
        score: 35.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Visual Graphic Design NC III",
        score: 30.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Web System and Technologies 1",
        score: 25.0,
        semester: "Second Semester",
      ),
    ],

    schedule: [
      ScheduleSlot(
        day: "Mon",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Web Systems And Technologies 1",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Database Administration",
        room: "F2F (Magic Room 4)",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "11:00 AM - 12:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading Visual Art",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "01:00 PM - 04:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Routing And Switching",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Tue",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Platform Technologies",
        room: "F2F (Magic Lab B)",
      ),
      ScheduleSlot(
        day: "Tue",
        time: "01:00 PM - 02:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Applications Development And Emerging Technologies",
        room: "F2F (Computer Lab A)",
      ),
      ScheduleSlot(
        day: "Tue",
        time: "05:30 PM - 07:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading In The Philippine History",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Wed",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Web Systems And Technologies 1",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Wed",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Database Administration",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Wed",
        time: "11:00 AM - 12:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading Visual Art",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Thu",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Platform Technologies",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Thu",
        time: "01:00 PM - 02:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Applications Development And Emerging Technologies",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Thu",
        time: "05:30 PM - 07:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading In The Philippine History",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Sat",
        time: "07:30 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Dance (Philippine Traditional Dances)",
        room: "F2F",
      ),
      ScheduleSlot(
        day: "Sat",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Visual Graphic Design NC III",
        room: "Online",
      ),
    ],
  ),

  UserAccount(
    id: "024-044",
    password: "jean123",
    name: "Jean Niña Vilchess",
    role: "Student",
    email: "jean.vilchess@bcc.edu.ph",
    birthday: "June 26, 2002",
    age: 23,
    contact: "+63-956-345-1611",
    address: "Navatat,, Pangasinan",
    yearLevel: "2nd Year",
    section: "BSIT 2-A",
    status: "Enrolled",
    campus: "BCC Main",
    grades: [
      GradeRecord(
        subject: "Applications Development And Emerging Technologies",
        score: 100.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Dance (Philippine Traditional Dances)",
        score: 95.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Database Administration",
        score: 90.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Platform Technologies",
        score: 85.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Reading In The Philippine History",
        score: 80.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Routing And Switching",
        score: 75.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Visual Graphic Design NC III",
        score: 70.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Web System and Technologies 1",
        score: 65.0,
        semester: "First Semester",
      ),
      GradeRecord(
        subject: "Applications Development And Emerging Technologies",
        score: 60.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Dance (Philippine Traditional Dances)",
        score: 55.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Database Administration",
        score: 50.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Platform Technologies",
        score: 45.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Reading In The Philippine History",
        score: 40.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Routing And Switching",
        score: 35.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Visual Graphic Design NC III",
        score: 30.0,
        semester: "Second Semester",
      ),
      GradeRecord(
        subject: "Web System and Technologies 1",
        score: 25.0,
        semester: "Second Semester",
      ),
    ],

    schedule: [
      ScheduleSlot(
        day: "Mon",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Web Systems And Technologies 1",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Database Administration",
        room: "F2F (Magic Room 4)",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "11:00 AM - 12:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading Visual Art",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Mon",
        time: "01:00 PM - 04:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Routing And Switching",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Tue",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Platform Technologies",
        room: "F2F (Magic Lab B)",
      ),
      ScheduleSlot(
        day: "Tue",
        time: "01:00 PM - 02:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Applications Development And Emerging Technologies",
        room: "F2F (Computer Lab A)",
      ),
      ScheduleSlot(
        day: "Tue",
        time: "05:30 PM - 07:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading In The Philippine History",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Wed",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Web Systems And Technologies 1",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Wed",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Database Administration",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Wed",
        time: "11:00 AM - 12:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading Visual Art",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Thu",
        time: "08:00 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Platform Technologies",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Thu",
        time: "01:00 PM - 02:30 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Applications Development And Emerging Technologies",
        room: "Online",
      ),
      ScheduleSlot(
        day: "Thu",
        time: "05:30 PM - 07:00 PM",
        subjectCode: "BSIT 2-A",
        subjectName: "Reading In The Philippine History",
        room: "Online",
      ),

      ScheduleSlot(
        day: "Sat",
        time: "07:30 AM - 09:30 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Dance (Philippine Traditional Dances)",
        room: "F2F",
      ),
      ScheduleSlot(
        day: "Sat",
        time: "09:30 AM - 11:00 AM",
        subjectCode: "BSIT 2-A",
        subjectName: "Visual Graphic Design NC III",
        room: "Online",
      ),
    ],
  ),
];
