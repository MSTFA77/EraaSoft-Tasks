// Create three independent classes
class Employee {
  String? name;
  String? employeeId;
  double? _salary;
  // Create a constructor to initialize all attributes.
  Employee(this.name, this.employeeId, this._salary);

  // Create a getter and setter for salary.
  double get salary => _salary ?? 0;
  set salary(double value) {
    if (value < 0) {
      // Make sure the salary cannot be negative.
      print('Invalid salary. Salary cannot be negative.');
    } else {
      _salary = value;
    }
  }

  // Create a method called display_info() to display employee information.
  void displayInfo() {
    print('Employee ID: $employeeId');
    print('Name: $name');
    print('Salary $_salary');
  }
}

class Manager {
  // Create a constructor to initialize all attributes.
  int? teamSize;
  String? name;
  String? employeeId;
  double? salary;
  Manager(this.teamSize, this.name, this.employeeId, this.salary);
  // Create a method called display_info() to display manager information.
  void displayInfo() {
    print('Employee ID: $employeeId');
    print('Name: $name');
    print('Salary $salary');
  }

  // Create a method called display_role() that prints "I am a Manager".
  void displayRole() {
    print("I am a Manager");
  }
}

class Developer {
  String? name;
  String? employeeId;
  double? salary;
  String? programmingLanguage;

  // Create a constructor to initialize all attributes.
  Developer(this.name, this.employeeId, this.salary, this.programmingLanguage);
  // Create a method called display_info() to display developer information.
  void displayInfo() {
    print('Employee ID: $employeeId');
    print('Name: $name');
    print('Salary $salary');
  }

  // Create a method called display_role() that prints "I am a Developer".
  void displayRole() {
    print("I am a Developer");
  }
}

void main() {
  // Create one Employee object.
  Employee employee = Employee("Karim", "SW4584", 50000);
  // Create one Manager object.
  Manager manager = Manager(4, "Mostafa", "SW1111", 70000);
  // Create two Developer objects.
  Developer developer = Developer("Moaz", "SW52871", 60000, "Go");
  Developer developer2 = Developer("Adam", "SW6974", 60000, "Rust");
  // Display their information and roles.
  employee.displayInfo();
  print("________________________________");
  manager.displayInfo();
  manager.displayRole();
  print("________________________________");
  developer.displayInfo();
  developer.displayRole();
  print("________________________________");
  developer2.displayInfo();
  developer.displayRole();
}
