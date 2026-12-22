
class StudentClass {
// Create these private attributes:
  String? _name;
  final String? _studentId;
  double? _grade;

// Create a constructor to initialize all attributes.
  StudentClass(this._name, this._studentId, this._grade);

// Create getters for all attributes.
  String get name => _name ?? "";
  String get studentId => _studentId ?? "";
  double get grade => _grade ?? 0;

// Create setters for name and grade.
 set name(String value) {
    if (value.trim().isNotEmpty) {
      _name = value;
    } else {
      print('Error: Name cannot be empty.');
    }
  }

  set grade(double value) {
// The grade must be between 0 and 100.
    if (value >= 0 && value <= 100) {
      _grade = value;
    }else {
// If someone tries to set a grade outside this range, display an error message and do not update the grade.
      print('Error: Grade must be between 0 and 100. Grade was not updated.');
    }
  }

// Create a method called display_details().
    void displayDetails() {
    print('Student ID: $_studentId');
    print('Name: $_name');
    print('Grade: $_grade');
  }
}

void main() {
  // Create a student object.
  StudentClass student = StudentClass('Mostafa', 'Stu622066', 82.0);
  // Change the student's name.
  student.displayDetails();
  student.name = 'Mostafa Mohamed';
  // Update the student's grade.
  student.grade = 99.5;
  student.displayDetails();
  // Try setting an invalid grade and check that the original grade does not change.
  student.grade = 115; 
  student.displayDetails();
}

