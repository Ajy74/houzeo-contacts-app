class Validators {
  static String? required(String? v) {
    if (v == null || v.trim().isEmpty) {
      return "This field is required";
    }
    return null;
  }

  static String? phone(String? v) {
    if (v == null || v.isEmpty) return "Enter phone";
    if (v.length < 8) return "Invalid phone";
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.isEmpty) return null;

    final regex =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');

    if (!regex.hasMatch(v)) {
      return "Invalid email";
    }
    return null;
  }
}
