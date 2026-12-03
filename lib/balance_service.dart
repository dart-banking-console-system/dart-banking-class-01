import 'bank_account.dart';

void checkBalance(BankAccount account, double balance) {
  print('\n== Account Information');
  print('Account Number: ${account.accountNumber}');
  print('Account Holder: ${account.accountHolder}');
  print('Current Balance: \$${account.balance.toStringAsFixed(2)}');
}