import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Phone number state across onboarding
final phoneNumberProvider = StateProvider<String>((ref) => '+251 912 345 678');

/// User role state: 'consumer', 'business', 'creator'
final selectedRoleProvider = StateProvider<String>((ref) => 'consumer');

/// OTP State details
class OtpState {
  final List<String> digits;
  final int resendSeconds;
  final bool isResendReady;
  final bool isError;
  final String? errorMessage;
  final int remainingAttempts;
  final bool isLockedOut;
  final int lockoutSeconds;

  const OtpState({
    required this.digits,
    this.resendSeconds = 47,
    this.isResendReady = false,
    this.isError = false,
    this.errorMessage,
    this.remainingAttempts = 3,
    this.isLockedOut = false,
    this.lockoutSeconds = 58,
  });

  bool get isComplete => digits.every((d) => d.isNotEmpty);

  OtpState copyWith({
    List<String>? digits,
    int? resendSeconds,
    bool? isResendReady,
    bool? isError,
    String? errorMessage,
    int? remainingAttempts,
    bool? isLockedOut,
    int? lockoutSeconds,
  }) {
    return OtpState(
      digits: digits ?? this.digits,
      resendSeconds: resendSeconds ?? this.resendSeconds,
      isResendReady: isResendReady ?? this.isResendReady,
      isError: isError ?? this.isError,
      errorMessage: errorMessage ?? this.errorMessage,
      remainingAttempts: remainingAttempts ?? this.remainingAttempts,
      isLockedOut: isLockedOut ?? this.isLockedOut,
      lockoutSeconds: lockoutSeconds ?? this.lockoutSeconds,
    );
  }
}

class OtpNotifier extends StateNotifier<OtpState> {
  Timer? _resendTimer;
  Timer? _lockoutTimer;

  OtpNotifier()
      : super(const OtpState(digits: ['', '', '', '', '', ''])) {
    _startResendTimer();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    state = state.copyWith(resendSeconds: 47, isResendReady: false);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.resendSeconds <= 1) {
        timer.cancel();
        state = state.copyWith(resendSeconds: 0, isResendReady: true);
      } else {
        state = state.copyWith(resendSeconds: state.resendSeconds - 1);
      }
    });
  }

  void _startLockoutTimer() {
    _lockoutTimer?.cancel();
    state = state.copyWith(lockoutSeconds: 58, isLockedOut: true);
    _lockoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.lockoutSeconds <= 1) {
        timer.cancel();
        state = state.copyWith(
          lockoutSeconds: 0,
          isLockedOut: false,
          remainingAttempts: 3,
          isError: false,
        );
        _startResendTimer();
      } else {
        state = state.copyWith(lockoutSeconds: state.lockoutSeconds - 1);
      }
    });
  }

  void setDigit(int index, String digit) {
    if (state.isLockedOut) return;
    final newDigits = List<String>.from(state.digits);
    newDigits[index] = digit;
    state = state.copyWith(
      digits: newDigits,
      isError: false,
      errorMessage: null,
    );
  }

  void clearDigit(int index) {
    if (state.isLockedOut) return;
    final newDigits = List<String>.from(state.digits);
    newDigits[index] = '';
    state = state.copyWith(
      digits: newDigits,
      isError: false,
      errorMessage: null,
    );
  }

  void resendCode() {
    if (state.isLockedOut) return;
    state = state.copyWith(
      digits: ['', '', '', '', '', ''],
      isError: false,
      errorMessage: null,
    );
    _startResendTimer();
  }

  bool verifyCode() {
    if (state.isLockedOut) return false;
    final enteredCode = state.digits.join();
    
    // For demo/testing: "123456" or any complete code except "000000" succeeds
    if (enteredCode == '000000' || enteredCode.length < 6) {
      final newAttempts = state.remainingAttempts - 1;
      if (newAttempts <= 0) {
        _startLockoutTimer();
        return false;
      } else {
        state = state.copyWith(
          isError: true,
          errorMessage: 'Incorrect code. $newAttempts attempts left.',
          remainingAttempts: newAttempts,
        );
        return false;
      }
    }

    state = state.copyWith(isError: false, errorMessage: null);
    return true;
  }

  void reset() {
    _resendTimer?.cancel();
    _lockoutTimer?.cancel();
    state = const OtpState(digits: ['', '', '', '', '', '']);
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _lockoutTimer?.cancel();
    super.dispose();
  }
}

final otpProvider = StateNotifierProvider<OtpNotifier, OtpState>((ref) {
  return OtpNotifier();
});
