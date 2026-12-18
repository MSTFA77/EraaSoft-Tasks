import 'dart:io';

void main() {
  List<int> numbers = List.filled(10, 0, growable: false);
  List<int> oddNumbers = [] ;
  List<int> evenNumbers = [];
  int sum = 0;
  int largest = 0;
  int smallest = 0;
  int overFiftyCount = 0;
  for (int i = 0; i < numbers.length; i++) {
   int? validInput;

  while (validInput == null) {
    stdout.write("Enter Number of element ${i + 1}: ");
    validInput = int.tryParse(stdin.readLineSync() ?? '');
 
    if (validInput == null) {
      print("Invalid input! Please enter numbers only.");
    }
  }

    sum += numbers[i];
    if (i == 0) {
      largest = numbers[i];
      smallest = numbers[i];
    }
    (numbers[i] > 50) ? overFiftyCount++ : overFiftyCount;
    (numbers[i] % 2 == 0)
        ? evenNumbers.add(numbers[i])
        : oddNumbers.add(numbers[i]);
    largest = (numbers[i] > largest) ? numbers[i] : largest;
    smallest = (numbers[i] < smallest) ? numbers[i] : smallest;
  }
  print('Even Numbers is = $evenNumbers');
  print('Odd Numbers is = $oddNumbers');
  print('largest Number is = $largest');
  print('Smallest Number is = $smallest');
  print('Summation of Numbers is = $sum');
  print('Average is = ${sum / numbers.length}');
  print('Number Greater than 50 = $overFiftyCount');
}
