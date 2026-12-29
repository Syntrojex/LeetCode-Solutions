class Solution {
  int calculate(String s) {
    final List<int> stack = [];
    int result = 0;
    int sign = 1;
    int n = s.length;

    for (int i = 0; i < n; i++) {
      int code = s.codeUnitAt(i);

      // Check if character is a digit ('0' is 48, '9' is 57)
      if (code >= 48 && code <= 57) {
        int num = 0;
        while (i < n && s.codeUnitAt(i) >= 48 && s.codeUnitAt(i) <= 57) {
          num = num * 10 + (s.codeUnitAt(i) - 48);
          i++;
        }
        result += sign * num;
        i--; // Step back one index since the outer loop will increment i
      } else if (code == 43) {
        // '+'
        sign = 1;
      } else if (code == 45) {
        // '-'
        sign = -1;
      } else if (code == 40) {
        // '(' -> Save current result and sign before entering parentheses
        stack.add(result);
        stack.add(sign);
        result = 0;
        sign = 1;
      } else if (code == 41) {
        // ')' -> Pop sign first, then previous result
        int prevSign = stack.removeLast();
        int prevResult = stack.removeLast();
        result = prevResult + (prevSign * result);
      }
      // Spaces (' ', code 32) are naturally ignored
    }

    return result;
  }
}
