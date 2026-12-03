import 'bank_account.dart';

void deposit(BankAccount account, double amount) {
  if (amount <= 0) {
    throw ArgumentError('Deposit amount must be positive');
  }
  account.balance += amount;
}