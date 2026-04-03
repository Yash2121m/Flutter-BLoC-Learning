import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:bloc_learning/bloc/bloc.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

FutureOr<void> authLoginInfo(
    LearningAuthEvent event,
    Emitter<LearningState> emit,
    ) async {
  emit(LearningLoadingState());

  try {
    String baseUrl = "https://dummyjson.com";

    final Response response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      body: jsonEncode({
        'username': event.username,
        'password': event.password
      }),
      headers: {
        'Content-Type': 'application/json'
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      String token = data['accessToken'];

      emit(NavigateToProfileActionState(token: token));
    } else {
      emit(LearningErrorState(message: 'Login failed'));
    }
  } catch (e) {
    emit(LearningErrorState(message: e.toString()));
  }
}