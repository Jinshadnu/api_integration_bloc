import 'package:api_integration_bloc/model/user.dart';
import 'package:api_integration_bloc/repository/user_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc(this.userRepository) : super(UserInitial()) {
    on<LoadUsersEvent>((event, emit) async{
      emit(UserLoading());
      try{
       final users = await userRepository.fetchUsers();
       emit(UserLoaded(users: users));
      } catch (e) {
        emit(ErrorState(message: e.toString()));
      }
    });
  }
}
