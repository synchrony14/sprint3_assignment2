import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sprint3_assignment2/data/model/application_models/application_model.dart';
import 'package:sprint3_assignment2/domain/repository/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(UserInitialState(draftApplication: ApplicationModel.empty())) {
    on<SaveApplicationEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final savedApplication = await userRepository.saveApplication(event.application);
        emit(UserInitialState(draftApplication: savedApplication));
      } catch (e) {
        emit(UserErrorState(message: 'Failed to save application: ${e.toString()}'));
      }
    });

    on<SubmitApplicationEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final submitResponse = await userRepository.submitApplication(event.application);
        emit(UserSuccessState(otc: submitResponse.otc, bpUrl: submitResponse.bpUrl));
      } catch (e) {
        emit(UserErrorState(message: 'Failed to submit application: ${e.toString()}'));
      }
    });
  }
}
