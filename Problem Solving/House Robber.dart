import 'dart:math';

class Solution {
  int rob(List<int> nums) {
    int prev1 = 0; // pichle ghar tak max loot
    int prev2 = 0; // us se pichle ghar tak max loot

    for (int num in nums) {
      int temp = prev1;
      prev1 = max(prev2 + num, prev1);
      prev2 = temp;
    }

    return prev1;
  }
}
