class SignUpWithEmailAndPasswordFailure implements Exception {
  /// {@macro sign_up_with_email_and_password_failure}
  const SignUpWithEmailAndPasswordFailure([
    this.message = '',
  ]);

  factory SignUpWithEmailAndPasswordFailure.fromCode(String code) {
    switch (code) {
      case 'invalid-email':
        return const SignUpWithEmailAndPasswordFailure(
          'البريد الإلكتروني غير صالح أو تمت كتابته بشكل خاطئ',
        );
      case 'user-disabled':
        return const SignUpWithEmailAndPasswordFailure(
          'تم تعطيل هذا المستخدم. الرجاء التواصل مع الدعم',
        );
      case 'email-already-in-use':
        return const SignUpWithEmailAndPasswordFailure(
          'البريد الإلكتروني مستخدم مسبقاً',
        );
      case 'operation-not-allowed':
        return const SignUpWithEmailAndPasswordFailure(
          'هذه العملية غير مسموحة. الرجاء التواصل مع الدعم',
        );
      case 'weak-password':
        return const SignUpWithEmailAndPasswordFailure(
          'كلمة المرور ضعيفة. الرجاء اختيار كلمة مرور أقوى',
        );
      default:
        return const SignUpWithEmailAndPasswordFailure();
    }
  }

  /// The associated error message.
  final String message;
}
