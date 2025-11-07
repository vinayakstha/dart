import 'package:assignment_1/bank_account.dart';

class SavingsAccount extends BankAccount implements InterestBearing{

  int withdrawalLimit = 0;
  SavingsAccount(super._accountNumber, super._accountHolderName, super._balance);

  @override
  void deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is $getBalance");
  }

  @override
  void withdraw(double amount){
    setBalance = getBalance - amount;
    if(withdrawalLimit == 3){
      print("Withdrawal limit reached. You can make only 3 withdrawals per month");
      return;
    }
    if(getBalance - amount >= 500){
      print("Transaction successful. You have \$$getBalance left in your account");
      withdrawalLimit++;
    }else{
      print("Transaction failed. Minimum balance of \$500 must be maintained.");
      withdrawalLimit++;
    }
  }
  
  @override
  double calculateInterest() {
    return getBalance * 0.02;
  }
}