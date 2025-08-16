import 'package:equatable/equatable.dart';
import 'package:sprint3_assignment2/data/model/application_models/application_model.dart';

abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SaveApplicationEvent extends UserEvent {
  SaveApplicationEvent({required this.application});

  final ApplicationModel application;
  
  @override
  List<Object?> get props => [application];
}

class SubmitApplicationEvent extends UserEvent {
  SubmitApplicationEvent({required this.application});

  final ApplicationModel application;
  
  @override
  List<Object?> get props => [application];
}
