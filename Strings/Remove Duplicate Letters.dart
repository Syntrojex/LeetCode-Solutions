class Solution {
  String removeDuplicateLetters(String s) {
    // Har character ka last index store karein
    Map<String, int> lastIndex = {};
    for (int i = 0; i < s.length; i++) {
      lastIndex[s[i]] = i;
    }

    List<String> stack = [];
    Set<String> seen = {};

    for (int i = 0; i < s.length; i++) {
      String ch = s[i];

      // Agar character pehle se stack mein mojood hai to skip karein
      if (seen.contains(ch)) continue;

      // Jab tak stack ka top character current character se bara ho
      // AUR wo aage string mein dobara aane wala ho, usay pop kar dein
      while (stack.isNotEmpty &&
          ch.compareTo(stack.last) < 0 &&
          lastIndex[stack.last]! > i) {
        seen.remove(stack.removeLast());
      }

      stack.add(ch);
      seen.add(ch);
    }

    return stack.join('');
  }
}
