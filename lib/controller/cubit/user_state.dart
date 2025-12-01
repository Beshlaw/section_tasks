part of 'user_cubit.dart';

@immutable
sealed class UserState {}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserDataModel extends UserState {
  final UserModel user;

  UserDataModel({required this.user});
}

final class UserLoaded extends UserState {}
