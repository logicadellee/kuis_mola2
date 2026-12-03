
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

enum UserState {
  loading,
  loaded,
  error,
}

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();

  List<UserModel> _users = [];
  UserState _state = UserState.loading;
  String _errorMessage = '';

  List<UserModel> get users => _users;
  UserState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _userService.fetchUsers();
      _state = UserState.loaded;
    } catch (e) {
      _state = UserState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }
}
