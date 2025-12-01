import 'package:bloc/bloc.dart';
import 'package:learning/models/user_model.dart';
import 'package:learning/services/user_service.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());
  UserModel user = UserModel();
  login(String username, String password) async {
    emit(UserLoading());
    await UserService().loginUser(username, password);
    emit(UserLoaded());
  }

  getUserData() async {
    emit(UserLoading());
    user = await UserService().getUserData();
    emit(UserDataModel(user: user));
  }
}
