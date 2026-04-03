
import 'package:bloc/bloc.dart';

import '../models/user_profile_model.dart';
import '../repo/get_profile_info.dart';
import '../repo/post_login_info.dart';

part 'event.dart';
part 'state.dart';

class LearningBloc extends Bloc<LearningEvent, LearningState>{
    LearningBloc() :super(LearningInitial()){
      on<LearningAuthEvent>(authLoginInfo);
      on<LearningProfileEvent>(userProfileInfo);
  }
}