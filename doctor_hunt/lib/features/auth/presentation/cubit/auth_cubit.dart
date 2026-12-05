import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/routes/session_controller.dart';
import '../../../../i18n/strings.g.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  final _authRepository = sl<AuthRepository>();

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoadingState());
    try {
      await _authRepository.login(email: email, password: password);
      final uid = _authRepository.currentUserId;
      if (uid != null) {
        final role = await _authRepository.getUserRole(uid);
        if (role == null) {
          await _authRepository.logout();
          emit(AuthErrorState(t.auth.errors.noAccountFound));
          return;
        }
        if (role == UserRole.admin) {
          await _authRepository.logout();
          emit(AuthErrorState(t.auth.errors.useAdminLogin));
          return;
        }
        await sl<SessionController>().applyRole(role);
        emit(AuthLoginSuccessState(role.name));
      } else {
        emit(AuthErrorState(t.auth.errors.userNotFound));
      }
    } catch (e) {
      debugPrint('AuthCubit: auth action failed: $e');
      emit(AuthErrorState(_authRepository.messageForError(e)));
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    emit(AuthLoadingState());
    try {
      await _authRepository.sendPasswordResetEmail(email);
      emit(AuthPasswordResetSuccessState(t.auth.resetEmailSent));
    } catch (e) {
      debugPrint('AuthCubit: auth action failed: $e');
      emit(AuthErrorState(_authRepository.messageForError(e)));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(AuthLoadingState());
    try {
      final role = await _authRepository.signInWithGoogle();
      if (role == null) {
        // User cancelled — silently return to initial state
        emit(AuthInitialState());
        return;
      }
      if (role == UserRole.admin) {
        await _authRepository.logout();
        emit(AuthErrorState(t.auth.errors.useAdminLogin));
        return;
      }
      await sl<SessionController>().applyRole(role);
      emit(AuthLoginSuccessState(role.name));
    } catch (e) {
      debugPrint('AuthCubit: auth action failed: $e');
      emit(AuthErrorState(_authRepository.messageForError(e)));
    }
  }

  Future<void> registerPatient({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    emit(AuthLoadingState());
    try {
      await _authRepository.registerPatient(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      emit(AuthSuccessState(message: t.auth.registrationSuccessful));
    } catch (e) {
      debugPrint('AuthCubit: auth action failed: $e');
      emit(AuthErrorState(_authRepository.messageForError(e)));
    }
  }
}
