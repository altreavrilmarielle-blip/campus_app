class Course {
  const Course(this.id, this.code, this.title);
  final String id, code, title;
}

const courses = [
  Course('cs101', 'CS 101', 'Introduction to Computing'),
  Course('cs102', 'CS 102', 'Computer Programming'),
  Course('cs201', 'CS 201', 'Data Structures and Algorithms'),
  Course('cs202', 'CS 202', 'Object-Oriented Programming'),
  Course('it210', 'IT 210', 'Database Systems'),
  Course('it220', 'IT 220', 'Networking Fundamentals'),
  Course('it310', 'IT 310', 'Mobile Programming'),
  Course('math21', 'MATH 21', 'Discrete Mathematics'),
];


String signedUpName = '';