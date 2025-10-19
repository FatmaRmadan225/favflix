abstract class RegisterState {}

class IntialRegisterState extends RegisterState {}

class LoadingRegisterState extends RegisterState {}

class SuccessRegisterState extends RegisterState {}

class FailureRegisterState extends RegisterState {
  final String errorMessage;
  FailureRegisterState({required this.errorMessage});
}
