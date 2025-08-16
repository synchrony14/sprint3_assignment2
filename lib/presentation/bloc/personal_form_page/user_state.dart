import 'package:equatable/equatable.dart';
import 'package:sprint3_assignment2/data/model/application_models/application_model.dart';

abstract class UserState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserInitialState extends UserState {
  UserInitialState({required this.draftApplication});

  final ApplicationModel draftApplication;
  
  @override
  List<Object?> get props => [draftApplication];
}

class UserLoadingState extends UserState {}

class UserSuccessState extends UserState {
  UserSuccessState({required this.otc, required this.bpUrl});

  final String otc;
  final String bpUrl;
  
  @override
  List<Object?> get props => [otc, bpUrl];
}

class UserErrorState extends UserState {
  UserErrorState({required this.message});

  final String message;
  
  @override
  List<Object?> get props => [message];
}
