class Validators {
  Validators._();

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Please Enter A Name";
    }

    if (value.trim().length < 3) {
      return "Name must be at least 3 characters";
    }

    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return "Please Enter Phone Number";
    }

    if (value.length != 11) {
      return "Enter A Valid Number";
    }

    return null;
  }
}