import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:bloc/bloc.dart';
part 'login_states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(IntialLoginState());
  Future<void> signInmethod({
    required String email,
    required String password,
  }) async {
    emit(LoadingLoginState());
    try {
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      emit(SuccessLoginState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(FailureLoginState(errorMessage: 'No user found for that email.'));
      } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
        emit(
          FailureLoginState(
            errorMessage: 'Wrong password provided for that user.',
          ),
        );
      }
    } catch (e) {
      emit(FailureLoginState(errorMessage: 'There has been an error.'));
    }
  }
}
