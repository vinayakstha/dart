abstract class BankAccount {
  int _accountNumber;
  String _accountHolderName;
  double _balance;

  BankAccount(
    this._accountNumber,
    this._accountHolderName, 
    this._balance);

  void withdraw(double amount);
  void deposit(double amount);

  String displayAccountInfo(){
    return "Account Info";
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

abstract class InterestBearing {
  double calculateInterest();
}