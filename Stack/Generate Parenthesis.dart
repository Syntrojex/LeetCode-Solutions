List<String> generateParenthesis(int n) {
  List<String> result = [];

  void backtrack(String current, int openCount, int closeCount) {
    // Jab string ki length 2 * n ho jaye to valid pair mil gaya
    if (current.length == n * 2) {
      result.add(current);
      return;
    }

    // Jab tak open brackets n se kam hain, '(' add kar sakte hain
    if (openCount < n) {
      backtrack("$current(", openCount + 1, closeCount);
    }

    // Jab tak close brackets open brackets se kam hain, ')' add kar sakte hain
    if (closeCount < openCount) {
      backtrack("$current)", openCount, closeCount + 1);
    }
  }

  backtrack("", 0, 0);
  return result;
}

void main() {
  print(generateParenthesis(3)); // Output: [((())), (()()), (())(), ()(()), ()()()]
  print(generateParenthesis(1)); // Output: [()]
}
