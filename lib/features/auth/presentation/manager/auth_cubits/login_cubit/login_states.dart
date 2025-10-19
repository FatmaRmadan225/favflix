part of'login_cubit.dart';
@immutable

abstract class LoginStates {}
class IntialLoginState extends  LoginStates{}
class LoadingLoginState extends  LoginStates{}
class SuccessLoginState extends  LoginStates{}
class FailureLoginState extends  LoginStates{
 String errorMessage;
  FailureLoginState({required this.errorMessage});
}