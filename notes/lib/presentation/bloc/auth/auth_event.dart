import 'package:notes/domain/entities/user.dart';

abstract class AuthEvent {}

class AuthCheckRequested extends AuthEvent {}

class AuthLoggedIn extends AuthEvent {
  final User user;
  AuthLoggedIn(this.user);
}

class AuthLoggedOut extends AuthEvent {}
