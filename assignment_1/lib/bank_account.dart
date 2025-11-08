abstract class BankAccount {
  int _accountNumber;
  String _accountHolderName;
  double _balance;

  BankAccount({
    required int accountNumber,
    required String accountHolderName, 
    required double balance,
    }) : _accountNumber = accountNumber,
    _accountHolderName = accountHolderName,
    _balance = balance;


  bool withdraw(double amount);
  bool deposit(double amount);

  String displayAccountInfo(){
    return "Account Number: $_accountNumber, Name: $_accountHolderName, Balance: $_balance";
  }

  //getters
  int get getAccountNumber{
    return _accountNumber;
  }

  String get getAccountHolderName{
    return _accountHolderName;
  }

  double get getBalance{
    return _balance;
  }

  //setters
  set setAccountNumber(int accountNumber){
    _accountNumber = accountNumber;
  }

  set setAccountHolderName(String accountHolderName){
    _accountHolderName = accountHolderName;
  }

  set setBalance(double balance){
    _balance = balance;
  }
}

