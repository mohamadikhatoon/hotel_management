import 'package:flutter/material.dart';
import '../models/customer_model.dart';

class CustomerProvider with ChangeNotifier {
  final List<CustomerModel> _customers = [
    CustomerModel(id: 'c1', name: 'John Doe', phone: '9876543210', email: 'johndoe@gmail.com', address: '123, Green Street, Delhi'),
    CustomerModel(id: 'c2', name: 'Michael Smith', phone: '9812345678', email: 'michael@gmail.com', address: '456, Park Avenue, Mumbai'),
  ];

  List<CustomerModel> get customers => _customers;

  void addCustomer(CustomerModel customer) {
    _customers.add(customer);
    notifyListeners();
  }
}