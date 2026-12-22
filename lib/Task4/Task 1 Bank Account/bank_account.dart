import 'dart:io';

enum Role { admin, accountHolder }

class BankAccount {
  String? _accountHolder;
  String? _accountNumber;
  double? _balance;

// Create a constructor to initialize all attributes.
  BankAccount(String accountHolder, String accountNumber, Role role) {
    if (role == Role.admin) {
      _accountHolder = accountHolder;
      _accountNumber = accountNumber;
    } else {
      print("You don't have Primission to acsses this Data !");
    }
  }

// Create a getter for each attribute.
  String? get accountNumber => _accountNumber;
  double? get balance => _balance;


// Create a setter for account_holder.
  set accountHolder(String? value) {
    _accountHolder = value;
  }

  void getAccountData(Role role) {
    if (role == Role.accountHolder) {
      print(
        "Hello ${_accountHolder ?? "Unkown"} \nAccount Number ${_accountNumber ?? "Unkown"} \n Your Balance is ${_balance ?? 0}",
      );
    } else {
      print("You don't have Primission to acsses this Data !");
    }
  }

// Create a method called withdraw() to withdraw money.
  void withdraw() {
    stdout.write("Enter amount to withdraw: ");
    double amount = double.tryParse(stdin.readLineSync() ?? "") ?? 0;
// Do not allow withdrawals that exceed the current balance or deposit/withdrawal amounts that are zero or negative.
    if (amount <= 0) {
      print("Invalid amount !!");
    } else if (amount > (_balance ?? 0)) {
      print("Insufficient balance !!");
    } else {
      _balance = (_balance ?? 0) - amount;
      print("Withdrawal successful. Current balance: $_balance");
    }
  }

// Create a method called deposit() to add money to the balance.
  void deposit() {
    stdout.write("Enter amount to deposit: ");
    double amount = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

    if (amount <= 0) {
      print("Invalid amount !!");
    } else {
      _balance = (_balance ?? 0) + amount;
      print("Deposit successful. Current balance: $_balance");
    }
  }

  void set(Role role) {
    if (role == Role.accountHolder) {
      if (_accountHolder == "" || _accountNumber == "") {
        print("There is missing informations !!");
        exit(0);
      } else {
        stdout.write("Withedraw (1) or Deposite (2) or Exit (3) :");
        int task = int.tryParse(stdin.readLineSync()!) ?? 0;
        switch (task) {
          case 1:
            withdraw();
          case 2:
            deposit();
          case 3:
            exit(0);
          default:
            print("Invalid Request !!");
        }
      }
    }
  }
}