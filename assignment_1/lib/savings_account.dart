import 'package:assignment_1/bank_account.dart';
import 'package:assignment_1/interest_bearing.dart';

class SavingsAccount extends BankAccount implements InterestBearing{

  int withdrawalLimit = 0;
  SavingsAccount({required super.accountNumber, required super.accountHolderName, required super.balance});

  @override
  bool deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is $getBalance");
    return true;
  }

  @override
  bool withdraw(double amount){
    double newBalance = getBalance - amount;
    if(withdrawalLimit >= 3){
      print("Withdrawal limit reached. You can make only 3 withdrawals per month");
      return false;
    }
    if(newBalance >= 500){
      setBalance = newBalance;
      withdrawalLimit++;
      print("Transaction successful. You have \$$getBalance left in your account");
      return true;
    }else{
      print("Transaction failed. Minimum balance of \$500 must be maintained.");
      return false;
    }
  }
  
  @override
  double calculateInterest() {
    return getBalance * 0.02;
  }

  @override
  void applyInterest(){
    setBalance = getBalance + calculateInterest();
  }
}