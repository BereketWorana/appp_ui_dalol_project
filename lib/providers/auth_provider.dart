import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Authentication state for the guest-first flow.
enum UserState {
  /// Browsing without an account — the default on first launch.
  guest,

  /// Actively going through phone → OTP → role → profile setup.
  signingIn,

  /// Completed sign-in; full account access enabled.
  authenticated,
}

/// Current auth state. Starts as [UserState.guest].
final userStateProvider = StateProvider<UserState>(
  (ref) => UserState.guest,
);

/// Route to navigate to after sign-in completes.
/// Set this before pushing the sign-in flow; cleared after use.
/// Falls back to `/discover` when null.
final redirectAfterAuthProvider = StateProvider<String?>(
  (ref) => null,
);
