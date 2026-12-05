import 'bank_account.dart';

class Transactions extends BankAccount {
  String id;
  double amount;
  String type;
  DateTime date;
  String description;

  Transactions(
    String accountNumber,
    String accountHolder,
    double balance, {
    required this.id,
    required this.amount,
    required this.type,
    required this.date,
    required this.description,
  }) : super(accountNumber, accountHolder, balance);

  // Method
  void displayTransaction() {
    print("Transaction ID: $id");
    print("type: $type");
    print("Amount: \$${amount.toStringAsFixed(2)}");
    print("Date: $date");
    print("Description: $description");
  }
}
