part of 'bloc.dart';

sealed class LearningEvent {}

class LearningInitialEvent extends LearningEvent {}

class LearningAuthEvent extends LearningEvent {
  final String username;
  final String password;

  LearningAuthEvent({required this.username, required this.password});
}

class LearningProfileEvent extends LearningEvent{
  final String token;

  LearningProfileEvent({required this.token});
}
