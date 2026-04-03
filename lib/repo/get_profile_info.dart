import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:bloc_learning/bloc/bloc.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import '../models/user_profile_model.dart';
FutureOr<void> userProfileInfo(
    LearningProfileEvent event,
    Emitter<LearningState> emit,
    ) async {

  emit(LearningLoadingState());

  try {
    String baseUrl = "https://dummyjson.com";

    final Response response = await http.get(
      Uri.parse("$baseUrl/auth/me"),
      headers: {
        'Authorization': 'Bearer ${event.token}',
      },
    );

    print("========== response===========\n ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final user = UserModel.fromJson(data);
      emit(ProfileDataState(user: user));

    } else {
      emit(LearningErrorState(message: 'Failed to fetch profile'));
    }

  } catch (e) {
    emit(LearningErrorState(message: e.toString()));
  }
}