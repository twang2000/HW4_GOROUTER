sealed class AuthenticationEvent {}

final class AuthenticationLoginEvent extends AuthenticationEvent {}

final class AuthenticationLogoutEvent extends AuthenticationEvent {}
