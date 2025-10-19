import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(IntialRegisterState());

  Future<void> registerWithProfile({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(LoadingRegisterState());
    try {
      // ✅ 1. إنشاء المستخدم في Firebase Auth
      print('📦 Storage bucket: ${FirebaseStorage.instance.bucket}');

      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);         

      final uid = userCredential.user!.uid;
      print('Uploading image for UID: $uid');

   
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
       'uid': uid,
        'name': name,
        'email': email,
        'createdAt': Timestamp.now(),
      });
      emit(SuccessRegisterState());
    } on FirebaseAuthException catch (e) {
      emit(FailureRegisterState(errorMessage: e.message ?? 'Auth error'));
    } on FirebaseException catch (e) {
      emit(FailureRegisterState(errorMessage: e.message ?? 'Firebase error'));
    } catch (e) {
      emit(FailureRegisterState(errorMessage: e.toString()));
    }
  }
}
