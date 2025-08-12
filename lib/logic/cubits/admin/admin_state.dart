part of 'admin_cubit.dart';

enum AdminStatus { initial, loading, loaded, error }

class AdminState extends Equatable {
  final AdminStatus status;
  final Admin admin;
  final String error;

  const AdminState({
    required this.status,
    required this.admin,
    required this.error,
  });

  factory AdminState.initial() => AdminState(
    status: AdminStatus.initial,
    admin: Admin.initial(),
    error: '',
  );

  AdminState copyWith({AdminStatus? status, Admin? admin, String? error}) {
    return AdminState(
      status: status ?? this.status,
      admin: admin ?? this.admin,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [status, admin, error];
}
