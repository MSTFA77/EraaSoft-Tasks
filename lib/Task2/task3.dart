import 'dart:io';

void main() {
  print("Enter Your Numbers Split By Spaces");
  List<int> numbers = (stdin.readLineSync() ?? '')
      .trim()
      .split(' ')
      .map((e) => int.tryParse(e) ?? 0)
      .toList();
  int sumOfEven = 0;
  for (int number in numbers) {
    if (number % 2 == 0) {
      sumOfEven++;
    }
  }
  print("Your Number is : $numbers");
  print("The Total is of Even numbers is : $sumOfEven");
}
