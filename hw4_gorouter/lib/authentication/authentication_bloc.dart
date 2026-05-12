import 'package:flutter_bloc/flutter_bloc.dart';

import 'authentication_event.dart';
import 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc() : super(AuthenticationLoggedOut()) {
    on<AuthenticationLoginEvent>(
      (event, emit) => emit(AuthenticationLoggedIn()),
    );
    on<AuthenticationLogoutEvent>(
      (event, emit) => emit(AuthenticationLoggedOut()),
    );
  }
}
