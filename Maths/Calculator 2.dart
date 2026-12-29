class Solution {
  int calculate(String s) {
    int n = s.length;
    int currentNumber = 0;
    int lastNumber = 0;
    int result = 0;
    int operation = 43; // ASCII for '+'

    for (int i = 0; i < n; i++) {
      int code = s.codeUnitAt(i);

      // Build multi-digit number ('0' = 48, '9' = 57)
      if (code >= 48 && code <= 57) {
        currentNumber = (currentNumber * 10) + (code - 48);
      }

      // If character is an operator (not digit and not space ' ' = 32), or at end of string
      if ((code < 48 || code > 57) && code != 32 || i == n - 1) {
        if (operation == 43) {
          // '+' -> Commit previous lastNumber to result, start new term
          result += lastNumber;
          lastNumber = currentNumber;
        } else if (operation == 45) {
          // '-' -> Commit previous lastNumber to result, negate new term
          result += lastNumber;
          lastNumber = -currentNumber;
        } else if (operation == 42) {
          // '*' -> Evaluate immediately against lastNumber
          lastNumber = lastNumber * currentNumber;
        } else if (operation == 47) {
          // '/' -> Truncating integer division (~/) toward zero
          lastNumber = lastNumber ~/ currentNumber;
        }

        operation = code;
        currentNumber = 0;
      }
    }

    result += lastNumber;
    return result;
  }
}
