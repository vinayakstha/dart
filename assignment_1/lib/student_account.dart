import 'package:assignment_1/bank_account.dart';

class StudentAccount extends BankAccount{

  StudentAccount({required super.accountNumber, required super.accountHolderName, required super.balance});

  @override
  bool deposit(double amount) {
    double newBalance = getBalance + amount;
    if(newBalance > 5000){
      print("Transaction failed. Maximum balance limit of \$5,000 reached.");
      return false;
    }else{
      setBalance = newBalance;
      print("Deposit successful.");
      return true;
    }
  }

  @override
  bool withdraw(double amount) {
    double newbalance = getBalance - amount;
    if(newbalance >= 0){
      print("Transaction successful.");
      return true;
    }
    return false;
  }
}