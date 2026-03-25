class AppValidation {
  static String? NotEmpty(String? value){
    if(value == null || value.trim().isEmpty){
      return "please fill this filed";
    }
  }
}