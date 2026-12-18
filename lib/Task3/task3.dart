import 'dart:io';
import 'dart:math';

void main() {
  print('Enter Size Of List ?');
  int count = int.tryParse(stdin.readLineSync() ?? '') ?? 5;
  List<int> numbers = readNumbers(count);
  print("Sum : ${calculateSum(numbers)}");
  print("Average : ${calculateAverage(numbers)}");
  print("Largest Number : ${findLargest(numbers)}");
  print("Even Numbers : ${countEvens(numbers)}");
  print("Numbers greater than 20 : ${filterGreaterThan20(numbers)}");
}

List<int> readNumbers(int count) {
  List<int> nums = [];
  for (int i = 0; i < count; i++) {
    int? validInput;
    while (validInput == null) {
      stdout.write("Enter Number of element ${i + 1}: ");
      validInput = int.tryParse(stdin.readLineSync() ?? '');
      if (validInput == null) {
        print("Invalid input! Please enter numbers only.");
      }
    }
    nums.add(validInput);
  }
  return nums;
}

int calculateSum(List<int> nums) {
  return nums.fold(0, (sum, n) => sum + n);
}

double calculateAverage(List<int> nums) {
  if (nums.isEmpty) return 0.0;
  return calculateSum(nums) / nums.length;
}

int findLargest(List<int> nums) {
  if (nums.isEmpty) return 0;
  return nums.reduce(max);
}

int countEvens(List<int> nums) {
  return nums.where((n) => n % 2 == 0).length;
}

List<int> filterGreaterThan20(List<int> nums) {
  return nums.where((n) => n > 20).toList();
}
