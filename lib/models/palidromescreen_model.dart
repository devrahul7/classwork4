class PalidromescreenModel {
  bool isPalindrome(int number) {
    String value = number.toString();

    String reversed = value.split('').reversed.join('');

    return value == reversed;
  }
}