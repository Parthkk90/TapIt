import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/models/user_model.dart';
import '../../data/auth_repository.dart';

// Auth Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return getIt<AuthRepository>();
});

// Auth State Stream Provider
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

// Current User Provider
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).value;
});

// Login State Provider
class LoginState {
  final bool isLoading;
  final String? error;
  
  LoginState({this.isLoading = false, this.error});
  
  LoginState copyWith({bool? isLoading, String? error}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class LoginNotifier extends StateNotifier<LoginState> {
  final AuthRepository _authRepository;
  
  LoginNotifier(this._authRepository) : super(LoginState());
  
  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await _authRepository.signIn(email: email, password: password);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref) {
  return LoginNotifier(ref.watch(authRepositoryProvider));
});

// Signup State Provider
class SignupState {
  final bool isLoading;
  final String? error;
  
  SignupState({this.isLoading = false, this.error});
  
  SignupState copyWith({bool? isLoading, String? error}) {
    return SignupState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class SignupNotifier extends StateNotifier<SignupState> {
  final AuthRepository _authRepository;
  
  SignupNotifier(this._authRepository) : super(SignupState());
  
  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await _authRepository.signUp(
        email: email,
        password: password,
        displayName: displayName,
      );
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final signupProvider = StateNotifierProvider<SignupNotifier, SignupState>((ref) {
  return SignupNotifier(ref.watch(authRepositoryProvider));
});

// Logout Action
final logoutProvider = Provider<Future<void> Function()>((ref) {
  return () async {
    final authRepo = ref.read(authRepositoryProvider);
    await authRepo.signOut();
  };
});
