
import 'package:bloc/bloc.dart';

import '../repo/post_login_info.dart';

part 'event.dart';
part 'state.dart';

class LearningBloc extends Bloc<LearningEvent, LearningState>{
    LearningBloc() :super(LearningInitial()){
      on<LearningAuthEvent>(authLoginInfo);
  }
}