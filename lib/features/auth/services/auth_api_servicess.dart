// ignore_for_file: unused_local_variable

import 'package:authentication_project/core/errors/exception.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthApiServicess {
  Future<bool> signIn({required String email, required String password}) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential') {
        throw UserNotFoundException();
      } else if (e.code == 'wrong-password') {
        throw WrongPasswordException();
      }
    } catch (e) {
      throw Exception(e);
    }
    return true;
  }

  Future<bool> createAccount({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw WeakPasswordException();
      } else if (e.code == 'email-already-in-use') {
        throw EmailAlreadyInUseException();
      }
    } catch (e) {
      throw Exception(e);
    }
    return true;
  }

  Future<bool> getUserInfo() async {
    return FirebaseAuth.instance.currentUser?.uid != null;
  }

  Future<bool> signOut() async {
    await FirebaseAuth.instance.signOut();
    return true;
  }
}
