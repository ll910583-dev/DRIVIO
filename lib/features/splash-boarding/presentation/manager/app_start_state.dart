import 'package:drivio/features/splash-boarding/presentation/manager/app_start_status.dart';

class AppStartState {
  const AppStartState({required this.status, this.errorMessage});

  final AppStartStatus status;
  final String? errorMessage;

  const AppStartState.initial() : this(status: AppStartStatus.initial);

  AppStartState copyWith({AppStartStatus? status, String? errorMessage}) {
    return AppStartState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
