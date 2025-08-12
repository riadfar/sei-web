import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../data/models/admin.dart';
import '../../../data/repo/admin_repo.dart';

part 'admin_state.dart';

class AdminCubit extends Cubit<AdminState> {
  final AdminRepo adminRepo;

  AdminCubit({required this.adminRepo}) : super(AdminState.initial());

  Future<void> adminLogin({
    required String email,
    required String password,
  }) async {
    try {
      state.copyWith(status: AdminStatus.loading);
      var response = await adminRepo.adminLogin(
        email: email,
        password: password,
      );
      var responseData = jsonDecode(response);
      state.copyWith(
        status: AdminStatus.loaded,
        admin: Admin(
          id: responseData["user"]["id"],
          email: responseData["user"]["email"],
        ),
      );
    } catch (e) {
      state.copyWith(status: AdminStatus.error, error: "error in login");
    }
  }
}
