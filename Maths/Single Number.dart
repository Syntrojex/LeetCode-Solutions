class Solution {
  int singleNumber(List<int> nums) {
    int result = 0;

    // Same numbers XOR ho kar 0 ban jate hain, sirf unique number bachta hai
    for (int num in nums) {
      result ^= num;
    }

    return result;
  }
}
