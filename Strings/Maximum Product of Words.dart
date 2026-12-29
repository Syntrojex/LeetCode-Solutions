import 'dart:math';

class Solution {
  int maxProduct(List<String> words) {
    int n = words.length;
    List<int> masks = List.filled(n, 0);
    int base = 'a'.codeUnitAt(0);

    // 1. Har word ko ek 26-bit integer (bitmask) mein convert karein
    for (int i = 0; i < n; i++) {
      int mask = 0;
      for (int j = 0; j < words[i].length; j++) {
        int bit = words[i].codeUnitAt(j) - base;
        mask |= (1 << bit); // Us character ki bit ON kar dein
      }
      masks[i] = mask;
    }

    int maxProd = 0;

    // 2. Har pair ko compare karein
    for (int i = 0; i < n; i++) {
      for (int j = i + 1; j < n; j++) {
        // Agar bitwise AND 0 hai, to dono words mein koi common letter nahi hai
        if ((masks[i] & masks[j]) == 0) {
          maxProd = max(maxProd, words[i].length * words[j].length);
        }
      }
    }

    return maxProd;
  }
}
