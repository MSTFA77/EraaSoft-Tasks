import 'dart:io';

class AboutMe {
  String? _name;
  String? _country;
  int? _age;
  bool? _isStudent;
    void setInformation() {
    stdout.write('Enter your name: ');
   String nameInput = (stdin.readLineSync() ?? '').trim();
    _name = RegExp(r'^[a-zA-Z]+$').hasMatch(nameInput) ? nameInput : null;

    stdout.write('Enter your Age: ');
    _age = int.tryParse(stdin.readLineSync() ?? '');

    stdout.write('Are You Student (y/n) : ');
    String input = (stdin.readLineSync() ?? '').trim().toLowerCase();
    _isStudent = (input == 'y' || input == 'yes' || input == 'true')
        ? true
        : (input == 'n' || input == 'no' || input == 'false')
        ? false
        : null;

    stdout.write('Enter Your Country : ');
    String countryInput = (stdin.readLineSync() ?? '').trim();
    _country =  RegExp(r'^[a-zA-Z]+$').hasMatch(nameInput) ?  countryInput : null ;
  }

  String? get name => _name;
  int? get age => _age;
  String? get country => _country;
  bool? get isStudent => _isStudent;
  void printInfo() {
    print('\n--- About Me ---');
    print('Name: ${name ?? "Not provided"}');
    print('Age: ${age ?? "Not provided"}');
    print('Country: ${country ?? "Not provided"}');
    print('Is Student: ${isStudent ?? "Not provided"}');
  }
}
void main(){
       AboutMe person = AboutMe();
        person.setInformation();
        person.printInfo();

}