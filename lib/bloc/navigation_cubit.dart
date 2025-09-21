import 'package:bloc/bloc.dart';

enum AppState {
  splash,
  getStarted,
  dashboard,
}

class NavigationCubit extends Cubit<AppState> {
  NavigationCubit({AppState initialState = AppState.splash})
      : super(initialState);

  void goToGetStarted() => emit(AppState.getStarted);

  void goToDashboard() => emit(AppState.dashboard);
}
