class Employee {
  final String _name;
  final String _employeeId;
  int? _salary;
  final String _department;

//   Create a constructor to initialize all attributes.
  Employee(this._name, this._employeeId, int salary, this._department)
    : _salary = salary < 0 ? 0 : salary;
// Create getters for all attributes.
  String get name => _name;
  String get employeeId => _employeeId;
  int get salary => _salary ?? 0;
  String get department => _department;

// Create a setter for salary.
  set salary(int value) {
// Make sure the salary cannot be negative.
    if (value < 0) {
      print('Invalid salary. Salary cannot be negative.');
    } else {
      _salary = value;
    }
  }


// Create a method called display_info() to display employee information.
  void displayInfo() {
    print('Name: $_name');
    print('Employee ID: $_employeeId');
    print('Department: $_department');
    print('Salary: $_salary');
  }

// Create a method called increase_salary() to increase the employee's salary.
  void increaseSalary(int amount) {
    if (amount <= 0) {
      print('Invalid amount. Increase must be a positive number.');
      return;
    }
    _salary = (_salary ?? 0) + amount;
    print('Salary updated to $_salary');
  }
}

void main() {
  Employee employee = Employee(
    "Mostafa",
    "Dev2713",
    50000,
    "Flutter Development",
  );

  employee.displayInfo();
  employee.displayInfo();
  employee.increaseSalary(15000);
  employee.displayInfo();
}
