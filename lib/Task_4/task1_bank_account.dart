import 'dart:io';

class BankAccount {
  // Create these private attributes:
  String? _accountHolder;
  String? _accountNumber;
  double? _balance;

  // Create a constructor to initialize all attributes.
  BankAccount(String accountHolder, String accountNumber, double balance) {
    _accountHolder = accountHolder;
    _accountNumber = accountNumber;
    _balance = balance;
  }

  // Create a getter for each attribute.
  String? get accountNumber => _accountNumber;
  String? get accountHolder => _accountHolder;
  double? get balance => _balance;

  // Create a setter for account_holder.
  set accountHolder(String? value) {
    _accountHolder = value;
  }

  void getAccountData() {
    print(
      "Hello ${_accountHolder ?? "Unkown"} \nAccount Number ${_accountNumber ?? "Unkown"} \n Your Balance is ${_balance ?? 0}",
    );
  }

  // Create a method called withdraw() to withdraw money.
  void withdraw(double amount) {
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
  void deposit(double amount) {
        // Do not allow withdrawals that exceed the current balance or deposit/withdrawal amounts that are zero or negative.
    if (amount <= 0) {
      print("Invalid amount !!");
    } else {
      _balance = (_balance ?? 0) + amount;
      print("Deposit successful. Current balance: $_balance");
    }
  }


}

  void main() {
    stdout.write("Enter The Account Holder Name : ");
    String accountName = stdin.readLineSync() ?? "";
    stdout.write("Enter The Account Holder Number : ");
    String accountHolder = stdin.readLineSync() ?? "";
    stdout.write("Enter The balance : ");
    double balance = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
    BankAccount eraaSoftBank = BankAccount(accountName, accountHolder, balance);
    eraaSoftBank.getAccountData();
    while (true) {
      if (accountHolder == "" || accountName == "") {
        print("There is missing informations !!");
        exit(0);
      } else {
        stdout.write("Withedraw (1) or Deposite (2) or Exit (3) :");
        int task = int.tryParse(stdin.readLineSync()!) ?? 0;
        switch (task) {
          case 1:
            stdout.write("Enter amount to withdraw: ");
            double amount = double.tryParse(stdin.readLineSync() ?? "") ?? 0;
            eraaSoftBank.withdraw(amount);
          case 2:
            stdout.write("Enter amount to deposite: ");
            double amount = double.tryParse(stdin.readLineSync() ?? "") ?? 0;
            eraaSoftBank.deposit(amount);
          case 3:
            exit(0);
          default:
            print("Invalid Request !!");
        }
      }
    }
  }

