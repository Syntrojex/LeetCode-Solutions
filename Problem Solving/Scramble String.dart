class Solution {
  Map<String, bool> memo = {};

  bool isScramble(String s1, String s2) {
    // Base cases
    if (s1 == s2) return true;
    if (s1.length != s2.length) return false;

    String key = "$s1#$s2";
    if (memo.containsKey(key)) {
      return memo[key]!;
    }

    // Pruning: Agar dono strings mein characters ka count match nahi karta to scramble namumkin hai
    if (!_hasSameChars(s1, s2)) {
      memo[key] = false;
      return false;
    }

    int n = s1.length;

    // Har possible index 'i' se string ko 2 hisson mein kaat kar check karein
    for (int i = 1; i < n; i++) {
      // Case 1: Bina swap kiye check karein (left with left, right with right)
      bool noSwap = isScramble(s1.substring(0, i), s2.substring(0, i)) &&
          isScramble(s1.substring(i), s2.substring(i));

      if (noSwap) {
        memo[key] = true;
        return true;
      }

      // Case 2: Swap kar ke check karein (s1 ka left, s2 ke right se; aur s1 ka right, s2 ke left se)
      bool swap = isScramble(s1.substring(0, i), s2.substring(n - i)) &&
          isScramble(s1.substring(i), s2.substring(0, n - i));

      if (swap) {
        memo[key] = true;
        return true;
      }
    }

    memo[key] = false;
    return false;
  }

  // Helper function jo check karta hai ke dono strings mein exact same letters hain ya nahi
  bool _hasSameChars(String a, String b) {
    List<int> count = List.filled(26, 0);
    int base = 'a'.codeUnitAt(0);

    for (int i = 0; i < a.length; i++) {
      count[a.codeUnitAt(i) - base]++;
      count[b.codeUnitAt(i) - base]--;
    }

    for (int c in count) {
      if (c != 0) return false;
    }
    return true;
  }
}
