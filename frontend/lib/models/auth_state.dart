class AuthState {
  final bool isLoggedIn;
  final String? username;
  final String? token;
  final bool isLoading;
  final String? error;
  AuthState({
    required this.isLoggedIn,
    this.username,
    this.token,
    this.isLoading = false,
    this.error,
  });
}

