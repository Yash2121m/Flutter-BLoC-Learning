part of 'bloc.dart';

abstract class LearningState {}

class LearningInitial extends LearningState {}

class LearningLoadingState extends LearningState {}

class LoginSuccessState extends LearningState {
  final String token;
  LoginSuccessState({required this.token});
}

class LearningErrorState extends LearningState {
  final String message;
  LearningErrorState({required this.message});
}

abstract class LearningActionState extends LearningState {}

class NavigateToProfileActionState extends LearningActionState {
  final String token;
  NavigateToProfileActionState({required this.token});
}

class ProfileDataState extends LearningState {
  final UserModel user;

  ProfileDataState({required this.user});
}