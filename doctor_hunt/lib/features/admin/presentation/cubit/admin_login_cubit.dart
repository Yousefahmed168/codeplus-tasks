import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/routes/session_controller.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import 'admin_login_state.dart';

class AdminLoginCubit extends Cubit<AdminLoginState> {
  final AuthRepository _authRepository = sl<AuthRepository>();

  AdminLoginCubit() : super(AdminLoginInitial());

  Future<void> login(String email, String password) async {
    emit(AdminLoginLoading());
    try {
      await _authRepository.loginAdmin(email: email, password: password);
      await sl<SessionController>().applyRole(UserRole.admin);
      emit(AdminLoginSuccess());
    } catch (e) {
      debugPrint('AdminLoginCubit: login failed: $e');
      emit(AdminLoginError(_authRepository.messageForError(e)));
    }
  }
}
