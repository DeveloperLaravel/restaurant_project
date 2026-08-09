class Validators {
  const Validators._();

  static String? requiredText(
    String? value, {
    String message = 'هذا الحقل مطلوب',
  }) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? nonNegativeMoney(
    String? value, {
    String message = 'أدخل قيمة صحيحة',
  }) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }

    final parsed = double.tryParse(
      value.trim().replaceAll(',', '.'),
    );

    if (parsed == null || parsed < 0) {
      return message;
    }

    return null;
  }
}
