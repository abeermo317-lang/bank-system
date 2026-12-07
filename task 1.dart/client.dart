import 'bank_account.dart';

class Client {
  String _name;
  String _address;
  String _phoneNumber;
  BankAccount? _account;

  Client(
    this._name,
    this._address,
    this._phoneNumber, {
    BankAccount? account,
  }) : _account = account;

  String get name => _name;
  set name(String value) => _name = value;

  String get address => _address;
  set address(String value) => _address = value;

  String get phoneNumber => _phoneNumber;
  set phoneNumber(String value) => _phoneNumber = value;

  BankAccount? get account => _account;
  set account(BankAccount? value) => _account = value;

  void displayClientInfo() {
    print('العميل: $_name | العنوان: $_address | الهاتف: $_phoneNumber');
  }
}